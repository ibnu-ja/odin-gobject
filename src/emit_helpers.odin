package main

import "core:fmt"
import "core:mem"
import "core:slice"
import "core:strings"

signal_pascal_name :: proc(name: string, allocator: mem.Allocator) -> string {
	b := strings.builder_make(allocator)
	cap_next := true
	for i := 0; i < len(name); i += 1 {
		ch := name[i]
		if ch == '-' || ch == '_' {
			cap_next = true
			continue
		}
		if cap_next && ch >= 'a' && ch <= 'z' {
			strings.write_byte(&b, ch - ('a' - 'A'))
		} else {
			strings.write_byte(&b, ch)
		}
		cap_next = false
	}
	return strings.to_string(b)
}

emit_signal_callback_type :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns_name: string,
	owner_name: string,
	sig: Gir_Callable,
	used: ^map[string]bool,
) {
	sig_pascal := signal_pascal_name(sig.name, r.allocator)
	tname := fmt.aprintf("%s%sCallback", owner_name, sig_pascal, allocator = r.allocator)
	if used[tname] {
		return
	}
	used[tname] = true

	pb := strings.builder_make(r.allocator)
	fmt.sbprintf(&pb, "self: ^%s", owner_name)
	mid := format_param_list(r, ns_name, sig)
	if len(mid) > 0 {
		fmt.sbprintf(&pb, ", %s", mid)
	}
	strings.write_string(&pb, ", user_data: rawptr")

	ret := format_return_type(r, ns_name, sig.return_value)
	if len(ret) > 0 {
		writer_linef(w, "%s :: #type proc \"c\" (%s) -> %s", tname, strings.to_string(pb), ret)
	} else {
		writer_linef(w, "%s :: #type proc \"c\" (%s)", tname, strings.to_string(pb))
	}
}

// Emit minimal opt-in signal name constants and callback types for classes and interfaces.
emit_signal_constants :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns: Gir_Namespace,
	used: ^map[string]bool,
) {
	for cl in ns.classes {
		if len(cl.signals) == 0 {
			continue
		}
		cl_name := escape_ident(cl.name, r.allocator)
		cl_upper := strings.to_upper(cl_name, r.allocator)
		for sig in cl.signals {
			sig_upper, _ := strings.replace_all(
				strings.to_upper(sig.name, r.allocator),
				"-",
				"_",
				r.allocator,
			)
			cname := fmt.aprintf("SIGNAL_%s_%s", cl_upper, sig_upper, allocator = r.allocator)
			if !used[cname] {
				used[cname] = true
				writer_linef(w, `%s :: "%s"`, cname, sig.name)
			}
			emit_signal_callback_type(w, r, ns.name, cl_name, sig, used)
		}
	}
	for iface in ns.interfaces {
		if len(iface.signals) == 0 {
			continue
		}
		if_name := escape_ident(iface.name, r.allocator)
		if_upper := strings.to_upper(if_name, r.allocator)
		for sig in iface.signals {
			sig_upper, _ := strings.replace_all(
				strings.to_upper(sig.name, r.allocator),
				"-",
				"_",
				r.allocator,
			)
			cname := fmt.aprintf("SIGNAL_%s_%s", if_upper, sig_upper, allocator = r.allocator)
			if !used[cname] {
				used[cname] = true
				writer_linef(w, `%s :: "%s"`, cname, sig.name)
			}
			emit_signal_callback_type(w, r, ns.name, if_name, sig, used)
		}
	}
}

emit_property_constants :: proc(
	w: ^Writer,
	r: ^Resolver,
	ns: Gir_Namespace,
	used: ^map[string]bool,
) {
	for cl in ns.classes {
		if len(cl.properties) == 0 {
			continue
		}
		cl_upper := strings.to_upper(escape_ident(cl.name, r.allocator), r.allocator)
		for prop in cl.properties {
			prop_upper, _ := strings.replace_all(
				strings.to_upper(prop.name, r.allocator),
				"-",
				"_",
				r.allocator,
			)
			cname := fmt.aprintf("PROP_%s_%s", cl_upper, prop_upper, allocator = r.allocator)
			if used[cname] {
				continue
			}
			used[cname] = true
			writer_linef(w, `%s :: "%s"`, cname, prop.name)
		}
	}
	for iface in ns.interfaces {
		if len(iface.properties) == 0 {
			continue
		}
		if_upper := strings.to_upper(escape_ident(iface.name, r.allocator), r.allocator)
		for prop in iface.properties {
			prop_upper, _ := strings.replace_all(
				strings.to_upper(prop.name, r.allocator),
				"-",
				"_",
				r.allocator,
			)
			cname := fmt.aprintf("PROP_%s_%s", if_upper, prop_upper, allocator = r.allocator)
			if used[cname] {
				continue
			}
			used[cname] = true
			writer_linef(w, `%s :: "%s"`, cname, prop.name)
		}
	}
}

// Emit a complete Odin package file for one namespace.
emit_namespace :: proc(r: ^Resolver, ns_name: string) -> (output: string, ok: bool) {
	repo, exists := r.repos[ns_name]
	if !exists {
		return "", false
	}
	ns := repo.namespace
	w := writer_init(r.allocator)
	used := make(map[string]bool, 1024, r.allocator)
	body := writer_init(r.allocator)
	r.active_deps = make(map[string]bool, 16, r.allocator)
	defer {r.active_deps = nil}

	// Types first
	for a in ns.aliases {
		emit_alias(&body, r, ns.name, a, &used)
	}
	for e in ns.enums {
		emit_enum(&body, r, e, &used)
	}
	for b in ns.bitfields {
		emit_bitfield(&body, r, b, &used)
	}
	for cb in ns.callbacks {
		emit_callback(&body, r, ns.name, cb, &used)
	}
	for rec in ns.records {
		emit_record(&body, r, ns.name, rec, &used)
	}
	for u in ns.unions {
		emit_union(&body, r, ns.name, u, &used)
	}
	for cl in ns.classes {
		emit_class(&body, r, ns.name, cl, &used)
	}
	for iface in ns.interfaces {
		emit_interface(&body, r, iface, &used)
	}

	// Constants
	for k in ns.constants {
		emit_constant(&body, r, ns.name, k, &used)
	}
	if len(ns.constants) > 0 {
		writer_blank(&body)
	}

	// Foreign procs
	emit_namespace_procs(&body, r, ns, &used)

	// Signal name constants
	emit_signal_constants(&body, r, ns, &used)

	// Property name constants
	emit_property_constants(&body, r, ns, &used)

	// Emit imports for namespaces actually referenced by this file.
	pkg := pkg_name_for_ns(ns.name, r.allocator)
	writer_linef(&w, "package %s", pkg)
	writer_blank(&w)
	writer_line(&w, `import "core:c"`)

	deps := make([dynamic]string, 0, len(r.active_deps), r.allocator)
	for dep in r.active_deps {
		if dep != ns.name {
			append(&deps, dep)
		}
	}
	slice.sort(deps[:])
	for dep in deps {
		dep_pkg := pkg_name_for_ns(dep, r.allocator)
		writer_linef(&w, `import %s "../%s"`, dep_pkg, dep_pkg)
	}
	writer_blank(&w)
	writer_raw(&w, writer_to_string(&body))

	return writer_to_string(&w), true
}
