package cairo

import "core:c"

Status :: enum c.int {
	SUCCESS                   = 0,
	NO_MEMORY                 = 1,
	INVALID_RESTORE           = 2,
	INVALID_POP_GROUP         = 3,
	NO_CURRENT_POINT          = 4,
	INVALID_MATRIX            = 5,
	INVALID_STATUS            = 6,
	NULL_POINTER              = 7,
	INVALID_STRING            = 8,
	INVALID_PATH_DATA         = 9,
	READ_ERROR                = 10,
	WRITE_ERROR               = 11,
	SURFACE_FINISHED          = 12,
	SURFACE_TYPE_MISMATCH     = 13,
	PATTERN_TYPE_MISMATCH     = 14,
	INVALID_CONTENT           = 15,
	INVALID_FORMAT            = 16,
	INVALID_VISUAL            = 17,
	FILE_NOT_FOUND            = 18,
	INVALID_DASH              = 19,
	INVALID_DSC_COMMENT       = 20,
	INVALID_INDEX             = 21,
	CLIP_NOT_REPRESENTABLE    = 22,
	TEMP_FILE_ERROR           = 23,
	INVALID_STRIDE            = 24,
	FONT_TYPE_MISMATCH        = 25,
	USER_FONT_IMMUTABLE       = 26,
	USER_FONT_ERROR           = 27,
	NEGATIVE_COUNT            = 28,
	INVALID_CLUSTERS          = 29,
	INVALID_SLANT             = 30,
	INVALID_WEIGHT            = 31,
	INVALID_SIZE              = 32,
	USER_FONT_NOT_IMPLEMENTED = 33,
	DEVICE_TYPE_MISMATCH      = 34,
	DEVICE_ERROR              = 35,
	INVALID_MESH_CONSTRUCTION = 36,
	DEVICE_FINISHED           = 37,
	JBIG2_GLOBAL_MISSING      = 38,
}

Content :: enum c.int {
	COLOR       = 4096,
	ALPHA       = 8192,
	COLOR_ALPHA = 12288,
}

Operator :: enum c.int {
	CLEAR          = 0,
	SOURCE         = 1,
	OVER           = 2,
	IN             = 3,
	OUT            = 4,
	ATOP           = 5,
	DEST           = 6,
	DEST_OVER      = 7,
	DEST_IN        = 8,
	DEST_OUT       = 9,
	DEST_ATOP      = 10,
	XOR            = 11,
	ADD            = 12,
	SATURATE       = 13,
	MULTIPLY       = 14,
	SCREEN         = 15,
	OVERLAY        = 16,
	DARKEN         = 17,
	LIGHTEN        = 18,
	COLOR_DODGE    = 19,
	COLOR_BURN     = 20,
	HARD_LIGHT     = 21,
	SOFT_LIGHT     = 22,
	DIFFERENCE     = 23,
	EXCLUSION      = 24,
	HSL_HUE        = 25,
	HSL_SATURATION = 26,
	HSL_COLOR      = 27,
	HSL_LUMINOSITY = 28,
}

Antialias :: enum c.int {
	DEFAULT  = 0,
	NONE     = 1,
	GRAY     = 2,
	SUBPIXEL = 3,
	FAST     = 4,
	GOOD     = 5,
	BEST     = 6,
}

FillRule :: enum c.int {
	WINDING  = 0,
	EVEN_ODD = 1,
}

LineCap :: enum c.int {
	BUTT   = 0,
	ROUND  = 1,
	SQUARE = 2,
}

LineJoin :: enum c.int {
	MITER = 0,
	ROUND = 1,
	BEVEL = 2,
}

TextClusterFlags :: enum c.int {
	BACKWARD = 1,
}

FontSlant :: enum c.int {
	NORMAL  = 0,
	ITALIC  = 1,
	OBLIQUE = 2,
}

FontWeight :: enum c.int {
	NORMAL = 0,
	BOLD   = 1,
}

SubpixelOrder :: enum c.int {
	DEFAULT = 0,
	RGB     = 1,
	BGR     = 2,
	VRGB    = 3,
	VBGR    = 4,
}

HintStyle :: enum c.int {
	DEFAULT = 0,
	NONE    = 1,
	SLIGHT  = 2,
	MEDIUM  = 3,
	FULL    = 4,
}

HintMetrics :: enum c.int {
	DEFAULT = 0,
	OFF     = 1,
	ON      = 2,
}

FontType :: enum c.int {
	TOY    = 0,
	FT     = 1,
	WIN32  = 2,
	QUARTZ = 3,
	USER   = 4,
}

PathDataType :: enum c.int {
	MOVE_TO    = 0,
	LINE_TO    = 1,
	CURVE_TO   = 2,
	CLOSE_PATH = 3,
}

DeviceType :: enum c.int {
	DRM     = 0,
	GL      = 1,
	SCRIPT  = 2,
	XCB     = 3,
	XLIB    = 4,
	XML     = 5,
	COGL    = 6,
	WIN32   = 7,
	INVALID = -1,
}

SurfaceType :: enum c.int {
	IMAGE          = 0,
	PDF            = 1,
	PS             = 2,
	XLIB           = 3,
	XCB            = 4,
	GLITZ          = 5,
	QUARTZ         = 6,
	WIN32          = 7,
	BEOS           = 8,
	DIRECTFB       = 9,
	SVG            = 10,
	OS2            = 11,
	WIN32_PRINTING = 12,
	QUARTZ_IMAGE   = 13,
	SCRIPT         = 14,
	QT             = 15,
	RECORDING      = 16,
	VG             = 17,
	GL             = 18,
	DRM            = 19,
	TEE            = 20,
	XML            = 21,
	SKIA           = 22,
	SUBSURFACE     = 23,
	COGL           = 24,
}

Format :: enum c.int {
	INVALID   = -1,
	ARGB32    = 0,
	RGB24     = 1,
	A8        = 2,
	A1        = 3,
	RGB16_565 = 4,
	RGB30     = 5,
}

PatternType :: enum c.int {
	SOLID         = 0,
	SURFACE       = 1,
	LINEAR        = 2,
	RADIAL        = 3,
	MESH          = 4,
	RASTER_SOURCE = 5,
}

Extend :: enum c.int {
	NONE    = 0,
	REPEAT  = 1,
	REFLECT = 2,
	PAD     = 3,
}

Filter :: enum c.int {
	FAST     = 0,
	GOOD     = 1,
	BEST     = 2,
	NEAREST  = 3,
	BILINEAR = 4,
	GAUSSIAN = 5,
}

RegionOverlap :: enum c.int {
	IN   = 0,
	OUT  = 1,
	PART = 2,
}

Context :: struct {}

Device :: struct {}

Surface :: struct {}

Pattern :: struct {}

Region :: struct {}

FontOptions :: struct {}

FontFace :: struct {}

ScaledFont :: struct {}

Rectangle :: struct {
	x:      c.double,
	y:      c.double,
	width:  c.double,
	height: c.double,
}

RectangleInt :: struct {
	x:      c.int,
	y:      c.int,
	width:  c.int,
	height: c.int,
}

Glyph :: struct {
	index: c.ulong,
	x:     c.double,
	y:     c.double,
}

TextCluster :: struct {
	num_bytes:  c.int,
	num_glyphs: c.int,
}

foreign import lib "system:cairo-gobject"

foreign lib {
	@(link_name = "cairo_gobject_status_get_type")
	gobject_status_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_content_get_type")
	gobject_content_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_operator_get_type")
	gobject_operator_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_antialias_get_type")
	gobject_antialias_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_fill_rule_get_type")
	gobject_fill_rule_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_line_cap_get_type")
	gobject_line_cap_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_line_join_get_type")
	gobject_line_join_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_text_cluster_flags_get_type")
	gobject_text_cluster_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_font_slant_get_type")
	gobject_font_slant_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_font_weight_get_type")
	gobject_font_weight_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_subpixel_order_get_type")
	gobject_subpixel_order_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_hint_style_get_type")
	gobject_hint_style_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_hint_metrics_get_type")
	gobject_hint_metrics_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_font_type_get_type")
	gobject_font_type_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_path_data_type_get_type")
	gobject_path_data_type_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_device_type_get_type")
	gobject_device_type_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_surface_type_get_type")
	gobject_surface_type_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_format_get_type")
	gobject_format_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_pattern_type_get_type")
	gobject_pattern_type_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_extend_get_type")
	gobject_extend_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_filter_get_type")
	gobject_filter_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_region_overlap_get_type")
	gobject_region_overlap_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_context_get_type")
	gobject_context_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_device_get_type")
	gobject_device_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_surface_get_type")
	gobject_surface_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_pattern_get_type")
	gobject_pattern_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_region_get_type")
	gobject_region_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_font_options_get_type")
	gobject_font_options_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_font_face_get_type")
	gobject_font_face_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_scaled_font_get_type")
	gobject_scaled_font_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_rectangle_get_type")
	gobject_rectangle_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_rectangle_int_get_type")
	gobject_rectangle_int_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_glyph_get_type")
	gobject_glyph_get_type :: proc() -> c.size_t ---
	@(link_name = "cairo_gobject_text_cluster_get_type")
	gobject_text_cluster_get_type :: proc() -> c.size_t ---
}
