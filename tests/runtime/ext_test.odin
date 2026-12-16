package runtime_tests

import glib "../../bindings/glib"
import gobject "../../bindings/gobject"
import "core:c"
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
