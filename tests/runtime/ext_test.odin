package runtime_tests

import gio "../../bindings/gio"
import glib "../../bindings/glib"
import gobject "../../bindings/gobject"
import "core:c"
import "core:log"
import "core:mem"
import "core:testing"

Test_Obj :: struct {
	parent: gobject.Object,
	value:  c.int,
}

Test_Obj_Class :: struct {
	parent_class: gobject.ObjectClass,
}

test_obj_init :: proc "c" (instance: ^gobject.TypeInstance, g_class: ^gobject.TypeClass) {
	obj := cast(^Test_Obj)instance
	obj.value = 42
}

@(test)
test_gobject_register_class_and_values :: proc(t: ^testing.T) {
	gtype := gobject.register_class(
		gobject.object_get_type(),
		"OdinGirHelperTestObj",
		Test_Obj,
		Test_Obj_Class,
		nil,
		test_obj_init,
	)
	testing.expect(t, gtype != 0, "register_class returned 0")

	v_int: gobject.Value
	gobject.value_init_int(&v_int, 123)
	defer gobject.value_unset(&v_int)
	testing.expect_value(t, gobject.value_get_int(&v_int), c.int(123))

	v_bool: gobject.Value
	gobject.value_init_bool(&v_bool, true)
	defer gobject.value_unset(&v_bool)
	testing.expect(t, bool(gobject.value_get_boolean(&v_bool)))

	v_str: gobject.Value
	gobject.value_init_string(&v_str, "odin")
	defer gobject.value_unset(&v_str)
	testing.expect_value(t, gobject.value_get_string(&v_str), cstring("odin"))
}

@(test)
test_register_type_once_and_object_new_props :: proc(t: ^testing.T) {
	@(static) once_type: c.size_t
	t1 := gobject.register_type_once(
		&once_type,
		gobject.object_get_type(),
		"OdinGirOnceTestObj",
		Test_Obj,
		Test_Obj_Class,
		nil,
		test_obj_init,
	)
	t2 := gobject.register_type_once(
		&once_type,
		gobject.object_get_type(),
		"OdinGirOnceTestObj",
		Test_Obj,
		Test_Obj_Class,
		nil,
		test_obj_init,
	)
	testing.expect(t, t1 != 0, "register_type_once returned 0")
	testing.expect_value(t, t1, t2)

	obj := cast(^Test_Obj)gobject.object_new_props(t1)
	testing.expect(t, obj != nil, "object_new_props returned nil")
	testing.expect_value(t, obj.value, c.int(42))
	gobject.object_unref(gobject.as_object(obj))

	typed_obj := gobject.object_new_props(Test_Obj, t1)
	testing.expect(t, typed_obj != nil, "typed object_new_props returned nil")
	testing.expect_value(t, typed_obj.value, c.int(42))
	gobject.object_unref(gobject.as_object(typed_obj))
}

@(test)
test_error_and_list_helpers :: proc(t: ^testing.T) {
	nil_err: ^glib.Error
	testing.expect_value(t, glib.error_message(nil_err), "")
	glib.error_clear(&nil_err)

	q := glib.quark_from_static_string("odin-helper-test")
	err := glib.error_new_literal(q, 7, "oops")
	testing.expect_value(t, glib.error_message(err), "oops")
	glib.error_clear(&err)
	testing.expect(t, err == nil, "error_clear did not reset pointer")

	testing.expect(t, glib.list_next(nil) == nil)
	testing.expect(t, glib.slist_next(nil) == nil)
	testing.expect_value(t, glib.ptr_array_len(nil), 0)
	testing.expect(t, glib.ptr_array_get(nil, 0) == nil)
	testing.expect(t, glib.ptr_array_get(int, nil, 0) == nil)

	cv := glib.cstrv([]string{"alpha", "beta"})
	testing.expect_value(t, cv[0], cstring("alpha"))
	testing.expect_value(t, cv[1], cstring("beta"))
	testing.expect(t, cv[2] == nil, "cstrv must be nil-terminated")
}

Sig_Obj :: struct {
	parent_instance: gobject.Object,
}

Sig_Obj_Class :: struct {
	parent_class: gobject.ObjectClass,
}

@(private)
sig_reached_id: c.uint

sig_obj_class_init :: proc "c" (g_class: ^gobject.TypeClass, class_data: rawptr) {
	sig_reached_id = gobject.signal_new(
		"reached",
		g_class.g_type,
		{.RUN_LAST},
		{gobject.G_TYPE_INT},
	)
}

@(test)
test_custom_signal :: proc(t: ^testing.T) {
	@(static) type_id: c.size_t
	gt := gobject.register_type_once(
		&type_id,
		gobject.object_get_type(),
		"OdinExtTestSigObj",
		Sig_Obj,
		Sig_Obj_Class,
		sig_obj_class_init,
		nil,
		{.FINAL},
	)
	obj := gobject.object_new_props(Sig_Obj, gt)
	defer gobject.object_unref(gobject.as_object(obj))

	received: c.int
	on_reached :: proc "c" (_: ^Sig_Obj, val: c.int, user_data: rawptr) {
		(^c.int)(user_data)^ = val
	}
	hid := gobject.signal_connect(obj, "reached", on_reached, &received)
	defer gobject.signal_disconnect(obj, hid)

	gobject.signal_emit(obj, sig_reached_id, c.int(99))
	testing.expect_value(t, received, c.int(99))
}

@(test)
test_value_init_overloads :: proc(t: ^testing.T) {
	vi := gobject.value_init_int(42)
	defer gobject.value_unset(&vi)
	testing.expect_value(t, gobject.value_get_int(&vi), c.int(42))

	vb := gobject.value_init_bool(true)
	defer gobject.value_unset(&vb)
	testing.expect_value(t, gobject.value_get_boolean(&vb), b32(true))

	vs := gobject.value_init_string("hello")
	defer gobject.value_unset(&vs)
	testing.expect_value(t, gobject.value_get_string(&vs), cstring("hello"))
}

@(test)
test_generated_return_overloads :: proc(t: ^testing.T) {
	// *_err (throws -> (res, err))
	res, err := gio.resource_load("/nonexistent-odin-gir-test.gresource")
	defer glib.error_clear(&err)
	testing.expect(t, res == nil, "expected nil resource for missing path")
	testing.expect(t, err != nil, "expected non-nil glib.Error for missing path")

	// *_out_slice ((ptr, out_len) -> []T)
	decoded := glib.base64_decode("aGVsbG8=")
	defer glib.free(raw_data(decoded))
	testing.expect_value(t, string(decoded), "hello")

	// *_vals (direction="out" -> multi-return)
	composed, ok := glib.unichar_compose('e', '\u0301')
	testing.expect(t, ok, "expected unichar_compose to succeed")
	testing.expect_value(t, composed, rune('\u00e9'))
}

@(test)
test_zero_leaks :: proc(t: ^testing.T) {
	track: mem.Tracking_Allocator
	mem.tracking_allocator_init(&track, context.allocator)
	defer mem.tracking_allocator_destroy(&track)

	context.allocator = mem.tracking_allocator(&track)

	// 1. *_strings wrapper (cstrv + cstrv_free)
	joined := glib.strjoinv(",", []string{"a", "b", "c"})
	testing.expect_value(t, joined, cstring("a,b,c"))
	glib.free(rawptr(joined))

	// 2. object_new_props + signal_emit
	@(static) type_id: c.size_t
	gt := gobject.register_type_once(
		&type_id,
		gobject.object_get_type(),
		"OdinExtTestZeroLeakObj",
		Sig_Obj,
		Sig_Obj_Class,
		sig_obj_class_init,
		nil,
		{.FINAL},
	)
	obj := gobject.object_new_props(Sig_Obj, gt)
	gobject.signal_emit(obj, sig_reached_id, c.int(7))
	gobject.object_unref(gobject.as_object(obj))

	// 3. glib_logger_proc
	logger := glib.create_glib_logger("LeakCheck")
	context.logger = logger
	log.info("leak check message")
	glib.destroy_glib_logger(logger)

	testing.expect(t, track.total_memory_allocated > 0, "expected allocations to be tracked")
	testing.expect_value(t, len(track.allocation_map), 0)
	testing.expect_value(t, len(track.bad_free_array), 0)
}
