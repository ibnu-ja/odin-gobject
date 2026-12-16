package main

import "core:fmt"
import "core:mem"
import "core:os"
import "core:slice"
import "core:strings"

Type_Kind :: enum {
	Unknown,
	Alias,
	Enum,
	Bitfield,
	Record,
	Union,
	Class,
	Interface,
	Callback,
}

Resolved_Type :: struct {
	ns:   string,
	name: string,
	kind: Type_Kind,
}

Resolver :: struct {
	allocator:    mem.Allocator,
	search_paths: []string,
	repos:        map[string]Gir_Repository,
	type_table:   map[string]Resolved_Type, // "Ns.TypeName" -> Resolved_Type
	c_type_table: map[string]Resolved_Type, // "GtkWidget" -> Resolved_Type
	topo_order:   []string,
	active_deps:  map[string]bool, // transitive namespaces referenced while emitting current file
}

resolver_init :: proc(search_paths: []string, allocator: mem.Allocator) -> Resolver {
	return Resolver {
		allocator = allocator,
		search_paths = search_paths,
		repos = make(map[string]Gir_Repository, 32, allocator),
		type_table = make(map[string]Resolved_Type, 2048, allocator),
		c_type_table = make(map[string]Resolved_Type, 2048, allocator),
	}
}

resolver_load_file :: proc(r: ^Resolver, path: string) -> (ns_name: string, err: Gir_Error) {
	repo, perr := gir_parse_file(path, r.allocator)
	if perr != .None {
		return "", perr
	}
	return resolver_add_repo(r, repo), .None
}

resolver_add_repo :: proc(r: ^Resolver, repo: Gir_Repository) -> string {
	ns := repo.namespace
	if _, exists := r.repos[ns.name]; exists {
		return ns.name
	}
	r.repos[ns.name] = repo

	// Index all types in this namespace
	for a in ns.aliases {
		register_type(r, ns.name, a.name, a.c_type, .Alias)
	}
	for e in ns.enums {
		register_type(r, ns.name, e.name, e.c_type, .Enum)
	}
	for b in ns.bitfields {
		register_type(r, ns.name, b.name, b.c_type, .Bitfield)
	}
	for rec in ns.records {
		register_type(r, ns.name, rec.name, rec.c_type, .Record)
	}
	for u in ns.unions {
		register_type(r, ns.name, u.name, u.c_type, .Union)
	}
	for cl in ns.classes {
		register_type(r, ns.name, cl.name, cl.c_type, .Class)
	}
	for iface in ns.interfaces {
		register_type(r, ns.name, iface.name, iface.c_type, .Interface)
	}
	for cb in ns.callbacks {
		register_type(r, ns.name, cb.name, cb.c_identifier, .Callback)
	}

	return ns.name
}

@(private)
register_type :: proc(r: ^Resolver, ns_name, type_name, c_type: string, kind: Type_Kind) {
	rt := Resolved_Type {
		ns   = ns_name,
		name = type_name,
		kind = kind,
	}
	key := fmt.aprintf("%s.%s", ns_name, type_name, allocator = r.allocator)
	r.type_table[key] = rt
	if len(c_type) > 0 {
		r.c_type_table[c_type] = rt
	}
}

// Find a .gir file matching `<name>-<version>.gir` across search_paths.
resolver_find_gir :: proc(r: ^Resolver, name, version: string) -> (string, bool) {
	fname := fmt.aprintf("%s-%s.gir", name, version, allocator = r.allocator)
	for dir in r.search_paths {
		full := fmt.aprintf("%s/%s", dir, fname, allocator = r.allocator)
		if os.exists(full) {
			return full, true
		}
	}
	return "", false
}

// Recursively load target `<name>-<version>` entries and their `<include>` deps, then topo-sort.
resolver_load_targets :: proc(r: ^Resolver, targets: []Gir_Include) -> (ok: bool) {
	queue := make([dynamic]Gir_Include, 0, len(targets) * 2, r.allocator)
	for t in targets {
		append(&queue, t)
	}

	seen := make(map[string]bool, 32, r.allocator)
	for i := 0; i < len(queue); i += 1 {
		item := queue[i]
		if seen[item.name] {
			continue
		}
		seen[item.name] = true

		if _, loaded := r.repos[item.name]; loaded {
			continue
		}
		path, found := resolver_find_gir(r, item.name, item.version)
		if !found {
			// Skip optional/missing system stub includes silently only if not in targets
			continue
		}
		ns_name, err := resolver_load_file(r, path)
		if err != .None {
			return false
		}
		repo := r.repos[ns_name]
		for inc in repo.includes {
			if !seen[inc.name] {
				append(&queue, inc)
			}
		}
	}

	r.topo_order = resolver_topo_sort(r)
	return true
}

// Topological sort: dependencies strictly precede dependents.
resolver_topo_sort :: proc(r: ^Resolver) -> []string {
	state := make(map[string]u8, len(r.repos), r.allocator) // 0=unvisited, 1=visiting, 2=done
	order := make([dynamic]string, 0, len(r.repos), r.allocator)

	names := make([dynamic]string, 0, len(r.repos), r.allocator)
	for k in r.repos {
		append(&names, k)
	}
	slice.sort(names[:])

	visit :: proc(r: ^Resolver, name: string, state: ^map[string]u8, order: ^[dynamic]string) {
		if state[name] != 0 {
			return
		}
		state[name] = 1
		if repo, ok := r.repos[name]; ok {
			for inc in repo.includes {
				if _, exists := r.repos[inc.name]; exists {
					visit(r, inc.name, state, order)
				}
			}
		}
		state[name] = 2
		append(order, name)
	}

	for name in names {
		visit(r, name, &state, &order)
	}
	return order[:]
}

// Return sorted unique list of Odin package names imported by namespace `ns_name`.
resolver_imports_for_ns :: proc(r: ^Resolver, ns_name: string) -> []string {
	repo, ok := r.repos[ns_name]
	if !ok {
		return nil
	}
	seen := make(map[string]bool, 16, r.allocator)
	out := make([dynamic]string, 0, 16, r.allocator)
	for inc in repo.includes {
		if inc.name == ns_name {
			continue
		}
		if _, loaded := r.repos[inc.name]; !loaded {
			continue
		}
		if !seen[inc.name] {
			seen[inc.name] = true
			append(&out, inc.name)
		}
	}
	slice.sort(out[:])
	return out[:]
}

pkg_name_for_ns :: proc(ns_name: string, allocator: mem.Allocator) -> string {
	return strings.to_lower(ns_name, allocator)
}

// Strip `lib` prefix and platform shared-library suffix (`.so`, `.dylib`, `.dll`).
clean_shared_lib :: proc(raw: string, allocator: mem.Allocator) -> string {
	s := strings.trim_space(raw)
	if strings.has_prefix(s, "lib") {
		s = s[3:]
	}
	if idx := strings.index(s, ".so"); idx >= 0 {
		s = s[:idx]
	} else if idx := strings.index(s, ".dylib"); idx >= 0 {
		s = s[:idx]
	} else if idx := strings.index(s, ".dll"); idx >= 0 {
		s = s[:idx]
	}
	return strings.clone(s, allocator)
}

shared_lib_names :: proc(shared_library: string, allocator: mem.Allocator) -> []string {
	if len(strings.trim_space(shared_library)) == 0 {
		return nil
	}
	parts := strings.split(shared_library, ",", allocator)
	out := make([dynamic]string, 0, len(parts), allocator)
	for p in parts {
		c := clean_shared_lib(p, allocator)
		if len(c) > 0 {
			append(&out, c)
		}
	}
	return out[:]
}

// Map a GIR primitive type name to its Odin equivalent per ABI_CONTRACT.md.
map_primitive_type :: proc(name: string) -> (odin: string, ok: bool) {
	switch name {
	case "none", "void":
		return "", true
	case "gboolean":
		return "b32", true
	case "gint8", "int8":
		return "i8", true
	case "guint8", "uint8", "guchar":
		return "u8", true
	case "gint16", "int16":
		return "i16", true
	case "guint16", "uint16":
		return "u16", true
	case "gint32", "int32":
		return "i32", true
	case "guint32", "uint32":
		return "u32", true
	case "gint64", "int64":
		return "i64", true
	case "guint64", "uint64":
		return "u64", true
	case "gint", "int":
		return "c.int", true
	case "guint", "uint":
		return "c.uint", true
	case "gshort", "short":
		return "c.short", true
	case "gushort", "ushort":
		return "c.ushort", true
	case "glong", "long":
		return "c.long", true
	case "gulong", "ulong":
		return "c.ulong", true
	case "gsize", "size_t":
		return "c.size_t", true
	case "gssize", "ssize_t":
		return "c.ssize_t", true
	case "gfloat", "float":
		return "c.float", true
	case "gdouble", "double":
		return "c.double", true
	case "gchar", "char":
		return "c.char", true
	case "gunichar":
		return "rune", true
	case "gpointer", "gconstpointer":
		return "rawptr", true
	case "utf8", "filename":
		return "cstring", true
	case "GType":
		return "c.size_t", true
	case "va_list":
		return "rawptr", true
	case "uid_t", "pid_t":
		return "c.int", true
	case "time_t":
		return "c.int64_t", true
	case:
		return "", false
	}
}

// Count trailing pointer stars in a C type string (e.g. "const gchar**" -> 2).
count_c_ptr_depth :: proc(c_type: string) -> int {
	if len(c_type) == 0 {
		return 0
	}
	count := 0
	for i := len(c_type) - 1; i >= 0; i -= 1 {
		ch := c_type[i]
		if ch == '*' {
			count += 1
		} else if ch == ' ' || ch == '\t' {
			continue
		} else {
			break
		}
	}
	return count
}

// Resolve a Gir_Type_Ref inside `current_ns` into an Odin type string.
// Returns "" for void/none return values.
resolve_type_expr :: proc(
	r: ^Resolver,
	current_ns: string,
	tr: ^Gir_Type_Ref,
	is_out_param := false,
) -> string {
	if tr == nil {
		return "rawptr"
	}

	if tr.is_array {
		elem_str := "rawptr"
		elem_stars := 0
		if tr.elem_type != nil {
			if tr.elem_type.name == "utf8" || tr.elem_type.name == "filename" {
				elem_stars = 1
			} else {
				elem_stars = count_c_ptr_depth(tr.elem_type.c_type)
			}
			es := resolve_type_expr(r, current_ns, tr.elem_type, false)
			if len(es) > 0 {
				elem_str = es
			}
		}
		if tr.fixed_size > 0 {
			arr_str := fmt.aprintf("[%d]%s", tr.fixed_size, elem_str, allocator = r.allocator)
			total_stars := count_c_ptr_depth(tr.c_type)
			if total_stars > elem_stars {
				return strings.concatenate(
					{strings.repeat("^", total_stars - elem_stars, r.allocator), arr_str},
					r.allocator,
				)
			}
			if is_out_param {
				return strings.concatenate({"^", arr_str}, r.allocator)
			}
			return arr_str
		}
		// C pointer array: compute extra indirection beyond the single [^] level and element pointer depth.
		total_stars := count_c_ptr_depth(tr.c_type)
		extra_stars := 0
		if total_stars > elem_stars + 1 {
			// For non-out arrays (e.g. return values like PangoLanguage** where elem c:type is omitted),
			// double pointer to a struct/class/interface means [^]^T rather than ^[^]T.
			if !is_out_param &&
			   total_stars == elem_stars + 2 &&
			   tr.elem_type != nil &&
			   len(tr.elem_type.c_type) == 0 {
				et_ns := current_ns
				et_name := tr.elem_type.name
				if dot := strings.index_byte(et_name, '.'); dot >= 0 {
					et_ns = et_name[:dot]
					et_name = et_name[dot + 1:]
				}
				if rt, ok :=
					   r.type_table[fmt.aprintf("%s.%s", et_ns, et_name, allocator = r.allocator)];
				   ok {
					if rt.kind == .Record ||
					   rt.kind == .Class ||
					   rt.kind == .Interface ||
					   rt.kind == .Union {
						elem_str = strings.concatenate({"^", elem_str}, r.allocator)
						elem_stars += 1
					}
				}
			}
			extra_stars = total_stars - elem_stars - 1
		} else if is_out_param && total_stars == 0 {
			extra_stars = 1
		}
		base := fmt.aprintf("[^]%s", elem_str, allocator = r.allocator)
		if extra_stars > 0 {
			return strings.concatenate(
				{strings.repeat("^", extra_stars, r.allocator), base},
				r.allocator,
			)
		}
		return base
	}

	ptr_depth := count_c_ptr_depth(tr.c_type)
	name := tr.name

	// Handle void / none
	if name == "none" || name == "void" {
		if ptr_depth > 0 {
			if ptr_depth == 1 {
				return "rawptr"
			}
			return strings.concatenate(
				{strings.repeat("^", ptr_depth - 1, r.allocator), "rawptr"},
				r.allocator,
			)
		}
		return ""
	}

	// Special-case utf8 / filename (C type is gchar*/char*)
	if name == "utf8" || name == "filename" {
		if ptr_depth >= 2 {
			return strings.concatenate(
				{strings.repeat("^", ptr_depth - 1, r.allocator), "cstring"},
				r.allocator,
			)
		}
		if is_out_param && ptr_depth == 0 {
			return "^cstring"
		}
		return "cstring"
	}

	// Special-case gpointer / gconstpointer
	if name == "gpointer" || name == "gconstpointer" {
		if ptr_depth >= 1 {
			return strings.concatenate(
				{strings.repeat("^", ptr_depth, r.allocator), "rawptr"},
				r.allocator,
			)
		}
		if is_out_param {
			return "^rawptr"
		}
		return "rawptr"
	}

	// Primitives
	if prim, is_prim := map_primitive_type(name); is_prim {
		if ptr_depth > 0 {
			return strings.concatenate(
				{strings.repeat("^", ptr_depth, r.allocator), prim},
				r.allocator,
			)
		}
		if is_out_param {
			return strings.concatenate({"^", prim}, r.allocator)
		}
		return prim
	}

	// Named type lookup (qualified "Ns.Name" or local "Name")
	target_ns := current_ns
	short_name := name
	if dot := strings.index_byte(name, '.'); dot >= 0 {
		target_ns = name[:dot]
		short_name = name[dot + 1:]
	}

	if len(short_name) == 0 {
		return "rawptr"
	}

	// If target namespace isn't loaded, emit rawptr so odin check never breaks on ungenerated deps (e.g. xlib/freetype2).
	if _, loaded := r.repos[target_ns]; !loaded {
		return "rawptr"
	}

	full_key := fmt.aprintf("%s.%s", target_ns, short_name, allocator = r.allocator)
	rt, known := r.type_table[full_key]
	if !known {
		return "rawptr"
	}

	// Format Odin identifier (qualify if cross-namespace)
	base := escape_ident(short_name, r.allocator)
	if target_ns != current_ns {
		if r.active_deps != nil {
			r.active_deps[target_ns] = true
		}
		pkg := pkg_name_for_ns(target_ns, r.allocator)
		base = fmt.aprintf("%s.%s", pkg, base, allocator = r.allocator)
	}

	// Callbacks are already function pointer types (#type proc "c"); still respect pointer-to-callback (e.g. GSourceFunc*).
	if rt.kind == .Callback {
		if ptr_depth > 0 {
			return strings.concatenate(
				{strings.repeat("^", ptr_depth, r.allocator), base},
				r.allocator,
			)
		}
		if is_out_param {
			return strings.concatenate({"^", base}, r.allocator)
		}
		return base
	}

	// Some GIR entries (e.g. g_object_unref, gst_object_unref) annotate a Class/Record with c:type="gpointer".
	if ptr_depth == 0 && (tr.c_type == "gpointer" || tr.c_type == "gconstpointer") {
		ptr_depth = 1
	}

	// Ensure pointer depth for out params and C pointer types
	if ptr_depth > 0 {
		return strings.concatenate(
			{strings.repeat("^", ptr_depth, r.allocator), base},
			r.allocator,
		)
	}
	if is_out_param {
		return strings.concatenate({"^", base}, r.allocator)
	}
	return base
}

escape_ident :: proc(name: string, allocator: mem.Allocator) -> string {
	if len(name) == 0 {
		return "_"
	}
	// Replace hyphens with underscores (common in GIR signal/property/param names)
	s := name
	if strings.index_byte(name, '-') >= 0 {
		s, _ = strings.replace_all(name, "-", "_", allocator)
	}
	// Prefix leading digit
	if s[0] >= '0' && s[0] <= '9' {
		s = strings.concatenate({"_", s}, allocator)
	}
	if is_odin_keyword_or_builtin(s) {
		return strings.concatenate({s, "_"}, allocator)
	}
	return s
}

is_odin_keyword_or_builtin :: proc(s: string) -> bool {
	switch s {
	case "asm",
	     "auto_cast",
	     "bit_field",
	     "bit_set",
	     "break",
	     "case",
	     "cast",
	     "context",
	     "continue",
	     "defer",
	     "distinct",
	     "do",
	     "dynamic",
	     "else",
	     "enum",
	     "fallthrough",
	     "for",
	     "foreign",
	     "if",
	     "import",
	     "in",
	     "map",
	     "matrix",
	     "not_in",
	     "or_break",
	     "or_continue",
	     "or_else",
	     "or_return",
	     "package",
	     "proc",
	     "return",
	     "struct",
	     "switch",
	     "transmute",
	     "typeid",
	     "union",
	     "using",
	     "when",
	     "where",
	     // Colliding builtins/packages
	     "type",
	     "string",
	     "int",
	     "uint",
	     "len",
	     "cap",
	     "min",
	     "max",
	     "abs",
	     "copy",
	     "rawptr",
	     "cstring",
	     "rune",
	     "byte",
	     "bool",
	     "b8",
	     "b16",
	     "b32",
	     "b64",
	     "i8",
	     "i16",
	     "i32",
	     "i64",
	     "u8",
	     "u16",
	     "u32",
	     "u64",
	     "f16",
	     "f32",
	     "f64",
	     "any",
	     "nil",
	     "true",
	     "false",
	     "size_of",
	     "align_of",
	     "offset_of",
	     "type_of",
	     "error",
	     "c",
	     "lib":
		return true
	}
	return false
}
