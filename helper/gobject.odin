package helper

import gobject "../bindings/gobject"
import "base:intrinsics"
import "core:c"

foreign import gobject_lib "system:gobject-2.0"

foreign gobject_lib {
	@(link_name = "g_type_register_static_simple")
	type_register_static_simple :: proc(parent_type: c.size_t, type_name: cstring, class_size: c.uint, class_init: gobject.ClassInitFunc, instance_size: c.uint, instance_init: gobject.InstanceInitFunc, flags: gobject.TypeFlags) -> c.size_t ---
}

G_TYPE_BOOLEAN :: c.size_t(5 << 2)
G_TYPE_INT :: c.size_t(6 << 2)
G_TYPE_STRING :: c.size_t(16 << 2)

register_class :: proc(
	parent_type: c.size_t,
	type_name: cstring,
	$Instance: typeid,
	$Class: typeid,
	class_init: gobject.ClassInitFunc = nil,
	instance_init: gobject.InstanceInitFunc = nil,
	flags: gobject.TypeFlags = {},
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

value_init_int :: proc(val: ^gobject.Value, v: c.int) {
	_ = gobject.value_init(val, G_TYPE_INT)
	gobject.value_set_int(val, v)
}

value_init_bool :: proc(val: ^gobject.Value, v: bool) {
	_ = gobject.value_init(val, G_TYPE_BOOLEAN)
	gobject.value_set_boolean(val, b32(v))
}

value_init_string :: proc(val: ^gobject.Value, v: cstring) {
	_ = gobject.value_init(val, G_TYPE_STRING)
	gobject.value_set_string(val, v)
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
		   !gobject.type_check_instance_is_a(cast(^gobject.TypeInstance)instance, g_type_proc()) {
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
	return gobject.type_check_instance_is_a(cast(^gobject.TypeInstance)instance, g_type_proc())
}
