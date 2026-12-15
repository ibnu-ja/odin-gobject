package main

import "core:fmt"
import "core:mem"
import "core:strings"

Writer :: struct {
	b:         strings.Builder,
	indent:    int,
	allocator: mem.Allocator,
}

writer_init :: proc(allocator: mem.Allocator) -> Writer {
	return Writer{
		b         = strings.builder_make(allocator),
		indent    = 0,
		allocator = allocator,
	}
}

writer_indent :: proc(w: ^Writer) {
	w.indent += 1
}

writer_dedent :: proc(w: ^Writer) {
	if w.indent > 0 {
		w.indent -= 1
	}
}

writer_write_indent :: proc(w: ^Writer) {
	for _ in 0 ..< w.indent {
		strings.write_byte(&w.b, '\t')
	}
}

writer_raw :: proc(w: ^Writer, s: string) {
	strings.write_string(&w.b, s)
}

writer_line :: proc(w: ^Writer, s: string) {
	if len(s) == 0 {
		strings.write_byte(&w.b, '\n')
		return
	}
	writer_write_indent(w)
	strings.write_string(&w.b, s)
	strings.write_byte(&w.b, '\n')
}

writer_linef :: proc(w: ^Writer, format: string, args: ..any) {
	writer_write_indent(w)
	fmt.sbprintf(&w.b, format, ..args)
	strings.write_byte(&w.b, '\n')
}

writer_blank :: proc(w: ^Writer) {
	strings.write_byte(&w.b, '\n')
}

writer_doc :: proc(w: ^Writer, doc: string) {
	if len(doc) == 0 {
		return
	}
	rest := doc
	for len(rest) > 0 {
		line: string
		if nl := strings.index_byte(rest, '\n'); nl >= 0 {
			line = rest[:nl]
			rest = rest[nl + 1:]
		} else {
			line = rest
			rest = ""
		}
		trimmed := strings.trim_right_space(line)
		if len(trimmed) == 0 {
			writer_line(w, "//")
		} else {
			writer_linef(w, "// %s", trimmed)
		}
	}
}

writer_to_string :: proc(w: ^Writer) -> string {
	return strings.to_string(w.b)
}
