package main

import "core:fmt"
import "core:mem"
import "core:strconv"
import "core:strings"

emit_alias :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns_name: string,
	a: Gir_Alias,
	used: ^map[string]bool,
) {
	name := escape_ident(a.name, r.allocator)
	if used[name] {
		return
	}
	used[name] = true
	writer_doc(w, a.doc)
	target := resolve_type_expr(r, ns_name, a.type_ref)
	if len(target) == 0 {
		target = "rawptr"
	}
	writer_linef(w, "%s :: %s", name, target)
	writer_blank(w)
}

emit_constant :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns_name: string,
	k: Gir_Constant,
	used: ^map[string]bool,
) {
	name := escape_ident(k.name, r.allocator)
	if used[name] {
		return
	}
	used[name] = true
	writer_doc(w, k.doc)

	tname := ""
	if k.type_ref != nil {
		tname = k.type_ref.name
	}

	if tname == "utf8" || tname == "filename" {
		escaped := escape_odin_string(k.value, r.allocator)
		writer_linef(w, `%s :: "%s"`, name, escaped)
	} else if len(k.value) > 0 && is_numeric_literal(k.value) {
		writer_linef(w, "%s :: %s", name, k.value)
	} else if k.value == "true" || k.value == "false" {
		writer_linef(w, "%s :: %s", name, k.value)
	} else {
		escaped := escape_odin_string(k.value, r.allocator)
		writer_linef(w, `%s :: "%s"`, name, escaped)
	}
}

@(private)
escape_odin_string :: proc(s: string, allocator: mem.Allocator) -> string {
	b := strings.builder_make(allocator)
	for i := 0; i < len(s); i += 1 {
		ch := s[i]
		switch ch {
		case '\\':
			strings.write_string(&b, `\\`)
		case '"':
			strings.write_string(&b, `\"`)
		case '\n':
			strings.write_string(&b, `\n`)
		case '\r':
			strings.write_string(&b, `\r`)
		case '\t':
			strings.write_string(&b, `\t`)
		case:
			strings.write_byte(&b, ch)
		}
	}
	return strings.to_string(b)
}

@(private)
is_numeric_literal :: proc(s: string) -> bool {
	if _, ok := strconv.parse_i64(s); ok {
		return true
	}
	if _, ok := strconv.parse_u64(s); ok {
		return true
	}
	if _, ok := strconv.parse_f64(s); ok {
		return true
	}
	return false
}

@(private)
member_ident :: proc(name: string, allocator: mem.Allocator) -> string {
	s := strings.to_upper(name, allocator)
	return escape_ident(s, allocator)
}

emit_enum :: proc(w: ^Writer, r: ^Resolver, e: Gir_Enum, used: ^map[string]bool) {
	name := escape_ident(e.name, r.allocator)
	if used[name] {
		return
	}
	used[name] = true
	writer_doc(w, e.doc)
	writer_linef(w, "%s :: enum c.int {{", name)
	writer_indent(w)

	seen_members := make(map[string]bool, len(e.members), r.allocator)
	max_len := 0
	for m in e.members {
		mn := member_ident(m.name, r.allocator)
		if seen_members[mn] {
			continue
		}
		seen_members[mn] = true
		if len(m.value) > 0 && is_numeric_literal(m.value) && len(mn) > max_len {
			max_len = len(mn)
		}
	}
	clear(&seen_members)
	for m in e.members {
		mn := member_ident(m.name, r.allocator)
		if seen_members[mn] {
			continue
		}
		seen_members[mn] = true
		writer_doc(w, m.doc)
		if len(m.value) > 0 && is_numeric_literal(m.value) {
			pad := strings.repeat(" ", max_len - len(mn), r.allocator)
			writer_linef(w, "%s%s = %s,", mn, pad, m.value)
		} else {
			writer_linef(w, "%s,", mn)
		}
	}

	writer_dedent(w)
	writer_line(w, "}")
	writer_blank(w)
}

@(private)
bit_position :: proc(v: u64) -> (pos: int, ok: bool) {
	if v == 0 || (v & (v - 1)) != 0 {
		return 0, false
	}
	p := 0
	x := v
	for x > 1 {
		x >>= 1
		p += 1
	}
	if p >= 32 {
		return 0, false
	}
	return p, true
}

emit_bitfield :: proc(w: ^Writer, r: ^Resolver, e: Gir_Enum, used: ^map[string]bool) {
	name := escape_ident(e.name, r.allocator)
	if used[name] {
		return
	}
	used[name] = true
	flag_name := fmt.aprintf("%s_Flag", name, allocator = r.allocator)

	// Partition members into single-bit enum flags vs composite/zero constants
	has_single_bit := false
	for m in e.members {
		if v, ok := strconv.parse_u64(m.value); ok {
			if _, is_pow2 := bit_position(v); is_pow2 {
				has_single_bit = true
				break
			}
		}
	}

	writer_doc(w, e.doc)
	if !has_single_bit {
		writer_linef(w, "%s :: distinct c.uint", name)
		for m in e.members {
			uval: u64
			if v, ok := strconv.parse_u64(m.value); ok {
				uval = v
			} else if sv, ok := strconv.parse_i64(m.value); ok {
				uval = u64(u32(i32(sv)))
			} else {
				continue
			}
			mn := member_ident(m.name, r.allocator)
			cname := fmt.aprintf("%s_%s", name, mn, allocator = r.allocator)
			if used[cname] {
				continue
			}
			used[cname] = true
			writer_linef(w, "%s :: %s(%d)", cname, name, u32(uval))
		}
		writer_blank(w)
		return
	}

	writer_linef(w, "%s :: enum c.int {{", flag_name)
	writer_indent(w)
	seen_flags := make(map[string]bool, len(e.members), r.allocator)
	seen_bits := make(map[int]bool, len(e.members), r.allocator)
	bit_names: [32]string
	max_flag_len := 0
	for m in e.members {
		v, ok := strconv.parse_u64(m.value)
		if !ok {
			continue
		}
		pos, is_pow2 := bit_position(v)
		if !is_pow2 || seen_bits[pos] {
			continue
		}
		mn := member_ident(m.name, r.allocator)
		if seen_flags[mn] {
			continue
		}
		seen_flags[mn] = true
		seen_bits[pos] = true
		if len(mn) > max_flag_len {
			max_flag_len = len(mn)
		}
	}
	clear(&seen_flags)
	clear(&seen_bits)
	for m in e.members {
		v, ok := strconv.parse_u64(m.value)
		if !ok {
			continue
		}
		pos, is_pow2 := bit_position(v)
		if !is_pow2 || seen_bits[pos] {
			continue
		}
		mn := member_ident(m.name, r.allocator)
		if seen_flags[mn] {
			continue
		}
		seen_flags[mn] = true
		seen_bits[pos] = true
		bit_names[pos] = mn
		writer_doc(w, m.doc)
		pad := strings.repeat(" ", max_flag_len - len(mn), r.allocator)
		writer_linef(w, "%s%s = %d,", mn, pad, pos)
	}
	writer_dedent(w)
	writer_line(w, "}")
	writer_linef(w, "%s :: bit_set[%s;c.uint]", name, flag_name)
	// Emit zero and composite/multi-bit mask constants as compile-time bit_set literals.
	for m in e.members {
		uval: u64
		if v, ok := strconv.parse_u64(m.value); ok {
			uval = v
		} else if sv, ok := strconv.parse_i64(m.value); ok {
			uval = u64(u32(i32(sv)))
		} else {
			continue
		}
		if _, is_pow2 := bit_position(uval); is_pow2 {
			continue
		}
		mn := member_ident(m.name, r.allocator)
		cname := fmt.aprintf("%s_%s", name, mn, allocator = r.allocator)
		if used[cname] {
			continue
		}
		used[cname] = true
		mask := u32(uval)
		if mask == 0 {
			writer_linef(w, "%s :: %s{{}}", cname, name)
			continue
		}
		all_named := true
		parts := make([dynamic]string, 0, 8, r.allocator)
		for bit in 0 ..< 32 {
			if (mask & (u32(1) << u32(bit))) != 0 {
				if len(bit_names[bit]) == 0 {
					all_named = false
					break
				}
				append(&parts, fmt.aprintf(".%s", bit_names[bit], allocator = r.allocator))
			}
		}
		if all_named && len(parts) > 0 {
			writer_linef(
				w,
				"%s :: %s{{%s}}",
				cname,
				name,
				strings.join(parts[:], ", ", r.allocator),
			)
		} else {
			writer_linef(w, "%s :: c.uint(0x%x)", cname, mask)
		}
	}
	writer_blank(w)
}

@(private)
bitfield_unit_bits :: proc(type_ref: ^Gir_Type_Ref) -> (bits: int, backing: string) {
	if type_ref == nil {
		return 32, "u32"
	}
	switch type_ref.name {
	case "guint8", "gint8", "uint8", "int8", "guchar", "gchar", "char":
		return 8, "u8"
	case "guint16", "gint16", "uint16", "int16", "gshort", "gushort", "short", "ushort":
		return 16, "u16"
	case "guint64", "gint64", "uint64", "int64":
		return 64, "u64"
	case:
		return 32, "u32"
	}
}

collect_ancestor_fields :: proc(
	r: ^Resolver,
	ns_name: string,
	parent_ref: string,
	out: ^map[string]bool,
) {
	cur_ns := ns_name
	cur_ref := parent_ref
	for _ in 0 ..< 32 {
		if len(cur_ref) == 0 {
			return
		}
		p_ns := cur_ns
		p_name := cur_ref
		if dot := strings.index_byte(p_name, '.'); dot >= 0 {
			p_ns = p_name[:dot]
			p_name = p_name[dot + 1:]
		}
		repo, ok := r.repos[p_ns]
		if !ok {
			return
		}
		found := false
		for cl in repo.namespace.classes {
			if cl.name == p_name {
				found = true
				for f, idx in cl.fields {
					if idx == 0 && len(cl.parent) > 0 {
						continue
					}
					if f.bits > 0 {
						continue
					}
					fname := escape_ident(f.name, r.allocator)
					if len(f.name) == 0 {
						fname = fmt.aprintf("_field_%d", idx, allocator = r.allocator)
					}
					out[fname] = true
				}
				cur_ns = p_ns
				cur_ref = cl.parent
				break
			}
		}
		if !found {
			return
		}
	}
}

emit_struct_fields :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns_name: string,
	fields: []Gir_Field,
	anonymous_first := false,
	ancestor_fields: ^map[string]bool = nil,
	owner_name := "",
) {
	seen := make(map[string]bool, len(fields), r.allocator)
	if ancestor_fields != nil {
		for k, v in ancestor_fields {
			seen[k] = v
		}
	}
	bf_idx := 0
	for i := 0; i < len(fields); {
		f := fields[i]
		if f.bits > 0 {
			// Pack consecutive C bitfield members sharing the same storage unit into Odin bit_field.
			unit_bits, backing := bitfield_unit_bits(f.type_ref)
			start := i
			used_bits := 0
			for i < len(fields) && fields[i].bits > 0 {
				ub, _ := bitfield_unit_bits(fields[i].type_ref)
				if ub != unit_bits || used_bits + fields[i].bits > unit_bits {
					break
				}
				used_bits += fields[i].bits
				i += 1
			}
			// Emit Odin bit_field backing unit
			bf_name := fmt.aprintf("_bits_%d", bf_idx, allocator = r.allocator)
			bf_idx += 1
			writer_linef(w, "%s: bit_field %s {{", bf_name, backing)
			writer_indent(w)
			for j := start; j < i; j += 1 {
				bf := fields[j]
				mname := escape_ident(bf.name, r.allocator)
				if len(bf.name) == 0 {
					mname = fmt.aprintf("_b_%d", j, allocator = r.allocator)
				}
				if seen[mname] {
					mname = fmt.aprintf("%s_%d", mname, j, allocator = r.allocator)
				}
				seen[mname] = true
				writer_linef(w, "%s: %s | %d,", mname, backing, bf.bits)
			}
			writer_dedent(w)
			writer_line(w, "},")
			continue
		}

		idx := i
		i += 1
		fname := escape_ident(f.name, r.allocator)
		if len(f.name) == 0 {
			fname = fmt.aprintf("_field_%d", idx, allocator = r.allocator)
		}
		if seen[fname] {
			if len(owner_name) > 0 {
				fname = fmt.aprintf("%s_%s", fname, owner_name, allocator = r.allocator)
			} else {
				fname = fmt.aprintf("%s_%d", fname, idx, allocator = r.allocator)
			}
		}
		seen[fname] = true

		if f.nested_union != nil {
			writer_doc(w, f.doc)
			if len(f.nested_union.fields) == 0 {
				writer_linef(w, "%s: struct #raw_union {{}},", fname)
			} else {
				writer_linef(w, "%s: struct #raw_union {{", fname)
				writer_indent(w)
				emit_struct_fields(w, r, ns_name, f.nested_union.fields)
				writer_dedent(w)
				writer_line(w, "},")
			}
			continue
		}
		if f.nested_record != nil {
			writer_doc(w, f.doc)
			if len(f.nested_record.fields) == 0 {
				writer_linef(w, "%s: struct {{}},", fname)
			} else {
				writer_linef(w, "%s: struct {{", fname)
				writer_indent(w)
				emit_struct_fields(w, r, ns_name, f.nested_record.fields)
				writer_dedent(w)
				writer_line(w, "},")
			}
			continue
		}

		ftype: string
		if f.callback != nil {
			ftype = format_callback_type(r, ns_name, f.callback^)
		} else if f.type_ref != nil {
			ftype = resolve_type_expr(r, ns_name, f.type_ref)
		}
		if len(ftype) == 0 {
			ftype = "rawptr"
		}
		writer_doc(w, f.doc)
		if idx == 0 && anonymous_first {
			writer_linef(w, "using _: %s,", ftype)
		} else {
			writer_linef(w, "%s: %s,", fname, ftype)
		}
	}
}

emit_record :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns_name: string,
	rec: Gir_Record,
	used: ^map[string]bool,
) {
	name := escape_ident(rec.name, r.allocator)
	if used[name] {
		return
	}
	used[name] = true
	writer_doc(w, rec.doc)

	if rec.pointer {
		writer_linef(w, "%s :: distinct rawptr", name)
		writer_blank(w)
		return
	}

	if rec.opaque || rec.disguised || len(rec.fields) == 0 {
		writer_linef(w, "%s :: struct {{}}", name)
		writer_blank(w)
		return
	}

	if rec.align > 0 {
		writer_linef(w, "%s :: struct #align(%d) {{", name, rec.align)
	} else {
		writer_linef(w, "%s :: struct {{", name)
	}
	writer_indent(w)
	emit_struct_fields(w, r, ns_name, rec.fields)
	writer_dedent(w)
	writer_line(w, "}")
	writer_blank(w)
}

emit_union :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns_name: string,
	u: Gir_Union,
	used: ^map[string]bool,
) {
	name := escape_ident(u.name, r.allocator)
	if used[name] {
		return
	}
	used[name] = true
	writer_doc(w, u.doc)

	if len(u.fields) == 0 {
		writer_linef(w, "%s :: struct #raw_union {{}}", name)
		writer_blank(w)
		return
	}

	writer_linef(w, "%s :: struct #raw_union {{", name)
	writer_indent(w)
	emit_struct_fields(w, r, ns_name, u.fields)
	writer_dedent(w)
	writer_line(w, "}")
	writer_blank(w)
}

emit_class :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns_name: string,
	cl: Gir_Class,
	used: ^map[string]bool,
) {
	name := escape_ident(cl.name, r.allocator)
	if used[name] {
		return
	}
	used[name] = true
	writer_doc(w, cl.doc)
	if len(cl.parent) > 0 {
		writer_linef(w, "// parent: %s", cl.parent)
	}
	if len(cl.fields) == 0 {
		if len(cl.parent) > 0 {
			parent_ref := Gir_Type_Ref{name = cl.parent}
			parent_type := resolve_type_expr(r, ns_name, &parent_ref)
			if len(parent_type) > 0 && parent_type != "rawptr" {
				writer_linef(w, "%s :: struct {{", name)
				writer_indent(w)
				writer_linef(w, "using _: %s,", parent_type)
				writer_dedent(w)
				writer_line(w, "}")
				writer_blank(w)
				return
			}
		}
		writer_linef(w, "%s :: struct {{}}", name)
		writer_blank(w)
		return
	}

	writer_linef(w, "%s :: struct {{", name)
	writer_indent(w)
	ancestor_fields: map[string]bool
	if len(cl.parent) > 0 {
		ancestor_fields = make(map[string]bool, 16, r.allocator)
		collect_ancestor_fields(r, ns_name, cl.parent, &ancestor_fields)
	}
	emit_struct_fields(
		w,
		r,
		ns_name,
		cl.fields,
		len(cl.parent) > 0,
		&ancestor_fields if len(cl.parent) > 0 else nil,
		name,
	)
	writer_dedent(w)
	writer_line(w, "}")
	writer_blank(w)
}

emit_interface :: proc(w: ^Writer, r: ^Resolver, iface: Gir_Interface, used: ^map[string]bool) {
	name := escape_ident(iface.name, r.allocator)
	if used[name] {
		return
	}
	used[name] = true
	writer_doc(w, iface.doc)
	writer_linef(w, "%s :: struct {{}}", name)
	writer_blank(w)
}

emit_callback :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns_name: string,
	cb: Gir_Callable,
	used: ^map[string]bool,
) {
	name := escape_ident(cb.name, r.allocator)
	if used[name] {
		return
	}
	used[name] = true
	writer_doc(w, cb.doc)
	writer_linef(w, "%s :: %s", name, format_callback_type(r, ns_name, cb))
	writer_blank(w)
}
