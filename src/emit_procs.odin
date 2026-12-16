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

emit_callable_decl :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns: Gir_Namespace,
	cb: Gir_Callable,
	used: ^map[string]bool,
	seen_links: ^map[string]bool,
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
	writer_linef(w, `@(link_name = "%s")`, cb.c_identifier)
	if len(ret) > 0 {
		writer_linef(w, `%s :: proc(%s) -> %s ---`, odin_name, params, ret)
	} else {
		writer_linef(w, `%s :: proc(%s) ---`, odin_name, params)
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

	for cb in ns.functions {
		emit_callable_decl(w, r, ns, cb, used, &seen_links)
	}
	for e in ns.enums {
		emit_get_type_decl(w, r, ns, e.glib_get_type, used, &seen_links)
		for cb in e.functions {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
	}
	for b in ns.bitfields {
		emit_get_type_decl(w, r, ns, b.glib_get_type, used, &seen_links)
		for cb in b.functions {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
	}
	for rec in ns.records {
		emit_get_type_decl(w, r, ns, rec.glib_get_type, used, &seen_links)
		for cb in rec.constructors {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
		for cb in rec.methods {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
		for cb in rec.functions {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
	}
	for u in ns.unions {
		emit_get_type_decl(w, r, ns, u.glib_get_type, used, &seen_links)
		for cb in u.constructors {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
		for cb in u.methods {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
		for cb in u.functions {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
	}
	for cl in ns.classes {
		emit_get_type_decl(w, r, ns, cl.glib_get_type, used, &seen_links, get_type_map)
		for cb in cl.constructors {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
		for cb in cl.methods {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
		for cb in cl.functions {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
	}
	for iface in ns.interfaces {
		emit_get_type_decl(w, r, ns, iface.glib_get_type, used, &seen_links, get_type_map)
		for cb in iface.methods {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
		for cb in iface.functions {
			emit_callable_decl(w, r, ns, cb, used, &seen_links)
		}
	}

	writer_dedent(w)
	writer_line(w, "}")
	writer_blank(w)
}
