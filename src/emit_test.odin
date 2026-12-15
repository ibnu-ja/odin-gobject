package main

import vmem "core:mem/virtual"
import "core:os"
import "core:testing"

@(test)
test_emit_golden_demo :: proc(t: ^testing.T) {
	arena: vmem.Arena
	_ = vmem.arena_init_growing(&arena)
	defer vmem.arena_destroy(&arena)
	alloc := vmem.arena_allocator(&arena)

	r := resolver_init([]string{"tests/fixtures"}, alloc)
	_, err := resolver_load_file(&r, "tests/fixtures/demo.gir")
	testing.expect_value(t, err, Gir_Error.None)

	got, ok := emit_namespace(&r, "Demo")
	testing.expect(t, ok, "expected emit_namespace to succeed")

	golden_path := "tests/golden/demo.odin.golden"
	expected_bytes, rerr := os.read_entire_file(golden_path, alloc)
	testing.expect_value(t, rerr, nil)
	testing.expect_value(t, got, string(expected_bytes))
}
