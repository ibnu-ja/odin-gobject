package main

// Apply narrow patches/skips for broken or unrepresentable upstream .gir entries.
apply_overrides :: proc(r: ^Resolver) {
	// Populated only for verified upstream .gir issues encountered during odin check.
	_ = r
}
