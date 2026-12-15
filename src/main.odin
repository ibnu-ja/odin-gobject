package main

import "core:flags"
import "core:fmt"
import vmem "core:mem/virtual"
import "core:os"
import "core:strings"

VERSION :: "0.1.0"

DEFAULT_GIR_DIR :: "ext/gir-files/linux"
DEFAULT_OUT_DIR :: "bindings"

DEFAULT_TARGETS :: []Gir_Include {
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

Options :: struct {
	gir_dir:       [dynamic]string `args:"name=gir-dir" usage:"Directory to search for .gir files (repeatable; default: ext/gir-files/linux)."`,
	out:           string `args:"name=out" usage:"Output directory for generated packages (default: bindings)."`,
	list_defaults: bool `args:"name=list-defaults" usage:"Print the default target list and exit."`,
	version:       bool `args:"name=version" usage:"Print version and exit."`,
	overflow:      [dynamic]string `usage:"Target GIR namespaces in Name-Version format."`,
}

main :: proc() {
	arena: vmem.Arena
	if err := vmem.arena_init_growing(&arena); err != .None {
		fmt.eprintln("error: failed to init arena")
		os.exit(1)
	}
	defer vmem.arena_destroy(&arena)
	alloc := vmem.arena_allocator(&arena)

	opt := Options {
		out = DEFAULT_OUT_DIR,
	}
	flags.parse_or_exit(&opt, os.args, .Unix)

	if opt.version {
		fmt.printf("odin-gir %s\n", VERSION)
		return
	}
	if opt.list_defaults {
		for t in DEFAULT_TARGETS {
			fmt.printf("%s-%s\n", t.name, t.version)
		}
		return
	}

	gir_dirs := make([dynamic]string, 0, max(len(opt.gir_dir), 1), alloc)
	for d in opt.gir_dir {
		append(&gir_dirs, d)
	}
	if len(gir_dirs) == 0 {
		append(&gir_dirs, DEFAULT_GIR_DIR)
	}

	targets := make([dynamic]Gir_Include, 0, max(len(opt.overflow), len(DEFAULT_TARGETS)), alloc)
	for a in opt.overflow {
		if dash := strings.index_byte(a, '-'); dash > 0 && dash + 1 < len(a) {
			append(&targets, Gir_Include{name = a[:dash], version = a[dash + 1:]})
		} else {
			fmt.eprintf("error: invalid target '%s' (expected Name-Version)\n", a)
			os.exit(1)
		}
	}
	out_dir := opt.out
	if len(targets) == 0 {
		for t in DEFAULT_TARGETS {
			append(&targets, t)
		}
	}

	r := resolver_init(gir_dirs[:], alloc)
	if !resolver_load_targets(&r, targets[:]) {
		fmt.eprintln("error: failed to load GIR dependency graph")
		os.exit(1)
	}

	apply_overrides(&r)

	_ = os.make_directory(out_dir)

	generated := 0
	for ns_name in r.topo_order {
		code, ok := emit_namespace(&r, ns_name)
		if !ok {
			continue
		}
		pkg := pkg_name_for_ns(ns_name, alloc)
		pkg_dir := fmt.aprintf("%s/%s", out_dir, pkg, allocator = alloc)
		_ = os.make_directory(pkg_dir)
		out_path := fmt.aprintf("%s/%s.odin", pkg_dir, pkg, allocator = alloc)
		werr := os.write_entire_file(out_path, transmute([]u8)code)
		if werr != nil {
			fmt.eprintf("error: failed to write %s\n", out_path)
			os.exit(1)
		}
		generated += 1
		fmt.printf("generated %s (%d bytes)\n", out_path, len(code))

		// Copy hand-maintained cairo core override alongside generated cairo-gobject types.
		if ns_name == "cairo" && os.exists("overrides/cairo_core.odin") {
			override_bytes, rerr := os.read_entire_file("overrides/cairo_core.odin", alloc)
			if rerr == nil {
				dst := fmt.aprintf("%s/cairo_core.odin", pkg_dir, allocator = alloc)
				_ = os.write_entire_file(dst, override_bytes)
			}
		}
	}
	fmt.printf("done: %d packages generated\n", generated)
}
