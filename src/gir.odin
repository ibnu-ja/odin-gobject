package main

import "core:encoding/xml"
import "core:mem"
import "core:os"
import "core:strconv"
import "core:strings"

Gir_Error :: enum {
	None,
	File_Read_Failed,
	Xml_Parse_Failed,
	Missing_Repository,
	Missing_Namespace,
}

Gir_Include :: struct {
	name:    string,
	version: string,
}

Gir_Package :: struct {
	name: string,
}

Gir_Type_Ref :: struct {
	is_array:        bool,
	name:            string, // e.g. "utf8", "gint", "GLib.List", "Widget"
	c_type:          string, // e.g. "const gchar*", "GList*", "GtkWidget**"
	zero_terminated: bool,
	has_zero_term:   bool,
	fixed_size:      int, // -1 if not fixed-size
	length_index:    int, // -1 if not specified
	elem_type:       ^Gir_Type_Ref,
	type_params:     []^Gir_Type_Ref,
}

Gir_Member :: struct {
	name:         string,
	value:        string,
	c_identifier: string,
	nick:         string,
	doc:          string,
}

Gir_Enum :: struct {
	name:           string,
	c_type:         string,
	glib_type_name: string,
	glib_get_type:  string,
	is_bitfield:    bool,
	deprecated:     bool,
	members:        []Gir_Member,
	functions:      []Gir_Callable,
	doc:            string,
}

Gir_Constant :: struct {
	name:     string,
	value:    string,
	c_type:   string,
	type_ref: ^Gir_Type_Ref,
	doc:      string,
}

Gir_Alias :: struct {
	name:     string,
	c_type:   string,
	type_ref: ^Gir_Type_Ref,
	doc:      string,
}

Gir_Param_Direction :: enum {
	In,
	Out,
	Inout,
}

Gir_Transfer :: enum {
	None,
	Container,
	Full,
}

Gir_Param :: struct {
	name:             string,
	direction:        Gir_Param_Direction,
	nullable:         bool,
	optional:         bool,
	allow_none:       bool,
	caller_allocates: bool,
	transfer:         Gir_Transfer,
	is_varargs:       bool,
	scope:            string,
	closure:          int, // -1 if none
	destroy:          int, // -1 if none
	type_ref:         ^Gir_Type_Ref,
	doc:              string,
}

Gir_Return :: struct {
	transfer: Gir_Transfer,
	nullable: bool,
	skip:     bool,
	type_ref: ^Gir_Type_Ref,
	doc:      string,
}

Gir_Callable_Kind :: enum {
	Function,
	Method,
	Constructor,
	Virtual_Method,
	Callback,
	Signal,
}

Gir_Callable :: struct {
	kind:           Gir_Callable_Kind,
	name:           string,
	c_identifier:   string,
	shadows:        string,
	shadowed_by:    string,
	throws:         bool,
	introspectable: bool,
	deprecated:     bool,
	when_attr:      string, // signals: "first", "last", "cleanup"
	instance_param: ^Gir_Param,
	params:         []Gir_Param,
	return_value:   ^Gir_Return,
	doc:            string,
}

Gir_Field :: struct {
	name:          string,
	readable:      bool,
	writable:      bool,
	private:       bool,
	bits:          int, // 0 if not a bitfield member
	type_ref:      ^Gir_Type_Ref,
	callback:      ^Gir_Callable,
	nested_record: ^Gir_Record,
	nested_union:  ^Gir_Union,
	doc:           string,
}

Gir_Property :: struct {
	name:           string,
	readable:       bool,
	writable:       bool,
	construct:      bool,
	construct_only: bool,
	transfer:       Gir_Transfer,
	type_ref:       ^Gir_Type_Ref,
	doc:            string,
}

Gir_Record :: struct {
	name:                     string,
	c_type:                   string,
	glib_type_name:           string,
	glib_get_type:            string,
	glib_is_gtype_struct_for: string,
	disguised:                bool,
	opaque:                   bool,
	pointer:                  bool,
	foreign_:                 bool,
	deprecated:               bool,
	align:                    int,
	fields:                   []Gir_Field,
	methods:                  []Gir_Callable,
	constructors:             []Gir_Callable,
	functions:                []Gir_Callable,
	doc:                      string,
}

Gir_Union :: struct {
	name:           string,
	c_type:         string,
	glib_type_name: string,
	glib_get_type:  string,
	deprecated:     bool,
	fields:         []Gir_Field,
	methods:        []Gir_Callable,
	constructors:   []Gir_Callable,
	functions:      []Gir_Callable,
	doc:            string,
}

Gir_Class :: struct {
	name:             string,
	c_type:           string,
	parent:           string,
	abstract_:        bool,
	final_:           bool,
	deprecated:       bool,
	glib_type_name:   string,
	glib_get_type:    string,
	glib_type_struct: string,
	implements:       []string,
	fields:           []Gir_Field,
	methods:          []Gir_Callable,
	constructors:     []Gir_Callable,
	functions:        []Gir_Callable,
	signals:          []Gir_Callable,
	properties:       []Gir_Property,
	doc:              string,
}

Gir_Interface :: struct {
	name:             string,
	c_type:           string,
	deprecated:       bool,
	glib_type_name:   string,
	glib_get_type:    string,
	glib_type_struct: string,
	prerequisites:    []string,
	methods:          []Gir_Callable,
	functions:        []Gir_Callable,
	signals:          []Gir_Callable,
	properties:       []Gir_Property,
	doc:              string,
}

Gir_Namespace :: struct {
	name:                  string,
	version:               string,
	shared_library:        string,
	c_identifier_prefixes: string,
	c_symbol_prefixes:     string,
	aliases:               []Gir_Alias,
	enums:                 []Gir_Enum,
	bitfields:             []Gir_Enum,
	constants:             []Gir_Constant,
	records:               []Gir_Record,
	unions:                []Gir_Union,
	classes:               []Gir_Class,
	interfaces:            []Gir_Interface,
	callbacks:             []Gir_Callable,
	functions:             []Gir_Callable,
}

Gir_Repository :: struct {
	version:    string,
	includes:   []Gir_Include,
	c_includes: []string,
	packages:   []Gir_Package,
	namespace:  Gir_Namespace,
}

// Parse a .gir XML file from disk using the supplied allocator (expected: vmem.Arena).
gir_parse_file :: proc(
	path: string,
	allocator: mem.Allocator,
) -> (
	repo: Gir_Repository,
	err: Gir_Error,
) {
	data, ok := os.read_entire_file(path, allocator)
	if ok != nil {
		return {}, .File_Read_Failed
	}
	return gir_parse_bytes(data, path, allocator)
}

// Parse raw .gir XML bytes using the supplied allocator (expected: vmem.Arena).
gir_parse_bytes :: proc(
	data: []u8,
	path: string,
	allocator: mem.Allocator,
) -> (
	repo: Gir_Repository,
	err: Gir_Error,
) {
	opts := xml.Options {
		flags = {.Ignore_Unsupported, .Decode_SGML_Entities, .Unbox_CDATA, .Input_May_Be_Modified},
	}
	doc, xerr := xml.parse_bytes(data, opts, path, xml.default_error_handler, allocator)
	if xerr != .None || doc == nil || len(doc.elements) == 0 {
		return {}, .Xml_Parse_Failed
	}

	root_id := xml.Element_ID(0)
	if doc.elements[root_id].ident != "repository" {
		return {}, .Missing_Repository
	}
	root := &doc.elements[root_id]
	repo.version = xml_attr(root, "version")

	includes := make([dynamic]Gir_Include, 0, 8, allocator)
	c_includes := make([dynamic]string, 0, 4, allocator)
	packages := make([dynamic]Gir_Package, 0, 4, allocator)
	found_ns := false

	for val in root.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "include":
			append(
				&includes,
				Gir_Include{name = xml_attr(child, "name"), version = xml_attr(child, "version")},
			)
		case "c:include":
			if n := xml_attr(child, "name"); len(n) > 0 {
				append(&c_includes, n)
			}
		case "package":
			append(&packages, Gir_Package{name = xml_attr(child, "name")})
		case "namespace":
			repo.namespace = parse_namespace(doc, child, allocator)
			found_ns = true
		}
	}

	if !found_ns {
		return {}, .Missing_Namespace
	}

	repo.includes = includes[:]
	repo.c_includes = c_includes[:]
	repo.packages = packages[:]
	return repo, .None
}

@(private)
xml_attr :: proc(el: ^xml.Element, key: string) -> string {
	for a in el.attribs {
		if a.key == key {
			return a.val
		}
	}
	return ""
}

@(private)
xml_attr_bool :: proc(el: ^xml.Element, key: string, default_val := false) -> bool {
	v := xml_attr(el, key)
	if len(v) == 0 {
		return default_val
	}
	return v == "1" || v == "true"
}

@(private)
xml_attr_int :: proc(el: ^xml.Element, key: string, default_val := -1) -> int {
	v := xml_attr(el, key)
	if len(v) == 0 {
		return default_val
	}
	if n, ok := strconv.parse_int(v); ok {
		return n
	}
	return default_val
}

@(private)
xml_text :: proc(el: ^xml.Element, allocator: mem.Allocator) -> string {
	if len(el.value) == 0 {
		return ""
	}
	if len(el.value) == 1 {
		if s, ok := el.value[0].(string); ok {
			return strings.trim_space(s)
		}
		return ""
	}
	b := strings.builder_make(allocator)
	for v in el.value {
		if s, ok := v.(string); ok {
			strings.write_string(&b, s)
		}
	}
	return strings.trim_space(strings.to_string(b))
}

@(private)
parse_transfer :: proc(s: string) -> Gir_Transfer {
	switch s {
	case "container":
		return .Container
	case "full":
		return .Full
	case:
		return .None
	}
}

@(private)
parse_direction :: proc(s: string) -> Gir_Param_Direction {
	switch s {
	case "out":
		return .Out
	case "inout":
		return .Inout
	case:
		return .In
	}
}

@(private)
parse_namespace :: proc(
	doc: ^xml.Document,
	el: ^xml.Element,
	allocator: mem.Allocator,
) -> Gir_Namespace {
	ns: Gir_Namespace
	ns.name = xml_attr(el, "name")
	ns.version = xml_attr(el, "version")
	ns.shared_library = xml_attr(el, "shared-library")
	ns.c_identifier_prefixes = xml_attr(el, "c:identifier-prefixes")
	ns.c_symbol_prefixes = xml_attr(el, "c:symbol-prefixes")

	aliases := make([dynamic]Gir_Alias, 0, 16, allocator)
	enums := make([dynamic]Gir_Enum, 0, 32, allocator)
	bitfields := make([dynamic]Gir_Enum, 0, 16, allocator)
	constants := make([dynamic]Gir_Constant, 0, 32, allocator)
	records := make([dynamic]Gir_Record, 0, 64, allocator)
	unions := make([dynamic]Gir_Union, 0, 16, allocator)
	classes := make([dynamic]Gir_Class, 0, 64, allocator)
	interfaces := make([dynamic]Gir_Interface, 0, 16, allocator)
	callbacks := make([dynamic]Gir_Callable, 0, 32, allocator)
	functions := make([dynamic]Gir_Callable, 0, 64, allocator)

	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "alias":
			append(&aliases, parse_alias(doc, child, allocator))
		case "enumeration":
			append(&enums, parse_enum(doc, child, false, allocator))
		case "bitfield":
			append(&bitfields, parse_enum(doc, child, true, allocator))
		case "constant":
			append(&constants, parse_constant(doc, child, allocator))
		case "record":
			append(&records, parse_record(doc, child, allocator))
		case "union":
			append(&unions, parse_union(doc, child, allocator))
		case "class":
			append(&classes, parse_class(doc, child, allocator))
		case "interface":
			append(&interfaces, parse_interface(doc, child, allocator))
		case "callback":
			append(&callbacks, parse_callable(doc, child, .Callback, allocator))
		case "function":
			append(&functions, parse_callable(doc, child, .Function, allocator))
		}
	}

	ns.aliases = aliases[:]
	ns.enums = enums[:]
	ns.bitfields = bitfields[:]
	ns.constants = constants[:]
	ns.records = records[:]
	ns.unions = unions[:]
	ns.classes = classes[:]
	ns.interfaces = interfaces[:]
	ns.callbacks = callbacks[:]
	ns.functions = functions[:]
	return ns
}

@(private)
parse_type_ref :: proc(
	doc: ^xml.Document,
	el: ^xml.Element,
	allocator: mem.Allocator,
) -> ^Gir_Type_Ref {
	tr := new(Gir_Type_Ref, allocator)
	tr.fixed_size = -1
	tr.length_index = -1

	if el.ident == "array" {
		tr.is_array = true
		tr.name = xml_attr(el, "name")
		tr.c_type = xml_attr(el, "c:type")
		if zt := xml_attr(el, "zero-terminated"); len(zt) > 0 {
			tr.has_zero_term = true
			tr.zero_terminated = (zt == "1" || zt == "true")
		}
		tr.fixed_size = xml_attr_int(el, "fixed-size", -1)
		tr.length_index = xml_attr_int(el, "length", -1)
		for val in el.value {
			cid, is_elem := val.(xml.Element_ID)
			if !is_elem {
				continue
			}
			child := &doc.elements[cid]
			if child.ident == "type" || child.ident == "array" {
				tr.elem_type = parse_type_ref(doc, child, allocator)
				break
			}
		}
		return tr
	}

	// <type>
	tr.name = xml_attr(el, "name")
	tr.c_type = xml_attr(el, "c:type")
	params := make([dynamic]^Gir_Type_Ref, 0, 2, allocator)
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		if child.ident == "type" || child.ident == "array" {
			append(&params, parse_type_ref(doc, child, allocator))
		}
	}
	if len(params) > 0 {
		tr.type_params = params[:]
	}
	return tr
}

@(private)
parse_enum :: proc(
	doc: ^xml.Document,
	el: ^xml.Element,
	is_bitfield: bool,
	allocator: mem.Allocator,
) -> Gir_Enum {
	e: Gir_Enum
	e.name = xml_attr(el, "name")
	e.c_type = xml_attr(el, "c:type")
	e.glib_type_name = xml_attr(el, "glib:type-name")
	e.glib_get_type = xml_attr(el, "glib:get-type")
	e.is_bitfield = is_bitfield
	e.deprecated = xml_attr_bool(el, "deprecated")

	members := make([dynamic]Gir_Member, 0, 8, allocator)
	funcs := make([dynamic]Gir_Callable, 0, 4, allocator)
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "doc":
			e.doc = xml_text(child, allocator)
		case "member":
			m := Gir_Member {
				name         = xml_attr(child, "name"),
				value        = xml_attr(child, "value"),
				c_identifier = xml_attr(child, "c:identifier"),
				nick         = xml_attr(child, "glib:nick"),
			}
			for mval in child.value {
				if mcid, ok := mval.(xml.Element_ID); ok && doc.elements[mcid].ident == "doc" {
					m.doc = xml_text(&doc.elements[mcid], allocator)
				}
			}
			append(&members, m)
		case "function":
			append(&funcs, parse_callable(doc, child, .Function, allocator))
		}
	}
	e.members = members[:]
	e.functions = funcs[:]
	return e
}

@(private)
parse_constant :: proc(
	doc: ^xml.Document,
	el: ^xml.Element,
	allocator: mem.Allocator,
) -> Gir_Constant {
	c := Gir_Constant {
		name   = xml_attr(el, "name"),
		value  = xml_attr(el, "value"),
		c_type = xml_attr(el, "c:type"),
	}
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "doc":
			c.doc = xml_text(child, allocator)
		case "type", "array":
			c.type_ref = parse_type_ref(doc, child, allocator)
		}
	}
	return c
}

@(private)
parse_alias :: proc(doc: ^xml.Document, el: ^xml.Element, allocator: mem.Allocator) -> Gir_Alias {
	a := Gir_Alias {
		name   = xml_attr(el, "name"),
		c_type = xml_attr(el, "c:type"),
	}
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "doc":
			a.doc = xml_text(child, allocator)
		case "type", "array":
			a.type_ref = parse_type_ref(doc, child, allocator)
		}
	}
	return a
}

@(private)
parse_param :: proc(doc: ^xml.Document, el: ^xml.Element, allocator: mem.Allocator) -> Gir_Param {
	p := Gir_Param {
		name             = xml_attr(el, "name"),
		direction        = parse_direction(xml_attr(el, "direction")),
		nullable         = xml_attr_bool(el, "nullable"),
		optional         = xml_attr_bool(el, "optional"),
		allow_none       = xml_attr_bool(el, "allow-none"),
		caller_allocates = xml_attr_bool(el, "caller-allocates"),
		transfer         = parse_transfer(xml_attr(el, "transfer-ownership")),
		scope            = xml_attr(el, "scope"),
		closure          = xml_attr_int(el, "closure", -1),
		destroy          = xml_attr_int(el, "destroy", -1),
	}
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "doc":
			p.doc = xml_text(child, allocator)
		case "type", "array":
			p.type_ref = parse_type_ref(doc, child, allocator)
		case "varargs":
			p.is_varargs = true
		}
	}
	return p
}

@(private)
parse_return :: proc(
	doc: ^xml.Document,
	el: ^xml.Element,
	allocator: mem.Allocator,
) -> ^Gir_Return {
	r := new(Gir_Return, allocator)
	r.transfer = parse_transfer(xml_attr(el, "transfer-ownership"))
	r.nullable = xml_attr_bool(el, "nullable")
	r.skip = xml_attr_bool(el, "skip")
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "doc":
			r.doc = xml_text(child, allocator)
		case "type", "array":
			r.type_ref = parse_type_ref(doc, child, allocator)
		}
	}
	return r
}

@(private)
parse_callable :: proc(
	doc: ^xml.Document,
	el: ^xml.Element,
	kind: Gir_Callable_Kind,
	allocator: mem.Allocator,
) -> Gir_Callable {
	cb := Gir_Callable {
		kind           = kind,
		name           = xml_attr(el, "name"),
		c_identifier   = xml_attr(el, "c:identifier"),
		shadows        = xml_attr(el, "shadows"),
		shadowed_by    = xml_attr(el, "shadowed-by"),
		throws         = xml_attr_bool(el, "throws"),
		introspectable = xml_attr_bool(el, "introspectable", true),
		deprecated     = xml_attr_bool(el, "deprecated"),
		when_attr      = xml_attr(el, "when"),
	}
	params := make([dynamic]Gir_Param, 0, 4, allocator)
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "doc":
			cb.doc = xml_text(child, allocator)
		case "return-value":
			cb.return_value = parse_return(doc, child, allocator)
		case "parameters":
			for pval in child.value {
				pcid, ok := pval.(xml.Element_ID)
				if !ok {
					continue
				}
				pchild := &doc.elements[pcid]
				switch pchild.ident {
				case "instance-parameter":
					ip := new(Gir_Param, allocator)
					ip^ = parse_param(doc, pchild, allocator)
					cb.instance_param = ip
				case "parameter":
					append(&params, parse_param(doc, pchild, allocator))
				}
			}
		}
	}
	cb.params = params[:]
	return cb
}

@(private)
parse_field :: proc(doc: ^xml.Document, el: ^xml.Element, allocator: mem.Allocator) -> Gir_Field {
	f := Gir_Field {
		name     = xml_attr(el, "name"),
		readable = xml_attr_bool(el, "readable", true),
		writable = xml_attr_bool(el, "writable"),
		private  = xml_attr_bool(el, "private"),
		bits     = xml_attr_int(el, "bits", 0),
	}
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "doc":
			f.doc = xml_text(child, allocator)
		case "type", "array":
			f.type_ref = parse_type_ref(doc, child, allocator)
		case "callback":
			cb := new(Gir_Callable, allocator)
			cb^ = parse_callable(doc, child, .Callback, allocator)
			f.callback = cb
		}
	}
	return f
}

@(private)
parse_property :: proc(
	doc: ^xml.Document,
	el: ^xml.Element,
	allocator: mem.Allocator,
) -> Gir_Property {
	p := Gir_Property {
		name           = xml_attr(el, "name"),
		readable       = xml_attr_bool(el, "readable", true),
		writable       = xml_attr_bool(el, "writable"),
		construct      = xml_attr_bool(el, "construct"),
		construct_only = xml_attr_bool(el, "construct-only"),
		transfer       = parse_transfer(xml_attr(el, "transfer-ownership")),
	}
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "doc":
			p.doc = xml_text(child, allocator)
		case "type", "array":
			p.type_ref = parse_type_ref(doc, child, allocator)
		}
	}
	return p
}

@(private)
parse_record :: proc(
	doc: ^xml.Document,
	el: ^xml.Element,
	allocator: mem.Allocator,
) -> Gir_Record {
	r := Gir_Record {
		name                     = xml_attr(el, "name"),
		c_type                   = xml_attr(el, "c:type"),
		glib_type_name           = xml_attr(el, "glib:type-name"),
		glib_get_type            = xml_attr(el, "glib:get-type"),
		glib_is_gtype_struct_for = xml_attr(el, "glib:is-gtype-struct-for"),
		disguised                = xml_attr_bool(el, "disguised"),
		opaque                   = xml_attr_bool(el, "opaque"),
		foreign_                 = xml_attr_bool(el, "foreign"),
		deprecated               = xml_attr_bool(el, "deprecated"),
	}
	fields := make([dynamic]Gir_Field, 0, 8, allocator)
	methods := make([dynamic]Gir_Callable, 0, 8, allocator)
	ctors := make([dynamic]Gir_Callable, 0, 4, allocator)
	funcs := make([dynamic]Gir_Callable, 0, 4, allocator)
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "doc":
			r.doc = xml_text(child, allocator)
		case "field":
			append(&fields, parse_field(doc, child, allocator))
		case "record":
			nr := new(Gir_Record, allocator)
			nr^ = parse_record(doc, child, allocator)
			append(&fields, Gir_Field{name = nr.name, nested_record = nr})
		case "union":
			nu := new(Gir_Union, allocator)
			nu^ = parse_union(doc, child, allocator)
			append(&fields, Gir_Field{name = nu.name, nested_union = nu})
		case "method":
			append(&methods, parse_callable(doc, child, .Method, allocator))
		case "constructor":
			append(&ctors, parse_callable(doc, child, .Constructor, allocator))
		case "function":
			append(&funcs, parse_callable(doc, child, .Function, allocator))
		}
	}
	r.fields = fields[:]
	r.methods = methods[:]
	r.constructors = ctors[:]
	r.functions = funcs[:]
	return r
}

@(private)
parse_union :: proc(doc: ^xml.Document, el: ^xml.Element, allocator: mem.Allocator) -> Gir_Union {
	u := Gir_Union {
		name           = xml_attr(el, "name"),
		c_type         = xml_attr(el, "c:type"),
		glib_type_name = xml_attr(el, "glib:type-name"),
		glib_get_type  = xml_attr(el, "glib:get-type"),
		deprecated     = xml_attr_bool(el, "deprecated"),
	}
	fields := make([dynamic]Gir_Field, 0, 4, allocator)
	methods := make([dynamic]Gir_Callable, 0, 4, allocator)
	ctors := make([dynamic]Gir_Callable, 0, 2, allocator)
	funcs := make([dynamic]Gir_Callable, 0, 2, allocator)
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "doc":
			u.doc = xml_text(child, allocator)
		case "field":
			append(&fields, parse_field(doc, child, allocator))
		case "record":
			nr := new(Gir_Record, allocator)
			nr^ = parse_record(doc, child, allocator)
			append(&fields, Gir_Field{name = nr.name, nested_record = nr})
		case "union":
			nu := new(Gir_Union, allocator)
			nu^ = parse_union(doc, child, allocator)
			append(&fields, Gir_Field{name = nu.name, nested_union = nu})
		case "method":
			append(&methods, parse_callable(doc, child, .Method, allocator))
		case "constructor":
			append(&ctors, parse_callable(doc, child, .Constructor, allocator))
		case "function":
			append(&funcs, parse_callable(doc, child, .Function, allocator))
		}
	}
	u.fields = fields[:]
	u.methods = methods[:]
	u.constructors = ctors[:]
	u.functions = funcs[:]
	return u
}

@(private)
parse_class :: proc(doc: ^xml.Document, el: ^xml.Element, allocator: mem.Allocator) -> Gir_Class {
	cl := Gir_Class {
		name             = xml_attr(el, "name"),
		c_type           = xml_attr(el, "c:type"),
		parent           = xml_attr(el, "parent"),
		abstract_        = xml_attr_bool(el, "abstract"),
		final_           = xml_attr_bool(el, "final"),
		deprecated       = xml_attr_bool(el, "deprecated"),
		glib_type_name   = xml_attr(el, "glib:type-name"),
		glib_get_type    = xml_attr(el, "glib:get-type"),
		glib_type_struct = xml_attr(el, "glib:type-struct"),
	}
	impls := make([dynamic]string, 0, 4, allocator)
	fields := make([dynamic]Gir_Field, 0, 4, allocator)
	methods := make([dynamic]Gir_Callable, 0, 16, allocator)
	ctors := make([dynamic]Gir_Callable, 0, 4, allocator)
	funcs := make([dynamic]Gir_Callable, 0, 4, allocator)
	signals := make([dynamic]Gir_Callable, 0, 4, allocator)
	props := make([dynamic]Gir_Property, 0, 8, allocator)
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "doc":
			cl.doc = xml_text(child, allocator)
		case "implements":
			append(&impls, xml_attr(child, "name"))
		case "field":
			append(&fields, parse_field(doc, child, allocator))
		case "record":
			nr := new(Gir_Record, allocator)
			nr^ = parse_record(doc, child, allocator)
			append(&fields, Gir_Field{name = nr.name, nested_record = nr})
		case "union":
			nu := new(Gir_Union, allocator)
			nu^ = parse_union(doc, child, allocator)
			append(&fields, Gir_Field{name = nu.name, nested_union = nu})
		case "method":
			append(&methods, parse_callable(doc, child, .Method, allocator))
		case "constructor":
			append(&ctors, parse_callable(doc, child, .Constructor, allocator))
		case "function":
			append(&funcs, parse_callable(doc, child, .Function, allocator))
		case "glib:signal":
			append(&signals, parse_callable(doc, child, .Signal, allocator))
		case "property":
			append(&props, parse_property(doc, child, allocator))
		}
	}
	cl.implements = impls[:]
	cl.fields = fields[:]
	cl.methods = methods[:]
	cl.constructors = ctors[:]
	cl.functions = funcs[:]
	cl.signals = signals[:]
	cl.properties = props[:]
	return cl
}

@(private)
parse_interface :: proc(
	doc: ^xml.Document,
	el: ^xml.Element,
	allocator: mem.Allocator,
) -> Gir_Interface {
	iface := Gir_Interface {
		name             = xml_attr(el, "name"),
		c_type           = xml_attr(el, "c:type"),
		deprecated       = xml_attr_bool(el, "deprecated"),
		glib_type_name   = xml_attr(el, "glib:type-name"),
		glib_get_type    = xml_attr(el, "glib:get-type"),
		glib_type_struct = xml_attr(el, "glib:type-struct"),
	}
	prereqs := make([dynamic]string, 0, 2, allocator)
	methods := make([dynamic]Gir_Callable, 0, 8, allocator)
	funcs := make([dynamic]Gir_Callable, 0, 2, allocator)
	signals := make([dynamic]Gir_Callable, 0, 4, allocator)
	props := make([dynamic]Gir_Property, 0, 4, allocator)
	for val in el.value {
		cid, is_elem := val.(xml.Element_ID)
		if !is_elem {
			continue
		}
		child := &doc.elements[cid]
		switch child.ident {
		case "doc":
			iface.doc = xml_text(child, allocator)
		case "prerequisite":
			append(&prereqs, xml_attr(child, "name"))
		case "method":
			append(&methods, parse_callable(doc, child, .Method, allocator))
		case "function":
			append(&funcs, parse_callable(doc, child, .Function, allocator))
		case "glib:signal":
			append(&signals, parse_callable(doc, child, .Signal, allocator))
		case "property":
			append(&props, parse_property(doc, child, allocator))
		}
	}
	iface.prerequisites = prereqs[:]
	iface.methods = methods[:]
	iface.functions = funcs[:]
	iface.signals = signals[:]
	iface.properties = props[:]
	return iface
}
