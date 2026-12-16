package gobject

import "base:intrinsics"
import "core:c"

foreign import gobject_lib "system:gobject-2.0"

// g_signal_connect_data and g_object_new_with_properties are marked introspectable="0" in GObject-2.0.gir.
foreign gobject_lib {
	@(link_name = "g_type_register_static_simple")
	type_register_static_simple :: proc(parent_type: c.size_t, type_name: cstring, class_size: c.uint, class_init: ClassInitFunc, instance_size: c.uint, instance_init: InstanceInitFunc, flags: TypeFlags) -> c.size_t ---
	@(link_name = "g_object_new_with_properties")
	object_new_with_properties :: proc(object_type: c.size_t, n_properties: c.uint, names: [^]cstring, values: [^]Value) -> rawptr ---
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
