package cairo

import "core:c"

Matrix :: struct {
	xx: c.double,
	yx: c.double,
	xy: c.double,
	yy: c.double,
	x0: c.double,
	y0: c.double,
}

TextExtents :: struct {
	x_bearing: c.double,
	y_bearing: c.double,
	width:     c.double,
	height:    c.double,
	x_advance: c.double,
	y_advance: c.double,
}

FontExtents :: struct {
	ascent:        c.double,
	descent:       c.double,
	height:        c.double,
	max_x_advance: c.double,
	max_y_advance: c.double,
}

PathData :: struct #raw_union {
	header: struct {
		type_:  PathDataType,
		length: c.int,
	},
	point:  struct {
		x: c.double,
		y: c.double,
	},
}

Path :: struct {
	status:   Status,
	data:     [^]PathData,
	num_data: c.int,
}

RectangleList :: struct {
	status:         Status,
	rectangles:     [^]Rectangle,
	num_rectangles: c.int,
}

UserDataKey :: struct {
	unused: c.int,
}

DestroyFunc :: #type proc "c" (data: rawptr)
WriteFunc :: #type proc "c" (closure: rawptr, data: [^]u8, length: c.uint) -> Status
ReadFunc :: #type proc "c" (closure: rawptr, data: [^]u8, length: c.uint) -> Status

foreign import cairo_lib "system:cairo"

foreign cairo_lib {
	// Context lifecycle & state
	@(link_name = "cairo_create")
	create :: proc(target: ^Surface) -> ^Context ---
	@(link_name = "cairo_reference")
	reference :: proc(cr: ^Context) -> ^Context ---
	@(link_name = "cairo_destroy")
	destroy :: proc(cr: ^Context) ---
	@(link_name = "cairo_get_reference_count")
	get_reference_count :: proc(cr: ^Context) -> c.uint ---
	@(link_name = "cairo_status")
	status :: proc(cr: ^Context) -> Status ---
	@(link_name = "cairo_save")
	save :: proc(cr: ^Context) ---
	@(link_name = "cairo_restore")
	restore :: proc(cr: ^Context) ---
	@(link_name = "cairo_push_group")
	push_group :: proc(cr: ^Context) ---
	@(link_name = "cairo_pop_group")
	pop_group :: proc(cr: ^Context) -> ^Pattern ---
	@(link_name = "cairo_pop_group_to_source")
	pop_group_to_source :: proc(cr: ^Context) ---
	@(link_name = "cairo_get_target")
	get_target :: proc(cr: ^Context) -> ^Surface ---

	// Source, operator, style
	@(link_name = "cairo_set_operator")
	set_operator :: proc(cr: ^Context, op: Operator) ---
	@(link_name = "cairo_set_source")
	set_source :: proc(cr: ^Context, source: ^Pattern) ---
	@(link_name = "cairo_set_source_rgb")
	set_source_rgb :: proc(cr: ^Context, red, green, blue: c.double) ---
	@(link_name = "cairo_set_source_rgba")
	set_source_rgba :: proc(cr: ^Context, red, green, blue, alpha: c.double) ---
	@(link_name = "cairo_set_source_surface")
	set_source_surface :: proc(cr: ^Context, surface: ^Surface, x, y: c.double) ---
	@(link_name = "cairo_set_tolerance")
	set_tolerance :: proc(cr: ^Context, tolerance: c.double) ---
	@(link_name = "cairo_set_antialias")
	set_antialias :: proc(cr: ^Context, antialias: Antialias) ---
	@(link_name = "cairo_set_fill_rule")
	set_fill_rule :: proc(cr: ^Context, fill_rule: FillRule) ---
	@(link_name = "cairo_set_line_width")
	set_line_width :: proc(cr: ^Context, width: c.double) ---
	@(link_name = "cairo_set_line_cap")
	set_line_cap :: proc(cr: ^Context, line_cap: LineCap) ---
	@(link_name = "cairo_set_line_join")
	set_line_join :: proc(cr: ^Context, line_join: LineJoin) ---
	@(link_name = "cairo_set_dash")
	set_dash :: proc(cr: ^Context, dashes: [^]c.double, num_dashes: c.int, offset: c.double) ---
	@(link_name = "cairo_set_miter_limit")
	set_miter_limit :: proc(cr: ^Context, limit: c.double) ---

	// Transforms
	@(link_name = "cairo_translate")
	translate :: proc(cr: ^Context, tx, ty: c.double) ---
	@(link_name = "cairo_scale")
	scale :: proc(cr: ^Context, sx, sy: c.double) ---
	@(link_name = "cairo_rotate")
	rotate :: proc(cr: ^Context, angle: c.double) ---
	@(link_name = "cairo_transform")
	transform :: proc(cr: ^Context, matrix_: ^Matrix) ---
	@(link_name = "cairo_set_matrix")
	set_matrix :: proc(cr: ^Context, matrix_: ^Matrix) ---
	@(link_name = "cairo_get_matrix")
	get_matrix :: proc(cr: ^Context, matrix_: ^Matrix) ---
	@(link_name = "cairo_identity_matrix")
	identity_matrix :: proc(cr: ^Context) ---

	// Paths & drawing
	@(link_name = "cairo_new_path")
	new_path :: proc(cr: ^Context) ---
	@(link_name = "cairo_new_sub_path")
	new_sub_path :: proc(cr: ^Context) ---
	@(link_name = "cairo_move_to")
	move_to :: proc(cr: ^Context, x, y: c.double) ---
	@(link_name = "cairo_line_to")
	line_to :: proc(cr: ^Context, x, y: c.double) ---
	@(link_name = "cairo_curve_to")
	curve_to :: proc(cr: ^Context, x1, y1, x2, y2, x3, y3: c.double) ---
	@(link_name = "cairo_arc")
	arc :: proc(cr: ^Context, xc, yc, radius, angle1, angle2: c.double) ---
	@(link_name = "cairo_arc_negative")
	arc_negative :: proc(cr: ^Context, xc, yc, radius, angle1, angle2: c.double) ---
	@(link_name = "cairo_rel_move_to")
	rel_move_to :: proc(cr: ^Context, dx, dy: c.double) ---
	@(link_name = "cairo_rel_line_to")
	rel_line_to :: proc(cr: ^Context, dx, dy: c.double) ---
	@(link_name = "cairo_rel_curve_to")
	rel_curve_to :: proc(cr: ^Context, dx1, dy1, dx2, dy2, dx3, dy3: c.double) ---
	@(link_name = "cairo_rectangle")
	rectangle :: proc(cr: ^Context, x, y, width, height: c.double) ---
	@(link_name = "cairo_close_path")
	close_path :: proc(cr: ^Context) ---
	@(link_name = "cairo_paint")
	paint :: proc(cr: ^Context) ---
	@(link_name = "cairo_paint_with_alpha")
	paint_with_alpha :: proc(cr: ^Context, alpha: c.double) ---
	@(link_name = "cairo_mask")
	mask :: proc(cr: ^Context, pattern: ^Pattern) ---
	@(link_name = "cairo_mask_surface")
	mask_surface :: proc(cr: ^Context, surface: ^Surface, surface_x, surface_y: c.double) ---
	@(link_name = "cairo_stroke")
	stroke :: proc(cr: ^Context) ---
	@(link_name = "cairo_stroke_preserve")
	stroke_preserve :: proc(cr: ^Context) ---
	@(link_name = "cairo_fill")
	fill :: proc(cr: ^Context) ---
	@(link_name = "cairo_fill_preserve")
	fill_preserve :: proc(cr: ^Context) ---
	@(link_name = "cairo_clip")
	clip :: proc(cr: ^Context) ---
	@(link_name = "cairo_clip_preserve")
	clip_preserve :: proc(cr: ^Context) ---
	@(link_name = "cairo_reset_clip")
	reset_clip :: proc(cr: ^Context) ---
	@(link_name = "cairo_copy_path")
	copy_path :: proc(cr: ^Context) -> ^Path ---
	@(link_name = "cairo_append_path")
	append_path :: proc(cr: ^Context, path: ^Path) ---
	@(link_name = "cairo_path_destroy")
	path_destroy :: proc(path: ^Path) ---

	// Text
	@(link_name = "cairo_select_font_face")
	select_font_face :: proc(cr: ^Context, family: cstring, slant: FontSlant, weight: FontWeight) ---
	@(link_name = "cairo_set_font_size")
	set_font_size :: proc(cr: ^Context, size: c.double) ---
	@(link_name = "cairo_show_text")
	show_text :: proc(cr: ^Context, utf8: cstring) ---
	@(link_name = "cairo_text_path")
	text_path :: proc(cr: ^Context, utf8: cstring) ---
	@(link_name = "cairo_text_extents")
	text_extents :: proc(cr: ^Context, utf8: cstring, extents: ^TextExtents) ---
	@(link_name = "cairo_font_extents")
	font_extents :: proc(cr: ^Context, extents: ^FontExtents) ---

	// Surfaces & images
	@(link_name = "cairo_surface_reference")
	surface_reference :: proc(surface: ^Surface) -> ^Surface ---
	@(link_name = "cairo_surface_destroy")
	surface_destroy :: proc(surface: ^Surface) ---
	@(link_name = "cairo_surface_finish")
	surface_finish :: proc(surface: ^Surface) ---
	@(link_name = "cairo_surface_flush")
	surface_flush :: proc(surface: ^Surface) ---
	@(link_name = "cairo_surface_mark_dirty")
	surface_mark_dirty :: proc(surface: ^Surface) ---
	@(link_name = "cairo_surface_status")
	surface_status :: proc(surface: ^Surface) -> Status ---
	@(link_name = "cairo_surface_write_to_png")
	surface_write_to_png :: proc(surface: ^Surface, filename: cstring) -> Status ---
	@(link_name = "cairo_image_surface_create")
	image_surface_create :: proc(format: Format, width, height: c.int) -> ^Surface ---
	@(link_name = "cairo_image_surface_create_for_data")
	image_surface_create_for_data :: proc(data: [^]u8, format: Format, width, height, stride: c.int) -> ^Surface ---
	@(link_name = "cairo_image_surface_create_from_png")
	image_surface_create_from_png :: proc(filename: cstring) -> ^Surface ---
	@(link_name = "cairo_image_surface_get_data")
	image_surface_get_data :: proc(surface: ^Surface) -> [^]u8 ---
	@(link_name = "cairo_image_surface_get_format")
	image_surface_get_format :: proc(surface: ^Surface) -> Format ---
	@(link_name = "cairo_image_surface_get_width")
	image_surface_get_width :: proc(surface: ^Surface) -> c.int ---
	@(link_name = "cairo_image_surface_get_height")
	image_surface_get_height :: proc(surface: ^Surface) -> c.int ---
	@(link_name = "cairo_image_surface_get_stride")
	image_surface_get_stride :: proc(surface: ^Surface) -> c.int ---
	@(link_name = "cairo_format_stride_for_width")
	format_stride_for_width :: proc(format: Format, width: c.int) -> c.int ---

	// Patterns
	@(link_name = "cairo_pattern_create_rgb")
	pattern_create_rgb :: proc(red, green, blue: c.double) -> ^Pattern ---
	@(link_name = "cairo_pattern_create_rgba")
	pattern_create_rgba :: proc(red, green, blue, alpha: c.double) -> ^Pattern ---
	@(link_name = "cairo_pattern_create_for_surface")
	pattern_create_for_surface :: proc(surface: ^Surface) -> ^Pattern ---
	@(link_name = "cairo_pattern_create_linear")
	pattern_create_linear :: proc(x0, y0, x1, y1: c.double) -> ^Pattern ---
	@(link_name = "cairo_pattern_create_radial")
	pattern_create_radial :: proc(cx0, cy0, radius0, cx1, cy1, radius1: c.double) -> ^Pattern ---
	@(link_name = "cairo_pattern_add_color_stop_rgb")
	pattern_add_color_stop_rgb :: proc(pattern: ^Pattern, offset, red, green, blue: c.double) ---
	@(link_name = "cairo_pattern_add_color_stop_rgba")
	pattern_add_color_stop_rgba :: proc(pattern: ^Pattern, offset, red, green, blue, alpha: c.double) ---
	@(link_name = "cairo_pattern_set_matrix")
	pattern_set_matrix :: proc(pattern: ^Pattern, matrix_: ^Matrix) ---
	@(link_name = "cairo_pattern_set_extend")
	pattern_set_extend :: proc(pattern: ^Pattern, extend: Extend) ---
	@(link_name = "cairo_pattern_set_filter")
	pattern_set_filter :: proc(pattern: ^Pattern, filter: Filter) ---
	@(link_name = "cairo_pattern_destroy")
	pattern_destroy :: proc(pattern: ^Pattern) ---

	// Matrix helpers
	@(link_name = "cairo_matrix_init")
	matrix_init :: proc(matrix_: ^Matrix, xx, yx, xy, yy, x0, y0: c.double) ---
	@(link_name = "cairo_matrix_init_identity")
	matrix_init_identity :: proc(matrix_: ^Matrix) ---
	@(link_name = "cairo_matrix_translate")
	matrix_translate :: proc(matrix_: ^Matrix, tx, ty: c.double) ---
	@(link_name = "cairo_matrix_scale")
	matrix_scale :: proc(matrix_: ^Matrix, sx, sy: c.double) ---
	@(link_name = "cairo_matrix_rotate")
	matrix_rotate :: proc(matrix_: ^Matrix, radians: c.double) ---
	@(link_name = "cairo_matrix_invert")
	matrix_invert :: proc(matrix_: ^Matrix) -> Status ---
	@(link_name = "cairo_matrix_multiply")
	matrix_multiply :: proc(result, a, b: ^Matrix) ---
}
