package main

import vmem "core:mem/virtual"
import "core:testing"

@(test)
test_resolve_escaping_and_libs :: proc(t: ^testing.T) {
	arena: vmem.Arena
	_ = vmem.arena_init_growing(&arena)
	defer vmem.arena_destroy(&arena)
	alloc := vmem.arena_allocator(&arena)

	testing.expect_value(t, escape_ident("type", alloc), "type_")
	testing.expect_value(t, escape_ident("context", alloc), "context_")
	testing.expect_value(t, escape_ident("map", alloc), "map_")
	testing.expect_value(t, escape_ident("1D", alloc), "_1D")
	testing.expect_value(t, escape_ident("foo-bar", alloc), "foo_bar")
	testing.expect_value(t, pkg_name_for_ns("GdkPixbuf", alloc), "gdkpixbuf")

	libs := shared_lib_names("libgtk-4.so.1,libfoo-2.so.0", alloc)
	testing.expect_value(t, len(libs), 2)
	testing.expect_value(t, libs[0], "gtk-4")
	testing.expect_value(t, libs[1], "foo-2")
}

@(test)
test_resolve_full_linux_graph :: proc(t: ^testing.T) {
	arena: vmem.Arena
	_ = vmem.arena_init_growing(&arena)
	defer vmem.arena_destroy(&arena)
	alloc := vmem.arena_allocator(&arena)

	paths := []string{"ext/gir-files/linux"}
	r := resolver_init(paths, alloc)

	targets := []Gir_Include {
		{name = "GLib", version = "2.0"},
		{name = "GObject", version = "2.0"},
		{name = "Gio", version = "2.0"},
		{name = "cairo", version = "1.0"},
		{name = "Pango", version = "1.0"},
		{name = "Graphene", version = "1.0"},
		{name = "GdkPixbuf", version = "2.0"},
		{name = "Gdk", version = "4.0"},
		{name = "Gsk", version = "4.0"},
		{name = "Gtk", version = "4.0"},
		{name = "Adw", version = "1"},
		{name = "Gst", version = "1.0"},
	}
	ok := resolver_load_targets(&r, targets)
	testing.expect(t, ok, "expected full linux gir graph to load")
	testing.expect(t, len(r.topo_order) >= 12, "expected >=12 namespaces in topo order")

	// Verify GLib comes before GObject, GObject before Gio, Gio before Gtk, Gtk before Adw
	pos :: proc(order: []string, name: string) -> int {
		for item, i in order {
			if item == name {
				return i
			}
		}
		return -1
	}
	p_glib := pos(r.topo_order, "GLib")
	p_gobj := pos(r.topo_order, "GObject")
	p_gio := pos(r.topo_order, "Gio")
	p_gtk := pos(r.topo_order, "Gtk")
	p_adw := pos(r.topo_order, "Adw")
	p_gst := pos(r.topo_order, "Gst")

	testing.expect(t, p_glib >= 0 && p_glib < p_gobj, "GLib before GObject")
	testing.expect(t, p_gobj < p_gio, "GObject before Gio")
	testing.expect(t, p_gio < p_gtk, "Gio before Gtk")
	testing.expect(t, p_gtk < p_adw, "Gtk before Adw")
	testing.expect(t, p_gobj < p_gst, "GObject before Gst")

	// Verify cross-namespace type resolution from Gtk
	tr_obj := Gir_Type_Ref {
		name   = "GObject.Object",
		c_type = "GObject*",
	}
	testing.expect_value(t, resolve_type_expr(&r, "Gtk", &tr_obj), "^gobject.Object")

	tr_list := Gir_Type_Ref {
		name   = "GLib.List",
		c_type = "GList*",
	}
	testing.expect_value(t, resolve_type_expr(&r, "Gtk", &tr_list), "^glib.List")

	tr_self := Gir_Type_Ref {
		name   = "Widget",
		c_type = "GtkWidget*",
	}
	testing.expect_value(t, resolve_type_expr(&r, "Gtk", &tr_self), "^Widget")

	tr_err := Gir_Type_Ref {
		name   = "GLib.Error",
		c_type = "GError**",
	}
	testing.expect_value(t, resolve_type_expr(&r, "Gtk", &tr_err), "^^glib.Error")

	// Regression: g_object_unref / gst_object_unref use c:type="gpointer" for an object pointer.
	tr_gptr_obj := Gir_Type_Ref {
		name   = "Object",
		c_type = "gpointer",
	}
	testing.expect_value(t, resolve_type_expr(&r, "GObject", &tr_gptr_obj), "^Object")

	tr_arr := Gir_Type_Ref {
		is_array   = true,
		fixed_size = 4,
		elem_type  = &Gir_Type_Ref{name = "gfloat"},
	}
	testing.expect_value(t, resolve_type_expr(&r, "Gtk", &tr_arr), "[4]c.float")
}
