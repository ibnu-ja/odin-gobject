package helper

import gobject "../bindings/gobject"
import "base:intrinsics"
import "core:c"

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
