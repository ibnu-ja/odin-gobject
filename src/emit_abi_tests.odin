package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

// Types that are not exposed as complete types in the library's umbrella C headers.
abi_skip_type :: proc(ns_name, c_type: string) -> bool {
	if len(c_type) == 0 {
		return true
	}
	// GObject/GIR internal or private-only structs not directly addressable in headers.
	if strings.has_prefix(c_type, "_") {
		return true
	}
	switch ns_name {
	case "GdkPixbuf":
		switch c_type {
		case "GdkPixbufAnimation",
		     "GdkPixbufAnimationClass",
		     "GdkPixbufAnimationIter",
		     "GdkPixbufAnimationIterClass",
		     "GdkPixbufFormat",
		     "GdkPixbufModule",
		     "GdkPixbufModulePattern":
			return true
		}
	case "Gio":
		switch c_type {
		case "GSettingsBackend", "GSettingsBackendClass", "GThreadedResolverClass":
			return true
		}
	case "GObject":
		if c_type == "GTypeCValue" {
			return true
		}
	case "HarfBuzz":
		if strings.has_prefix(c_type, "hb_aat_") || strings.has_prefix(c_type, "hb_ot_") {
			return true
		}
	}
	return false
}

// Constants/enum identifiers not exposed as integer expressions in the umbrella C headers.
abi_skip_const :: proc(ns_name, c_id: string) -> bool {
	if len(c_id) == 0 {
		return true
	}
	if strings.has_prefix(c_id, "_") {
		return true
	}
	switch ns_name {
	case "GLib":
		// Platform/compiler-dependent macro constants that vary by build flags/C standard.
		if c_id == "G_WIN32_MSG_HANDLE" ||
		   c_id == "G_ANALYZER_ANALYZING" ||
		   c_id == "G_C_STD_VERSION" ||
		   c_id == "GLIB_VERSION_MIN_REQUIRED" ||
		   strings.has_prefix(c_id, "g_macro__has_attribute") {
			return true
		}
	case "GModule":
		if strings.has_prefix(c_id, "G_MODULE_IMPL_") {
			return true
		}
	case "GObject":
		if c_id == "G_VALUE_COLLECT_FORMAT_MAX_LENGTH" {
			return true
		}
	case "Gst":
		// Patch version differs between distro libgstreamer and vendored gir-files.
		if c_id == "GST_VERSION_MICRO" {
			return true
		}
	case "HarfBuzz":
		// Version macros drift between distro libharfbuzz and vendored gir-files.
		if strings.has_prefix(c_id, "HB_AAT_") ||
		   strings.has_prefix(c_id, "HB_OT_") ||
		   strings.has_prefix(c_id, "HB_VERSION_") {
			return true
		}
	}
	return false
}

is_abi_int_const :: proc(k: Gir_Constant) -> bool {
	if k.type_ref == nil || len(k.c_type) == 0 {
		return false
	}
	if !is_numeric_literal(k.value) {
		return false
	}
	switch k.type_ref.name {
	case "gint",
	     "guint",
	     "gint8",
	     "guint8",
	     "gint16",
	     "guint16",
	     "gint32",
	     "guint32",
	     "gint64",
	     "guint64",
	     "gshort",
	     "gushort",
	     "glong",
	     "gulong",
	     "gsize",
	     "gssize":
		if _, ok := strconv.parse_i64(k.value); ok {
			return true
		}
		return false
	case:
		return false
	}
}

emit_abi_tests_for_ns :: proc(
	r: ^Resolver,
	ns_name: string,
	out_dir: string,
	bindings_dir: string,
) -> (
	layout_count: int,
	const_count: int,
	ok: bool,
) {
	repo, exists := r.repos[ns_name]
	if !exists || len(repo.c_includes) == 0 {
		return 0, 0, false
	}
	ns := repo.namespace
	pkg := pkg_name_for_ns(ns.name, r.allocator)
	pkg_dir := fmt.aprintf("%s/%s", out_dir, pkg, allocator = r.allocator)
	_ = os.make_directory(pkg_dir)

	used_types := make(map[string]bool, 256, r.allocator)
	used_consts := make(map[string]bool, 512, r.allocator)

	lc := writer_init(r.allocator)
	lo := writer_init(r.allocator)
	cc := writer_init(r.allocator)
	co := writer_init(r.allocator)

	writer_line(&lc, "#include <stdio.h>")
	writer_line(&lc, "#include <stdalign.h>")
	writer_line(&cc, "#include <stdio.h>")
	writer_line(&cc, "#include <stdint.h>")
	writer_line(&cc, "#include <inttypes.h>")
	for inc in repo.c_includes {
		writer_linef(&lc, "#include <%s>", inc)
		writer_linef(&cc, "#include <%s>", inc)
	}
	writer_blank(&lc)
	writer_line(&lc, "int main(void) {")
	writer_indent(&lc)

	writer_blank(&cc)
	writer_line(&cc, "int main(void) {")
	writer_indent(&cc)

	writer_line(&lo, "package abi_layout")
	writer_blank(&lo)
	writer_line(&lo, `import "core:fmt"`)
	writer_linef(&lo, `import pkg "%s/%s"`, bindings_dir, pkg)
	writer_blank(&lo)
	writer_line(&lo, "main :: proc() {")
	writer_indent(&lo)

	writer_line(&co, "package abi_constant")
	writer_blank(&co)
	writer_line(&co, `import "core:fmt"`)
	writer_linef(&co, `import pkg "%s/%s"`, bindings_dir, pkg)
	writer_blank(&co)
	writer_line(&co, "main :: proc() {")
	writer_indent(&co)

	emit_layout_pair :: proc(
		lc, lo: ^Writer,
		c_type, odin_name: string,
		used: ^map[string]bool,
		count: ^int,
		r: ^Resolver,
		ns_name: string,
	) {
		if abi_skip_type(ns_name, c_type) {
			return
		}
		if used[odin_name] {
			return
		}
		used[odin_name] = true
		writer_linef(
			lc,
			`printf("%s size=%%zu align=%%zu\n", sizeof(%s), _Alignof(%s));`,
			c_type,
			c_type,
			c_type,
		)
		writer_linef(
			lo,
			`fmt.printf("%s size=%%d align=%%d\n", size_of(pkg.%s), align_of(pkg.%s))`,
			c_type,
			odin_name,
			odin_name,
		)
		count^ += 1
	}

	// Track top-level names already claimed by aliases/enums/bitfields/constants so
	// we match emit_namespace's `used` set and never reference a skipped duplicate.
	for a in ns.aliases {
		used_types[escape_ident(a.name, r.allocator)] = true
	}
	for k in ns.constants {
		used_types[escape_ident(k.name, r.allocator)] = true
	}
	for e in ns.enums {
		used_types[escape_ident(e.name, r.allocator)] = true
	}
	for b in ns.bitfields {
		used_types[escape_ident(b.name, r.allocator)] = true
	}

	for rec in ns.records {
		name := escape_ident(rec.name, r.allocator)
		if rec.opaque || rec.disguised || rec.pointer || rec.foreign_ || len(rec.fields) == 0 {
			used_types[name] = true
			continue
		}
		emit_layout_pair(&lc, &lo, rec.c_type, name, &used_types, &layout_count, r, ns_name)
	}
	for u in ns.unions {
		name := escape_ident(u.name, r.allocator)
		if len(u.fields) == 0 {
			used_types[name] = true
			continue
		}
		emit_layout_pair(&lc, &lo, u.c_type, name, &used_types, &layout_count, r, ns_name)
	}
	for cl in ns.classes {
		name := escape_ident(cl.name, r.allocator)
		if len(cl.fields) == 0 {
			used_types[name] = true
			continue
		}
		emit_layout_pair(&lc, &lo, cl.c_type, name, &used_types, &layout_count, r, ns_name)
	}

	// Enum member value checks
	for e in ns.enums {
		if e.is_bitfield {
			continue
		}
		ename := escape_ident(e.name, r.allocator)
		seen_members := make(map[string]bool, len(e.members), r.allocator)
		for m in e.members {
			mn := member_ident(m.name, r.allocator)
			if seen_members[mn] {
				continue
			}
			seen_members[mn] = true
			if abi_skip_const(ns_name, m.c_identifier) || used_consts[m.c_identifier] {
				continue
			}
			if !is_numeric_literal(m.value) {
				continue
			}
			used_consts[m.c_identifier] = true
			writer_linef(
				&cc,
				`printf("%s = %%" PRId64 "\n", (int64_t)(%s));`,
				m.c_identifier,
				m.c_identifier,
			)
			writer_linef(
				&co,
				`fmt.printf("%s = %%d\n", i64(pkg.%s.%s))`,
				m.c_identifier,
				ename,
				mn,
			)
			const_count += 1
		}
	}

	// Integer constant checks
	for k in ns.constants {
		if !is_abi_int_const(k) {
			continue
		}
		cname := escape_ident(k.name, r.allocator)
		if abi_skip_const(ns_name, k.c_type) || used_consts[k.c_type] {
			continue
		}
		used_consts[k.c_type] = true
		writer_linef(&cc, `printf("%s = %%" PRId64 "\n", (int64_t)(%s));`, k.c_type, k.c_type)
		writer_linef(&co, `fmt.printf("%s = %%d\n", i64(pkg.%s))`, k.c_type, cname)
		const_count += 1
	}

	writer_line(&lc, "return 0;")
	writer_dedent(&lc)
	writer_line(&lc, "}")
	writer_dedent(&lo)
	writer_line(&lo, "}")

	writer_line(&cc, "return 0;")
	writer_dedent(&cc)
	writer_line(&cc, "}")
	writer_dedent(&co)
	writer_line(&co, "}")

	if layout_count > 0 {
		_ = os.write_entire_file(
			fmt.aprintf("%s/layout.c", pkg_dir, allocator = r.allocator),
			transmute([]u8)writer_to_string(&lc),
		)
		_ = os.write_entire_file(
			fmt.aprintf("%s/layout.odin", pkg_dir, allocator = r.allocator),
			transmute([]u8)writer_to_string(&lo),
		)
	}
	if const_count > 0 {
		_ = os.write_entire_file(
			fmt.aprintf("%s/constant.c", pkg_dir, allocator = r.allocator),
			transmute([]u8)writer_to_string(&cc),
		)
		_ = os.write_entire_file(
			fmt.aprintf("%s/constant.odin", pkg_dir, allocator = r.allocator),
			transmute([]u8)writer_to_string(&co),
		)
	}
	return layout_count, const_count, layout_count > 0 || const_count > 0
}
