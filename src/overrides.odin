package main

// Apply narrow patches/skips for broken or unexported upstream .gir entries.
apply_overrides :: proc(r: ^Resolver) {
	if glib, ok := &r.repos["GLib"]; ok {
		for &rec in glib.namespace.records {
			// GVariant has no exported get-type
			if rec.c_type == "GVariant" {
				rec.glib_get_type = ""
			}
			// Inline/missing symbols in libglib-2.0
			for &m in rec.methods {
				if m.c_identifier == "g_main_context_pusher_new" ||
				   m.c_identifier == "g_main_context_pusher_free" {
					m.introspectable = false
				}
			}
			for &f in rec.functions {
				if f.c_identifier == "g_main_context_pusher_new" ||
				   f.c_identifier == "g_main_context_pusher_free" {
					f.introspectable = false
				}
			}
		}
		for &f in glib.namespace.functions {
			if f.c_identifier == "g_main_context_pusher_new" ||
			   f.c_identifier == "g_main_context_pusher_free" {
				f.introspectable = false
			}
		}
	}

	if gobj, ok := &r.repos["GObject"]; ok {
		for &cl in gobj.namespace.classes {
			// GParamSpec* use fundamental types, not get_type procs
			switch cl.c_type {
			case "GParamSpec",
			     "GParamSpecBoolean",
			     "GParamSpecBoxed",
			     "GParamSpecChar",
			     "GParamSpecDouble",
			     "GParamSpecEnum",
			     "GParamSpecFlags",
			     "GParamSpecFloat",
			     "GParamSpecGType",
			     "GParamSpecInt",
			     "GParamSpecInt64",
			     "GParamSpecLong",
			     "GParamSpecObject",
			     "GParamSpecOverride",
			     "GParamSpecParam",
			     "GParamSpecPointer",
			     "GParamSpecString",
			     "GParamSpecUChar",
			     "GParamSpecUInt",
			     "GParamSpecUInt64",
			     "GParamSpecULong",
			     "GParamSpecUnichar",
			     "GParamSpecValueArray",
			     "GParamSpecVariant":
				cl.glib_get_type = ""
			}
		}
	}

	if gio, ok := &r.repos["Gio"]; ok {
		// Module entry points not exported in libgio-2.0
		for &cl in gio.namespace.classes {
			for &m in cl.methods {
				if m.c_identifier == "g_io_module_load" ||
				   m.c_identifier == "g_io_module_unload" ||
				   m.c_identifier == "g_io_module_query" {
					m.introspectable = false
				}
			}
			for &f in cl.functions {
				if f.c_identifier == "g_io_module_load" ||
				   f.c_identifier == "g_io_module_unload" ||
				   f.c_identifier == "g_io_module_query" {
					f.introspectable = false
				}
			}
		}
		for &f in gio.namespace.functions {
			if f.c_identifier == "g_io_module_load" ||
			   f.c_identifier == "g_io_module_unload" ||
			   f.c_identifier == "g_io_module_query" {
				f.introspectable = false
			}
		}
	}

	if gtk, ok := &r.repos["Gtk"]; ok {
		// Non-exported helper function in libgtk-4
		for &f in gtk.namespace.functions {
			if f.c_identifier == "gtk_ordering_from_cmpfunc" {
				f.introspectable = false
			}
		}
	}

	if cairo, ok := &r.repos["cairo"]; ok {
		// Stub entries replaced by overrides/cairo_core.odin linking system:cairo
		for &f in cairo.namespace.functions {
			if f.c_identifier == "cairo_image_surface_create" {
				f.introspectable = false
			}
		}
		kept_records := make([dynamic]Gir_Record, 0, len(cairo.namespace.records), r.allocator)
		for rec in cairo.namespace.records {
			if rec.name == "Matrix" || rec.name == "Path" {
				continue
			}
			append(&kept_records, rec)
		}
		cairo.namespace.records = kept_records[:]
	}

	// Pointer typedef records (C typedef struct Foo* Name).
	if ft, ok := &r.repos["freetype2"]; ok {
		for &rec in ft.namespace.records {
			if rec.name == "Face" || rec.name == "Library" {
				rec.pointer = true
			}
		}
	}
	if hb, ok := &r.repos["HarfBuzz"]; ok {
		for &rec in hb.namespace.records {
			if rec.name == "language_t" {
				rec.pointer = true
			}
		}
	}
}
