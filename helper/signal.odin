package helper

import gobject "../bindings/gobject"
import "base:intrinsics"
import "core:c"

// g_signal_connect_data is marked introspectable="0" in GObject-2.0.gir.
foreign import gobject_lib "system:gobject-2.0"

foreign gobject_lib {
	@(link_name = "g_signal_connect_data")
	signal_connect_data :: proc(instance: rawptr, detailed_signal: cstring, c_handler: gobject.Callback, data: rawptr, destroy_data: gobject.ClosureNotify, connect_flags: gobject.ConnectFlags) -> c.ulong ---
}

signal_connect :: #force_inline proc "c" (
	instance: rawptr,
	detailed_signal: cstring,
	c_handler: $T,
	data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
) -> c.ulong where intrinsics.type_is_proc(T) {
	return signal_connect_data(
		instance,
		detailed_signal,
		cast(gobject.Callback)c_handler,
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
	destroy_data: gobject.ClosureNotify = nil,
) -> c.ulong where intrinsics.type_is_proc(T) {
	return signal_connect_data(
		instance,
		detailed_signal,
		cast(gobject.Callback)c_handler,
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
	destroy_data: gobject.ClosureNotify = nil,
) -> c.ulong where intrinsics.type_is_proc(T) {
	return signal_connect_data(
		instance,
		detailed_signal,
		cast(gobject.Callback)c_handler,
		data,
		destroy_data,
		{.SWAPPED},
	)
}

signal_disconnect :: #force_inline proc "c" (instance: rawptr, handler_id: c.ulong) {
	gobject.signal_handler_disconnect(cast(^gobject.Object)instance, handler_id)
}
