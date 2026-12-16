package main

// Apply narrow patches/skips for broken or unexported upstream .gir entries.
apply_overrides :: proc(r: ^Resolver) {
	if glib, ok := &r.repos["GLib"]; ok {
		for &rec in glib.namespace.records {
			// GVariant has no exported get-type
			if rec.c_type == "GVariant" {
				rec.glib_get_type = ""
			}
			// GIConv is a pointer typedef (typedef struct _GIConv *GIConv)
			if rec.c_type == "GIConv" {
				rec.pointer = true
			}
			when ODIN_OS == .Linux && ODIN_ARCH == .amd64 {
				// GCC packs GIOChannel's 6 1-bit guint flags into byte 94 after partial_write_buf[6]
				if rec.c_type == "GIOChannel" {
					for &f in rec.fields {
						if f.bits > 0 && f.type_ref != nil {
							f.type_ref.name = "guint8"
						}
					}
				}
				// Hidden #ifndef __GI_SCANNER__ pthread ABI padding on Linux x86_64
				if rec.c_type == "GStaticMutex" {
					new_fields := make([dynamic]Gir_Field, len(rec.fields) + 1, r.allocator)
					copy(new_fields[:len(rec.fields)], rec.fields)
					pad_t := new(Gir_Type_Ref, r.allocator)
					pad_t^ = Gir_Type_Ref {
						is_array   = true,
						fixed_size = 40,
						elem_type  = new(Gir_Type_Ref, r.allocator),
					}
					pad_t.elem_type^ = Gir_Type_Ref {
						name = "guint8",
					}
					new_fields[len(rec.fields)] = Gir_Field {
						name     = "pad",
						type_ref = pad_t,
					}
					rec.fields = new_fields[:]
				}
				if rec.c_type == "GStaticRecMutex" {
					new_fields := make([dynamic]Gir_Field, len(rec.fields) + 1, r.allocator)
					copy(new_fields[:len(rec.fields)], rec.fields)
					unused_t := new(Gir_Type_Ref, r.allocator)
					unused_t^ = Gir_Type_Ref {
						name = "gpointer",
					}
					new_fields[len(rec.fields)] = Gir_Field {
						name     = "unused",
						type_ref = unused_t,
					}
					rec.fields = new_fields[:]
				}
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

	when ODIN_OS == .Linux && ODIN_ARCH == .amd64 {
		// SSE/SIMD 16-byte alignment for graphene_simd4f_t on x86_64.
		if gr, ok := &r.repos["Graphene"]; ok {
			for &rec in gr.namespace.records {
				if rec.c_type == "graphene_simd4f_t" {
					rec.align = 16
				}
			}
		}
	}
}
