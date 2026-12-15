package main

import vmem "core:mem/virtual"
import "core:testing"

@(test)
test_gir_parse_fixture :: proc(t: ^testing.T) {
	arena: vmem.Arena
	_ = vmem.arena_init_growing(&arena)
	defer vmem.arena_destroy(&arena)
	alloc := vmem.arena_allocator(&arena)

	repo, err := gir_parse_file("tests/fixtures/demo.gir", alloc)
	testing.expect_value(t, err, Gir_Error.None)
	testing.expect_value(t, repo.version, "1.2")
	testing.expect_value(t, len(repo.includes), 2)
	testing.expect_value(t, repo.includes[0].name, "GLib")
	testing.expect_value(t, repo.includes[0].version, "2.0")
	testing.expect_value(t, len(repo.packages), 1)
	testing.expect_value(t, repo.packages[0].name, "demo-1.0")
	testing.expect_value(t, len(repo.c_includes), 1)

	ns := repo.namespace
	testing.expect_value(t, ns.name, "Demo")
	testing.expect_value(t, ns.shared_library, "libdemo-1.so.0")
	testing.expect_value(t, len(ns.aliases), 1)
	testing.expect_value(t, ns.aliases[0].name, "Handle")
	testing.expect_value(t, ns.aliases[0].doc, "Opaque handle alias.")
	testing.expect_value(t, len(ns.constants), 1)
	testing.expect_value(t, ns.constants[0].value, "42")
	testing.expect_value(t, len(ns.enums), 1)
	testing.expect_value(t, len(ns.enums[0].members), 2)
	testing.expect_value(t, ns.enums[0].members[1].c_identifier, "DEMO_MODE_SAFE")
	testing.expect_value(t, len(ns.bitfields), 1)
	testing.expect(t, ns.bitfields[0].is_bitfield, "expected bitfield flag")
	testing.expect_value(t, len(ns.callbacks), 1)
	testing.expect(t, ns.callbacks[0].params[0].nullable, "callback param nullable")
	testing.expect_value(t, len(ns.records), 1)
	testing.expect_value(t, len(ns.records[0].fields), 2)
	testing.expect_value(t, len(ns.unions), 1)
	testing.expect_value(t, ns.unions[0].name, "Value")
	testing.expect_value(t, len(ns.interfaces), 1)
	testing.expect_value(t, ns.interfaces[0].prerequisites[0], "GObject.Object")
	testing.expect_value(t, len(ns.classes), 1)

	w := ns.classes[0]
	testing.expect_value(t, w.parent, "GObject.Object")
	testing.expect_value(t, w.implements[0], "Runnable")
	testing.expect_value(t, len(w.constructors), 1)
	testing.expect_value(t, w.constructors[0].return_value.transfer, Gir_Transfer.Full)
	testing.expect_value(t, len(w.methods), 1)
	m := w.methods[0]
	testing.expect(t, m.throws, "expected throws")
	testing.expect(t, m.instance_param != nil, "expected instance_param")
	testing.expect_value(t, m.params[0].direction, Gir_Param_Direction.Out)
	testing.expect(t, m.params[1].type_ref.is_array, "expected array param")
	testing.expect_value(t, m.params[1].type_ref.length_index, 3)
	testing.expect_value(t, len(w.properties), 1)
	testing.expect_value(t, len(w.signals), 1)
	testing.expect_value(t, w.signals[0].name, "clicked")

	testing.expect_value(t, len(ns.functions), 1)
	testing.expect(t, ns.functions[0].params[1].is_varargs, "expected varargs param")
}

@(test)
test_gir_smoke_gtk4 :: proc(t: ^testing.T) {
	arena: vmem.Arena
	_ = vmem.arena_init_growing(&arena)
	defer vmem.arena_destroy(&arena)
	alloc := vmem.arena_allocator(&arena)

	path := "ext/gir-files/linux/Gtk-4.0.gir"
	repo, err := gir_parse_file(path, alloc)
	testing.expect_value(t, err, Gir_Error.None)
	testing.expect_value(t, repo.namespace.name, "Gtk")
	testing.expect(t, len(repo.namespace.classes) > 100, "expected >100 Gtk classes")
	testing.expect(t, len(repo.namespace.enums) > 20, "expected >20 Gtk enums")
	testing.expect(t, len(repo.namespace.functions) > 20, "expected >20 Gtk functions")
}
