package main

import "core:fmt"
import "core:slice"
import "core:strings"

// Emit minimal opt-in signal name constants for classes and interfaces.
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
		cl_upper := strings.to_upper(escape_ident(cl.name, r.allocator), r.allocator)
		for sig in cl.signals {
			sig_upper, _ := strings.replace_all(
				strings.to_upper(sig.name, r.allocator),
				"-",
				"_",
				r.allocator,
			)
			cname := fmt.aprintf("SIGNAL_%s_%s", cl_upper, sig_upper, allocator = r.allocator)
			if used[cname] {
				continue
			}
			used[cname] = true
			writer_linef(w, `%s :: "%s"`, cname, sig.name)
		}
	}
	for iface in ns.interfaces {
		if len(iface.signals) == 0 {
			continue
		}
		if_upper := strings.to_upper(escape_ident(iface.name, r.allocator), r.allocator)
		for sig in iface.signals {
			sig_upper, _ := strings.replace_all(
				strings.to_upper(sig.name, r.allocator),
				"-",
				"_",
				r.allocator,
			)
			cname := fmt.aprintf("SIGNAL_%s_%s", if_upper, sig_upper, allocator = r.allocator)
			if used[cname] {
				continue
			}
			used[cname] = true
			writer_linef(w, `%s :: "%s"`, cname, sig.name)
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

	// Emit package header with exact actually-referenced imports (handles transitive deps cleanly)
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
