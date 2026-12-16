package runtime_tests

import cairo "../../bindings/cairo"
import gio "../../bindings/gio"
import glib "../../bindings/glib"
import gobject "../../bindings/gobject"
import graphene "../../bindings/graphene"
import gst "../../bindings/gst"
import gtk "../../bindings/gtk"
import helper "../../helper"
import "base:runtime"
import "core:c"
import "core:testing"

@(test)
test_glib_string_bytes_error :: proc(t: ^testing.T) {
	// GString
	s := glib.string_new("hello")
	testing.expect(t, s != nil, "g_string_new returned nil")
	_ = glib.string_append(s, " odin")
	testing.expect_value(t, s.str, "hello odin")
	_ = glib.string_free(s, true)

	// GBytes
	payload := []u8{1, 2, 3, 4, 5}
	bytes := glib.bytes_new(raw_data(payload), c.size_t(len(payload)))
	testing.expect(t, bytes != nil, "g_bytes_new returned nil")
	testing.expect_value(t, glib.bytes_get_size(bytes), c.size_t(5))
	glib.bytes_unref(bytes)

	// GError
	q := glib.quark_from_static_string("odin-gir-test")
	err := glib.error_new_literal(q, 42, "boom")
	testing.expect(t, err != nil, "g_error_new_literal returned nil")
	testing.expect_value(t, err.domain, q)
	testing.expect_value(t, err.code, c.int(42))
	testing.expect_value(t, err.message, "boom")
	glib.error_free(err)
}

Callback_State :: struct {
	ctx:       runtime.Context,
	loop:      ^glib.MainLoop,
	ran:       bool,
	destroyed: bool,
}

idle_cb :: proc "c" (user_data: rawptr) -> b32 {
	state := (^Callback_State)(user_data)
	context = state.ctx
	state.ran = true
	glib.main_loop_quit(state.loop)
	return false // G_SOURCE_REMOVE
}

destroy_cb :: proc "c" (user_data: rawptr) {
	state := (^Callback_State)(user_data)
	context = state.ctx
	state.destroyed = true
}

@(test)
test_glib_idle_callback_and_destroy_notify :: proc(t: ^testing.T) {
	loop := glib.main_loop_new(nil, false)
	defer glib.main_loop_unref(loop)

	state := Callback_State {
		ctx  = context,
		loop = loop,
	}
	_ = glib.idle_add_full(0, idle_cb, &state, destroy_cb)
	glib.main_loop_run(loop)

	testing.expect(t, state.ran, "idle callback did not run")
	testing.expect(t, state.destroyed, "GDestroyNotify did not run")
}

@(test)
test_gobject_gvalue_int :: proc(t: ^testing.T) {
	// G_TYPE_INT = 6 << 2 = 24
	G_TYPE_INT :: c.size_t(24)
	val: gobject.Value
	_ = gobject.value_init(&val, G_TYPE_INT)
	defer gobject.value_unset(&val)
	gobject.value_set_int(&val, 12345)
	testing.expect_value(t, gobject.value_get_int(&val), c.int(12345))
}

@(test)
test_gtk_smoke_version :: proc(t: ^testing.T) {
	major := gtk.get_major_version()
	minor := gtk.get_minor_version()
	testing.expect_value(t, major, c.uint(4))
	testing.expect(t, minor > 0, "expected gtk minor > 0")
}

@(test)
test_gst_smoke_init_and_element :: proc(t: ^testing.T) {
	gst.init(nil, nil)
	major, minor, micro, nano: c.uint
	gst.version(&major, &minor, &micro, &nano)
	testing.expect_value(t, major, c.uint(1))
	testing.expect(t, minor >= 20, "expected gst minor >= 20")

	elem := gst.element_factory_make("fakesrc", "odin-test-src")
	testing.expect(t, elem != nil, "gst_element_factory_make(fakesrc) returned nil")
	gst.object_unref(cast(^gst.Object)elem)
}

@(test)
test_glib_variant_and_graphene_simd :: proc(t: ^testing.T) {
	// GVariant roundtrip
	v := glib.variant_new_int32(777)
	testing.expect(t, v != nil, "g_variant_new_int32 returned nil")
	defer glib.variant_unref(v)
	testing.expect_value(t, glib.variant_get_int32(v), c.int32_t(777))

	// Graphene SIMD struct ABI (16-byte aligned Simd4F)
	testing.expect_value(t, size_of(graphene.Simd4F), 16)
	testing.expect_value(t, align_of(graphene.Simd4F), 16)
	testing.expect_value(t, size_of(graphene.Euler), 32)
	testing.expect_value(t, align_of(graphene.Euler), 16)
}

@(test)
test_cairo_gio_and_helpers :: proc(t: ^testing.T) {
	// Cairo core override: image surface create/destroy + matrix init
	surf := cairo.image_surface_create(.ARGB32, 16, 16)
	testing.expect(t, surf != nil, "cairo_image_surface_create returned nil")
	cairo.surface_destroy(surf)

	m: cairo.Matrix
	cairo.matrix_init_identity(&m)
	testing.expect_value(t, m.xx, c.double(1.0))
	testing.expect_value(t, m.yy, c.double(1.0))

	// Gio + helper.type_is / helper.type_cast
	app := gio.application_new("org.example.OdinGirTest", gio.ApplicationFlags_DEFAULT_FLAGS)
	testing.expect(t, app != nil, "g_application_new returned nil")
	defer gobject.object_unref(cast(^gobject.Object)app)
	testing.expect(t, bool(helper.type_is(app, gio.application_get_type)))
	obj := helper.type_cast(gobject.Object, app, gobject.object_get_type)
	testing.expect(t, obj != nil)
}
