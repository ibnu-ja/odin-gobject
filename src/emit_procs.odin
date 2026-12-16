package main

import "core:fmt"
import "core:strings"

emit_foreign_import :: proc(w: ^Writer, r: ^Resolver, ns: Gir_Namespace) -> bool {
	libs := shared_lib_names(ns.shared_library, r.allocator)
	if len(libs) == 0 {
		return false
	}
	if len(libs) == 1 {
		writer_linef(w, `foreign import lib "system:%s"`, libs[0])
	} else {
		writer_line(w, "foreign import lib {")
		writer_indent(w)
		for lib in libs {
			writer_linef(w, `"system:%s",`, lib)
		}
		writer_dedent(w)
		writer_line(w, "}")
	}
	writer_blank(w)
	return true
}

@(private)
format_transfer :: proc(t: Gir_Transfer) -> string {
	switch t {
	case .Container:
		return "container"
	case .Full:
		return "full"
	case .None:
		return "none"
	}
	return "none"
}

@(private)
format_param_list :: proc(
	r: ^Resolver,
	ns_name: string,
	cb: Gir_Callable,
	is_signal: bool = false,
) -> string {
	b := strings.builder_make(r.allocator)
	first := true
	used_names := make(map[string]bool, len(cb.params) + 2, r.allocator)

	write_sep :: proc(b: ^strings.Builder, first: ^bool) {
		if !first^ {
			strings.write_string(b, ", ")
		}
		first^ = false
	}

	if cb.instance_param != nil {
		pname := escape_ident(cb.instance_param.name, r.allocator)
		if len(cb.instance_param.name) == 0 {
			pname = "self"
		}
		used_names[pname] = true
		ptype := resolve_type_expr(r, ns_name, cb.instance_param.type_ref, false)
		if len(ptype) == 0 {
			ptype = "rawptr"
		}
		write_sep(&b, &first)
		fmt.sbprintf(&b, "%s: %s", pname, ptype)
	}

	for p, idx in cb.params {
		write_sep(&b, &first)
		if p.is_varargs {
			strings.write_string(&b, "#c_vararg args: ..any")
			continue
		}
		pname := escape_ident(p.name, r.allocator)
		if len(p.name) == 0 {
			pname = fmt.aprintf("arg_%d", idx, allocator = r.allocator)
		}
		if used_names[pname] {
			pname = fmt.aprintf("%s_%d", pname, idx, allocator = r.allocator)
		}
		used_names[pname] = true

		is_out := p.direction == .Out || p.direction == .Inout
		ptype := resolve_type_expr(r, ns_name, p.type_ref, is_out)
		if len(ptype) == 0 {
			ptype = "rawptr"
		}
		// GObject signal parameters often omit c:type on <type name="..."/>;
		// classes, interfaces, records, and unions are always passed by pointer in signals.
		if is_signal &&
		   p.type_ref != nil &&
		   len(p.type_ref.c_type) == 0 &&
		   !p.type_ref.is_array &&
		   !strings.has_prefix(ptype, "^") &&
		   ptype != "rawptr" &&
		   ptype != "cstring" {
			key := p.type_ref.name
			if !strings.contains(key, ".") {
				key = fmt.aprintf("%s.%s", ns_name, key, allocator = r.allocator)
			}
			if rt, ok := r.type_table[key]; ok {
				if rt.kind == .Class ||
				   rt.kind == .Interface ||
				   rt.kind == .Record ||
				   rt.kind == .Union {
					ptype = fmt.aprintf("^%s", ptype, allocator = r.allocator)
				}
			}
		}
		fmt.sbprintf(&b, "%s: %s", pname, ptype)
	}

	if cb.throws {
		write_sep(&b, &first)
		if ns_name == "GLib" {
			strings.write_string(&b, "error_: ^^Error")
		} else {
			if _, ok := r.repos["GLib"]; ok {
				if r.active_deps != nil {
					r.active_deps["GLib"] = true
				}
				strings.write_string(&b, "error_: ^^glib.Error")
			} else {
				strings.write_string(&b, "error_: ^rawptr")
			}
		}
	}

	return strings.to_string(b)
}

@(private)
format_return_type :: proc(r: ^Resolver, ns_name: string, ret: ^Gir_Return) -> string {
	if ret == nil || ret.type_ref == nil {
		return ""
	}
	return resolve_type_expr(r, ns_name, ret.type_ref, false)
}

format_callback_type :: proc(r: ^Resolver, ns_name: string, cb: Gir_Callable) -> string {
	params := format_param_list(r, ns_name, cb)
	ret := format_return_type(r, ns_name, cb.return_value)
	if len(ret) > 0 {
		return fmt.aprintf(`#type proc "c" (%s) -> %s`, params, ret, allocator = r.allocator)
	}
	return fmt.aprintf(`#type proc "c" (%s)`, params, allocator = r.allocator)
}

@(private)
callable_odin_name :: proc(
	r: ^Resolver,
	ns: Gir_Namespace,
	c_id: string,
	fallback: string,
) -> string {
	name := c_id
	if len(name) == 0 {
		name = fallback
	}
	// Strip namespace c:symbol-prefixes if present (e.g. "gtk_widget_show" -> "widget_show")
	if len(ns.c_symbol_prefixes) > 0 {
		prefixes := strings.split(ns.c_symbol_prefixes, ",", r.allocator)
		for p in prefixes {
			pf := strings.trim_space(p)
			if len(pf) == 0 {
				continue
			}
			pf_under := fmt.aprintf("%s_", pf, allocator = r.allocator)
			if strings.has_prefix(name, pf_under) && len(name) > len(pf_under) {
				name = name[len(pf_under):]
				break
			}
		}
	}
	return escape_ident(name, r.allocator)
}

Proc_Overload_Wrapper :: struct {
	name:   string,
	params: string,
	args:   string,
}

Proc_Overload_Group :: struct {
	odin_name: string,
	raw_name:  string,
	ret:       string,
	wrappers:  [dynamic]Proc_Overload_Wrapper,
}

@(private)
is_int_type_name :: proc(t: string) -> bool {
	switch t {
	case "c.int",
	     "c.uint",
	     "c.long",
	     "c.ulong",
	     "c.size_t",
	     "c.ssize_t",
	     "c.int8_t",
	     "c.uint8_t",
	     "c.int16_t",
	     "c.uint16_t",
	     "c.int32_t",
	     "c.uint32_t",
	     "c.int64_t",
	     "c.uint64_t",
	     "i8",
	     "u8",
	     "i16",
	     "u16",
	     "i32",
	     "u32",
	     "i64",
	     "u64",
	     "int",
	     "uint":
		return true
	}
	return false
}

@(private)
build_cstrv_wrapper :: proc(
	r: ^Resolver,
	ns_name: string,
	cb: Gir_Callable,
	odin_name: string,
	used: ^map[string]bool,
) -> (
	wrap: Proc_Overload_Wrapper,
	ok: bool,
) {
	if ns_name != "GLib" {
		if _, has_glib := r.repos["GLib"]; !has_glib {
			return {}, false
		}
	}
	has_cstrv := false
	for p in cb.params {
		is_out := p.direction == .Out || p.direction == .Inout
		if !is_out && resolve_type_expr(r, ns_name, p.type_ref, false) == "[^]cstring" {
			has_cstrv = true
		}
	}
	if !has_cstrv {
		return {}, false
	}

	wrap_name := fmt.aprintf("%s_strings", odin_name, allocator = r.allocator)
	if used[wrap_name] {
		return {}, false
	}
	used[wrap_name] = true

	cstrv_fn := "glib.cstrv"
	if ns_name == "GLib" {
		cstrv_fn = "cstrv"
	} else if r.active_deps != nil {
		r.active_deps["GLib"] = true
	}

	pb := strings.builder_make(r.allocator)
	ab := strings.builder_make(r.allocator)
	first := true
	used_names := make(map[string]bool, len(cb.params) + 2, r.allocator)

	write_sep :: proc(pb, ab: ^strings.Builder, first: ^bool) {
		if !first^ {
			strings.write_string(pb, ", ")
			strings.write_string(ab, ", ")
		}
		first^ = false
	}

	if cb.instance_param != nil {
		pname := escape_ident(cb.instance_param.name, r.allocator)
		if len(cb.instance_param.name) == 0 {
			pname = "self"
		}
		used_names[pname] = true
		ptype := resolve_type_expr(r, ns_name, cb.instance_param.type_ref, false)
		if len(ptype) == 0 {
			ptype = "rawptr"
		}
		write_sep(&pb, &ab, &first)
		fmt.sbprintf(&pb, "%s: %s", pname, ptype)
		strings.write_string(&ab, pname)
	}

	for p, idx in cb.params {
		pname := escape_ident(p.name, r.allocator)
		if len(p.name) == 0 {
			pname = fmt.aprintf("arg_%d", idx, allocator = r.allocator)
		}
		if used_names[pname] {
			pname = fmt.aprintf("%s_%d", pname, idx, allocator = r.allocator)
		}
		used_names[pname] = true

		is_out := p.direction == .Out || p.direction == .Inout
		ptype := resolve_type_expr(r, ns_name, p.type_ref, is_out)
		if len(ptype) == 0 {
			ptype = "rawptr"
		}
		write_sep(&pb, &ab, &first)
		if !is_out && ptype == "[^]cstring" {
			fmt.sbprintf(&pb, "%s: []string", pname)
			fmt.sbprintf(&ab, "%s(%s, allocator)", cstrv_fn, pname)
		} else {
			fmt.sbprintf(&pb, "%s: %s", pname, ptype)
			strings.write_string(&ab, pname)
		}
	}

	if cb.throws {
		write_sep(&pb, &ab, &first)
		if ns_name == "GLib" {
			strings.write_string(&pb, "error_: ^^Error")
		} else {
			strings.write_string(&pb, "error_: ^^glib.Error")
		}
		strings.write_string(&ab, "error_")
	}

	if !first {
		strings.write_string(&pb, ", ")
	}
	strings.write_string(&pb, "allocator := context.temp_allocator")

	return Proc_Overload_Wrapper {
			name = wrap_name,
			params = strings.to_string(pb),
			args = strings.to_string(ab),
		},
		true
}

@(private)
build_slice_wrapper :: proc(
	r: ^Resolver,
	ns_name: string,
	cb: Gir_Callable,
	odin_name: string,
	used: ^map[string]bool,
) -> (
	wrap: Proc_Overload_Wrapper,
	ok: bool,
) {
	// Map array_param_idx -> len_param_idx, and track which len_param_idx are consumed.
	arr_to_len := make(map[int]int, 4, r.allocator)
	len_to_arr := make(map[int]int, 4, r.allocator)

	for p, idx in cb.params {
		if p.direction != .In || p.type_ref == nil || !p.type_ref.is_array {
			continue
		}
		li := p.type_ref.length_index
		if li < 0 || li >= len(cb.params) || li == idx {
			continue
		}
		if _, dup := len_to_arr[li]; dup {
			// Shared length parameter: skip this proc for simplicity.
			return {}, false
		}
		lp := cb.params[li]
		if lp.direction != .In || lp.is_varargs {
			continue
		}
		ptype := resolve_type_expr(r, ns_name, p.type_ref, false)
		ltype := resolve_type_expr(r, ns_name, lp.type_ref, false)
		if !strings.has_prefix(ptype, "[^]") || !is_int_type_name(ltype) {
			continue
		}
		arr_to_len[idx] = li
		len_to_arr[li] = idx
	}

	if len(arr_to_len) == 0 {
		return {}, false
	}

	wrap_name := fmt.aprintf("%s_slice", odin_name, allocator = r.allocator)
	if used[wrap_name] {
		return {}, false
	}
	used[wrap_name] = true

	// Precompute Odin parameter names so len forwarding uses the exact array param name.
	pnames := make([]string, len(cb.params), r.allocator)
	used_names := make(map[string]bool, len(cb.params) + 2, r.allocator)
	if cb.instance_param != nil {
		iname := escape_ident(cb.instance_param.name, r.allocator)
		if len(cb.instance_param.name) == 0 {
			iname = "self"
		}
		used_names[iname] = true
	}
	for p, idx in cb.params {
		pname := escape_ident(p.name, r.allocator)
		if len(p.name) == 0 {
			pname = fmt.aprintf("arg_%d", idx, allocator = r.allocator)
		}
		if used_names[pname] {
			pname = fmt.aprintf("%s_%d", pname, idx, allocator = r.allocator)
		}
		used_names[pname] = true
		pnames[idx] = pname
	}

	pb := strings.builder_make(r.allocator)
	ab := strings.builder_make(r.allocator)
	first_p := true
	first_a := true

	write_psep :: proc(pb: ^strings.Builder, first: ^bool) {
		if !first^ {
			strings.write_string(pb, ", ")
		}
		first^ = false
	}
	write_asep :: proc(ab: ^strings.Builder, first: ^bool) {
		if !first^ {
			strings.write_string(ab, ", ")
		}
		first^ = false
	}

	if cb.instance_param != nil {
		iname := escape_ident(cb.instance_param.name, r.allocator)
		if len(cb.instance_param.name) == 0 {
			iname = "self"
		}
		itype := resolve_type_expr(r, ns_name, cb.instance_param.type_ref, false)
		if len(itype) == 0 {
			itype = "rawptr"
		}
		write_psep(&pb, &first_p)
		fmt.sbprintf(&pb, "%s: %s", iname, itype)
		write_asep(&ab, &first_a)
		strings.write_string(&ab, iname)
	}

	for p, idx in cb.params {
		pname := pnames[idx]
		is_out := p.direction == .Out || p.direction == .Inout
		ptype := resolve_type_expr(r, ns_name, p.type_ref, is_out)
		if len(ptype) == 0 {
			ptype = "rawptr"
		}

		if arr_idx, is_len := len_to_arr[idx]; is_len {
			write_asep(&ab, &first_a)
			fmt.sbprintf(&ab, "%s(len(%s))", ptype, pnames[arr_idx])
			continue
		}

		if _, is_arr := arr_to_len[idx]; is_arr {
			elem := ptype[3:] // strip "[^]"
			write_psep(&pb, &first_p)
			fmt.sbprintf(&pb, "%s: []%s", pname, elem)
			write_asep(&ab, &first_a)
			fmt.sbprintf(&ab, "raw_data(%s)", pname)
			continue
		}

		write_psep(&pb, &first_p)
		fmt.sbprintf(&pb, "%s: %s", pname, ptype)
		write_asep(&ab, &first_a)
		strings.write_string(&ab, pname)
	}

	if cb.throws {
		write_psep(&pb, &first_p)
		write_asep(&ab, &first_a)
		if ns_name == "GLib" {
			strings.write_string(&pb, "error_: ^^Error")
		} else {
			if _, ok := r.repos["GLib"]; ok {
				if r.active_deps != nil {
					r.active_deps["GLib"] = true
				}
				strings.write_string(&pb, "error_: ^^glib.Error")
			} else {
				strings.write_string(&pb, "error_: ^rawptr")
			}
		}
		strings.write_string(&ab, "error_")
	}

	return Proc_Overload_Wrapper {
			name = wrap_name,
			params = strings.to_string(pb),
			args = strings.to_string(ab),
		},
		true
}

@(private)
build_proc_overload_group :: proc(
	r: ^Resolver,
	ns_name: string,
	cb: Gir_Callable,
	odin_name: string,
	ret: string,
	used: ^map[string]bool,
) -> (
	grp: Proc_Overload_Group,
	ok: bool,
) {
	for p in cb.params {
		if p.is_varargs {
			return {}, false
		}
	}
	raw_name := fmt.aprintf("%s_c", odin_name, allocator = r.allocator)
	if used[raw_name] {
		return {}, false
	}

	wrappers := make([dynamic]Proc_Overload_Wrapper, 0, 2, r.allocator)
	if sw, sok := build_cstrv_wrapper(r, ns_name, cb, odin_name, used); sok {
		append(&wrappers, sw)
	}
	if lv, lok := build_slice_wrapper(r, ns_name, cb, odin_name, used); lok {
		append(&wrappers, lv)
	}
	if len(wrappers) == 0 {
		return {}, false
	}

	used[raw_name] = true
	return Proc_Overload_Group {
			odin_name = odin_name,
			raw_name = raw_name,
			ret = ret,
			wrappers = wrappers,
		},
		true
}

emit_callable_decl :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns: Gir_Namespace,
	cb: Gir_Callable,
	used: ^map[string]bool,
	seen_links: ^map[string]bool,
	overloads: ^[dynamic]Proc_Overload_Group = nil,
) {
	if len(cb.c_identifier) == 0 || !cb.introspectable {
		return
	}
	if seen_links[cb.c_identifier] {
		return
	}
	odin_name := callable_odin_name(r, ns, cb.c_identifier, cb.name)
	if used[odin_name] {
		odin_name = escape_ident(cb.c_identifier, r.allocator)
	}
	if used[odin_name] {
		return
	}
	used[odin_name] = true
	seen_links[cb.c_identifier] = true

	writer_doc(w, cb.doc)
	if cb.return_value != nil {
		if cb.return_value.transfer != .None || cb.return_value.nullable {
			writer_linef(
				w,
				"// return transfer: %s, nullable: %v",
				format_transfer(cb.return_value.transfer),
				cb.return_value.nullable,
			)
		}
	}
	params := format_param_list(r, ns.name, cb)
	ret := format_return_type(r, ns.name, cb.return_value)
	decl_name := odin_name
	if overloads != nil {
		if grp, ok := build_proc_overload_group(r, ns.name, cb, odin_name, ret, used); ok {
			decl_name = grp.raw_name
			append(overloads, grp)
		}
	}
	writer_linef(w, `@(link_name = "%s")`, cb.c_identifier)
	if len(ret) > 0 {
		writer_linef(w, `%s :: proc(%s) -> %s ---`, decl_name, params, ret)
	} else {
		writer_linef(w, `%s :: proc(%s) ---`, decl_name, params)
	}
}

emit_get_type_decl :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns: Gir_Namespace,
	c_id: string,
	used: ^map[string]bool,
	seen_links: ^map[string]bool,
	get_type_map: ^map[string]string = nil,
) {
	if len(c_id) == 0 || c_id == "intern" {
		return
	}
	if seen_links[c_id] {
		return
	}
	odin_name := callable_odin_name(r, ns, c_id, c_id)
	if used[odin_name] {
		odin_name = escape_ident(c_id, r.allocator)
	}
	if used[odin_name] {
		return
	}
	used[odin_name] = true
	seen_links[c_id] = true
	if get_type_map != nil {
		get_type_map[c_id] = odin_name
	}
	writer_linef(w, `@(link_name = "%s")`, c_id)
	writer_linef(w, `%s :: proc() -> c.size_t ---`, odin_name)
}

emit_namespace_procs :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns: Gir_Namespace,
	used: ^map[string]bool,
	get_type_map: ^map[string]string = nil,
) {
	has_lib := emit_foreign_import(w, r, ns)
	if !has_lib {
		return
	}

	writer_line(w, `foreign lib {`)
	writer_indent(w)

	seen_links := make(map[string]bool, 512, r.allocator)
	overloads := make([dynamic]Proc_Overload_Group, 0, 16, r.allocator)

	for cb in ns.functions {
		emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
	}
	for e in ns.enums {
		emit_get_type_decl(w, r, ns, e.glib_get_type, used, &seen_links)
		for cb in e.functions {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
	}
	for b in ns.bitfields {
		emit_get_type_decl(w, r, ns, b.glib_get_type, used, &seen_links)
		for cb in b.functions {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
	}
	for rec in ns.records {
		emit_get_type_decl(w, r, ns, rec.glib_get_type, used, &seen_links)
		for cb in rec.constructors {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
		for cb in rec.methods {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
		for cb in rec.functions {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
	}
	for u in ns.unions {
		emit_get_type_decl(w, r, ns, u.glib_get_type, used, &seen_links)
		for cb in u.constructors {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
		for cb in u.methods {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
		for cb in u.functions {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
	}
	for cl in ns.classes {
		emit_get_type_decl(w, r, ns, cl.glib_get_type, used, &seen_links, get_type_map)
		for cb in cl.constructors {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
		for cb in cl.methods {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
		for cb in cl.functions {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
	}
	for iface in ns.interfaces {
		emit_get_type_decl(w, r, ns, iface.glib_get_type, used, &seen_links, get_type_map)
		for cb in iface.methods {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
		for cb in iface.functions {
			emit_callable_decl(w, r, ns, cb, used, &seen_links, &overloads)
		}
	}

	writer_dedent(w)
	writer_line(w, "}")
	writer_blank(w)

	for grp in overloads {
		for wr in grp.wrappers {
			if len(grp.ret) > 0 {
				writer_linef(w, "%s :: proc(%s) -> %s {{", wr.name, wr.params, grp.ret)
				writer_linef(w, "	return %s(%s)", grp.raw_name, wr.args)
			} else {
				writer_linef(w, "%s :: proc(%s) {{", wr.name, wr.params)
				writer_linef(w, "	%s(%s)", grp.raw_name, wr.args)
			}
			writer_line(w, "}")
		}
		writer_linef(w, "%s :: proc {{", grp.odin_name)
		writer_linef(w, "	%s,", grp.raw_name)
		for wr in grp.wrappers {
			writer_linef(w, "	%s,", wr.name)
		}
		writer_line(w, "}")
	}
	if len(overloads) > 0 {
		writer_blank(w)
	}
}
