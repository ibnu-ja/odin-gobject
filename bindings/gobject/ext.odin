package gobject

import glib "../glib"
import "base:intrinsics"
import "core:c"

foreign import gobject_lib "system:gobject-2.0"

// g_signal_connect_data and g_object_new_with_properties are marked introspectable="0" in GObject-2.0.gir.
foreign gobject_lib {
	@(link_name = "g_type_register_static_simple")
	type_register_static_simple :: proc(parent_type: c.size_t, type_name: cstring, class_size: c.uint, class_init: ClassInitFunc, instance_size: c.uint, instance_init: InstanceInitFunc, flags: TypeFlags) -> c.size_t ---
	@(link_name = "g_object_new_with_properties")
	object_new_with_properties_raw :: proc(object_type: c.size_t, n_properties: c.uint, names: [^]cstring, values: [^]Value) -> rawptr ---
	@(link_name = "g_signal_connect_data")
	signal_connect_data :: proc(instance: rawptr, detailed_signal: cstring, c_handler: Callback, data: rawptr, destroy_data: ClosureNotify, connect_flags: ConnectFlags) -> c.ulong ---
}

G_TYPE_BOOLEAN :: c.size_t(5 << 2)
G_TYPE_INT :: c.size_t(6 << 2)
G_TYPE_STRING :: c.size_t(16 << 2)

register_class :: proc(
	parent_type: c.size_t,
	type_name: cstring,
	$Instance: typeid,
	$Class: typeid,
	class_init: ClassInitFunc = nil,
	instance_init: InstanceInitFunc = nil,
	flags: TypeFlags = {},
) -> c.size_t {
	return type_register_static_simple(
		parent_type,
		type_name,
		c.uint(size_of(Class)),
		class_init,
		c.uint(size_of(Instance)),
		instance_init,
		flags,
	)
}

register_type_once :: proc(
	type_id: ^c.size_t,
	parent_type: c.size_t,
	type_name: cstring,
	$Instance: typeid,
	$Class: typeid,
	class_init: ClassInitFunc = nil,
	instance_init: InstanceInitFunc = nil,
	flags: TypeFlags = {},
) -> c.size_t {
	if glib.once_init_enter(cast(^rawptr)type_id) {
		gtype := register_class(
			parent_type,
			type_name,
			Instance,
			Class,
			class_init,
			instance_init,
			flags,
		)
		glib.once_init_leave(cast(^rawptr)type_id, gtype)
	}
	return type_id^
}

Prop_Flags :: struct {
	gtype: c.size_t,
	value: c.uint,
}

Prop_Object :: struct {
	gtype: c.size_t,
	value: ^Object,
}

Prop_Value :: union {
	cstring,
	c.int,
	bool,
	Prop_Flags,
	Prop_Object,
}

Prop :: struct {
	name:  cstring,
	value: Prop_Value,
}

flags_prop_uint :: proc "contextless" (gtype: c.size_t, value: c.uint) -> Prop_Value {
	return Prop_Flags{gtype = gtype, value = value}
}

flags_prop_bitset :: proc "contextless" (
	gtype: c.size_t,
	value: $T,
) -> Prop_Value where intrinsics.type_is_bit_set(T) &&
	size_of(T) == size_of(c.uint) {
	return Prop_Flags{gtype = gtype, value = transmute(c.uint)value}
}

flags_prop :: proc {
	flags_prop_uint,
	flags_prop_bitset,
}

object_prop :: proc "contextless" (gtype: c.size_t, value: rawptr) -> Prop_Value {
	return Prop_Object{gtype = gtype, value = cast(^Object)value}
}

object_new_with_properties_typed :: proc "c" (
	$T: typeid,
	object_type: c.size_t,
	n_properties: c.uint,
	names: [^]cstring,
	values: [^]Value,
) -> ^T {
	return cast(^T)object_new_with_properties_raw(object_type, n_properties, names, values)
}

object_new_with_properties :: proc {
	object_new_with_properties_raw,
	object_new_with_properties_typed,
}

object_new_props_raw :: proc(object_type: c.size_t, props: ..Prop) -> rawptr {
	if len(props) == 0 {
		return object_new_with_properties_raw(object_type, 0, nil, nil)
	}
	names := make([]cstring, len(props), context.temp_allocator)
	values := make([]Value, len(props), context.temp_allocator)
	for p, i in props {
		names[i] = p.name
		switch v in p.value {
		case cstring:
			value_init_string(&values[i], v)
		case c.int:
			value_init_int(&values[i], v)
		case bool:
			value_init_bool(&values[i], v)
		case Prop_Flags:
			_ = value_init(&values[i], v.gtype)
			value_set_flags(&values[i], v.value)
		case Prop_Object:
			_ = value_init(&values[i], v.gtype)
			value_set_object(&values[i], v.value)
		}
	}
	defer for i in 0 ..< len(values) {
		value_unset(&values[i])
	}
	return object_new_with_properties_raw(
		object_type,
		c.uint(len(props)),
		raw_data(names),
		raw_data(values),
	)
}

object_new_props_typed :: proc($T: typeid, object_type: c.size_t, props: ..Prop) -> ^T {
	return cast(^T)object_new_props_raw(object_type, ..props)
}

object_new_props :: proc {
	object_new_props_raw,
	object_new_props_typed,
}

value_init_int :: proc(val: ^Value, v: c.int) {
	_ = value_init(val, G_TYPE_INT)
	value_set_int(val, v)
}

value_init_bool :: proc(val: ^Value, v: bool) {
	_ = value_init(val, G_TYPE_BOOLEAN)
	value_set_boolean(val, b32(v))
}

value_init_string :: proc(val: ^Value, v: cstring) {
	_ = value_init(val, G_TYPE_STRING)
	value_set_string(val, v)
}

SAFE_CAST :: #config(GOBJECT_SAFE_CAST, ODIN_OPTIMIZATION_MODE < .Speed)

type_cast :: #force_inline proc "contextless" (
	$T: typeid,
	instance: $Ptr,
	g_type_proc: $TypeProc,
) -> ^T where intrinsics.type_is_pointer(Ptr),
	intrinsics.type_is_proc(TypeProc) &&
	intrinsics.type_proc_return_count(TypeProc) == 1 &&
	intrinsics.type_proc_return_type(TypeProc, 0) == c.size_t {
	when SAFE_CAST {
		if instance != nil &&
		   !type_check_instance_is_a(cast(^TypeInstance)instance, g_type_proc()) {
			return nil
		}
		return cast(^T)instance
	} else {
		return cast(^T)instance
	}
}

type_is :: #force_inline proc "contextless" (
	instance: $Ptr,
	g_type_proc: $TypeProc,
) -> b32 where intrinsics.type_is_pointer(Ptr),
	intrinsics.type_is_proc(TypeProc) &&
	intrinsics.type_proc_return_count(TypeProc) == 1 &&
	intrinsics.type_proc_return_type(TypeProc, 0) == c.size_t {
	return type_check_instance_is_a(cast(^TypeInstance)instance, g_type_proc())
}

signal_connect :: #force_inline proc "c" (
	instance: rawptr,
	detailed_signal: cstring,
	c_handler: $T,
	data: rawptr = nil,
	destroy_data: ClosureNotify = nil,
) -> c.ulong where intrinsics.type_is_proc(T) {
	return signal_connect_data(
		instance,
		detailed_signal,
		cast(Callback)c_handler,
		data,
		destroy_data,
		{},
	)
}

signal_connect_after :: #force_inline proc "c" (
	instance: rawptr,
	detailed_signal: cstring,
	c_handler: $T,
	data: rawptr = nil,
	destroy_data: ClosureNotify = nil,
) -> c.ulong where intrinsics.type_is_proc(T) {
	return signal_connect_data(
		instance,
		detailed_signal,
		cast(Callback)c_handler,
		data,
		destroy_data,
		{.AFTER},
	)
}

signal_connect_swapped :: #force_inline proc "c" (
	instance: rawptr,
	detailed_signal: cstring,
	c_handler: $T,
	data: rawptr = nil,
	destroy_data: ClosureNotify = nil,
) -> c.ulong where intrinsics.type_is_proc(T) {
	return signal_connect_data(
		instance,
		detailed_signal,
		cast(Callback)c_handler,
		data,
		destroy_data,
		{.SWAPPED},
	)
}

signal_disconnect :: #force_inline proc "c" (instance: rawptr, handler_id: c.ulong) {
	signal_handler_disconnect(cast(^Object)instance, handler_id)
}
