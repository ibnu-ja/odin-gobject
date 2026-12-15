package tests

import "core:testing"

@(test)
test_harness_ready :: proc(t: ^testing.T) {
	testing.expect(t, true, "test harness runs")
}
