package gsk

import cairo "../cairo"
import gdk "../gdk"
import glib "../glib"
import gobject "../gobject"
import graphene "../graphene"
import pango "../pango"
import "core:c"

// The ways a rectangle can be snapped to a grid.
RectSnap :: c.uint

// The blend modes available for render nodes.
//
// The implementation of each blend mode is deferred to the
// rendering pipeline.
//
// See <https://www.w3.org/TR/compositing-1/#blending> for more information
// on blending and blend modes.
BlendMode :: enum c.int {
	// The default blend mode, which specifies no blending
	DEFAULT     = 0,
	// The source color is multiplied by the destination
	//   and replaces the destination
	MULTIPLY    = 1,
	// Multiplies the complements of the destination and source
	//   color values, then complements the result.
	SCREEN      = 2,
	// Multiplies or screens the colors, depending on the
	//   destination color value. This is the inverse of hard-list
	OVERLAY     = 3,
	// Selects the darker of the destination and source colors
	DARKEN      = 4,
	// Selects the lighter of the destination and source colors
	LIGHTEN     = 5,
	// Brightens the destination color to reflect the source color
	COLOR_DODGE = 6,
	// Darkens the destination color to reflect the source color
	COLOR_BURN  = 7,
	// Multiplies or screens the colors, depending on the source color value
	HARD_LIGHT  = 8,
	// Darkens or lightens the colors, depending on the source color value
	SOFT_LIGHT  = 9,
	// Subtracts the darker of the two constituent colors from the lighter color
	DIFFERENCE  = 10,
	// Produces an effect similar to that of the difference mode but lower in contrast
	EXCLUSION   = 11,
	// Creates a color with the hue and saturation of the source color and the luminosity of the destination color
	COLOR       = 12,
	// Creates a color with the hue of the source color and the saturation and luminosity of the destination color
	HUE         = 13,
	// Creates a color with the saturation of the source color and the hue and luminosity of the destination color
	SATURATION  = 14,
	// Creates a color with the luminosity of the source color and the hue and saturation of the destination color
	LUMINOSITY  = 15,
}

// The corner indices used by `GskRoundedRect`.
Corner :: enum c.int {
	// The top left corner
	TOP_LEFT     = 0,
	// The top right corner
	TOP_RIGHT    = 1,
	// The bottom right corner
	BOTTOM_RIGHT = 2,
	// The bottom left corner
	BOTTOM_LEFT  = 3,
}

// Specifies how paths are filled.
//
// Whether or not a point is included in the fill is determined by taking
// a ray from that point to infinity and looking at intersections with the
// path. The ray can be in any direction, as long as it doesn't pass through
// the end point of a segment or have a tricky intersection such as
// intersecting tangent to the path.
//
// (Note that filling is not actually implemented in this way. This
// is just a description of the rule that is applied.)
//
// New entries may be added in future versions.
FillRule :: enum c.int {
	// If the path crosses the ray from
	//   left-to-right, counts +1. If the path crosses the ray
	//   from right to left, counts -1. (Left and right are determined
	//   from the perspective of looking along the ray from the starting
	//   point.) If the total count is non-zero, the point will be filled.
	WINDING  = 0,
	// Counts the total number of
	//   intersections, without regard to the orientation of the contour. If
	//   the total number of intersections is odd, the point will be
	//   filled.
	EVEN_ODD = 1,
}

// Defines the types of the uniforms that `GskGLShaders` declare.
//
// It defines both what the type is called in the GLSL shader
// code, and what the corresponding C type is on the Gtk side.
GLUniformType :: enum c.int {
	// No type, used for uninitialized or unspecified values.
	NONE  = 0,
	// A float uniform
	FLOAT = 1,
	// A GLSL int / gint32 uniform
	INT   = 2,
	// A GLSL uint / guint32 uniform
	UINT  = 3,
	// A GLSL bool / gboolean uniform
	BOOL  = 4,
	// A GLSL vec2 / graphene_vec2_t uniform
	VEC2  = 5,
	// A GLSL vec3 / graphene_vec3_t uniform
	VEC3  = 6,
	// A GLSL vec4 / graphene_vec4_t uniform
	VEC4  = 7,
}

// Specifies how to render the start and end points of contours or
// dashes when stroking.
//
// The default line cap style is `GSK_LINE_CAP_BUTT`.
//
// New entries may be added in future versions.
//
// <figure>
//   <picture>
//     <source srcset="caps-dark.png" media="(prefers-color-scheme: dark)">
//     <img alt="Line Cap Styles" src="caps-light.png">
//   </picture>
//   <figcaption>GSK_LINE_CAP_BUTT, GSK_LINE_CAP_ROUND, GSK_LINE_CAP_SQUARE</figcaption>
// </figure>
LineCap :: enum c.int {
	// Start and stop the line exactly at the start
	//   and end point
	BUTT   = 0,
	// Use a round ending, the center of the circle
	//   is the start or end point
	ROUND  = 1,
	// use squared ending, the center of the square
	//   is the start or end point
	SQUARE = 2,
}

// Specifies how to render the junction of two lines when stroking.
//
// The default line join style is `GSK_LINE_JOIN_MITER`.
//
// New entries may be added in future versions.
//
// <figure>
//   <picture>
//     <source srcset="join-dark.png" media="(prefers-color-scheme: dark)">
//     <img alt="Line Join Styles" src="join-light.png">
//   </picture>
//   <figcaption>GSK_LINE_JOINT_MITER, GSK_LINE_JOINT_ROUND, GSK_LINE_JOIN_BEVEL</figcaption>
// </figure>
LineJoin :: enum c.int {
	// Use a sharp angled corner
	MITER = 0,
	// Use a round join, the center of the circle is
	//   the join point
	ROUND = 1,
	// use a cut-off join, the join is cut off at half
	//   the line width from the joint point
	BEVEL = 2,
}

// The mask modes available for mask nodes.
MaskMode :: enum c.int {
	// Use the alpha channel of the mask
	ALPHA              = 0,
	// Use the inverted alpha channel of the mask
	INVERTED_ALPHA     = 1,
	// Use the luminance of the mask,
	//     multiplied by mask alpha
	LUMINANCE          = 2,
	// Use the inverted luminance of the mask,
	//     multiplied by mask alpha
	INVERTED_LUMINANCE = 3,
}

// Used to pick one of the four tangents at a given point on the path.
//
// Note that the directions for @GSK_PATH_FROM_START/@GSK_PATH_TO_END and
// @GSK_PATH_TO_START/@GSK_PATH_FROM_END will coincide for smooth points.
// Only sharp turns will exhibit four different directions.
//
// <picture>
//   <source srcset="directions-dark.png" media="(prefers-color-scheme: dark)">
//   <img alt="Path Tangents" src="directions-light.png">
// </picture>
PathDirection :: enum c.int {
	// The tangent in path direction of the incoming side
	//   of the path
	FROM_START = 0,
	// The tangent against path direction of the incoming side
	//   of the path
	TO_START   = 1,
	// The tangent in path direction of the outgoing side
	//   of the path
	TO_END     = 2,
	// The tangent against path direction of the outgoing
	//   side of the path
	FROM_END   = 3,
}

// The values of this enumeration classify intersections
// between paths.
PathIntersection :: enum c.int {
	// No intersection
	NONE   = 0,
	// A normal intersection, where the two paths
	//   cross each other
	NORMAL = 1,
	// The start of a segment where the two paths coincide
	START  = 2,
	// The end of a segment where the two paths coincide
	END    = 3,
}

// Describes the segments of a `GskPath`.
//
// More values may be added in the future.
PathOperation :: enum c.int {
	// A move-to operation, with 1 point describing the target point.
	MOVE  = 0,
	// A close operation ending the current contour with a line back
	//   to the starting point. Two points describe the start and end of the line.
	CLOSE = 1,
	// A line-to operation, with 2 points describing the start and
	//   end point of a straight line.
	LINE  = 2,
	// A curve-to operation describing a quadratic Bézier curve
	//   with 3 points describing the start point, the control point and the end
	//   point of the curve.
	QUAD  = 3,
	// A curve-to operation describing a cubic Bézier curve with 4
	//   points describing the start point, the two control points and the end point
	//   of the curve.
	CUBIC = 4,
	// A rational quadratic Bézier curve with 3 points describing
	//   the start point, control point and end point of the curve. A weight for the
	//   curve will be passed, too.
	CONIC = 5,
}

// GSK_PORTER_DUFF_SOURCE:
// GSK_PORTER_DUFF_DEST:
// GSK_PORTER_DUFF_SOURCE_OVER_DEST:
// GSK_PORTER_DUFF_DEST_OVER_SOURCE:
// GSK_PORTER_DUFF_SOURCE_IN_DEST:
// GSK_PORTER_DUFF_DEST_IN_SOURCE:
// GSK_PORTER_DUFF_SOURCE_OUT_DEST:
// GSK_PORTER_DUFF_DEST_OUT_SOURCE:
// GSK_PORTER_DUFF_SOURCE_ATOP_DEST:
// GSK_PORTER_DUFF_DEST_ATOP_SOURCE:
// GSK_PORTER_DUFF_XOR:
// GSK_PORTER_DUFF_CLEAR:
// The 12 compositing modes defined by the seminal paper
// by Thomas Porter and Tom Duff.
//
// They are used in SVG, PDF and in Cairo with `cairo_operator_t`.
PorterDuff :: enum c.int {
	SOURCE           = 0,
	DEST             = 1,
	SOURCE_OVER_DEST = 2,
	DEST_OVER_SOURCE = 3,
	SOURCE_IN_DEST   = 4,
	DEST_IN_SOURCE   = 5,
	SOURCE_OUT_DEST  = 6,
	DEST_OUT_SOURCE  = 7,
	SOURCE_ATOP_DEST = 8,
	DEST_ATOP_SOURCE = 9,
	XOR              = 10,
	CLEAR            = 11,
}

// The type of a node determines what the node is rendering.
RenderNodeType :: enum c.int {
	// Error type. No node will ever have this type.
	NOT_A_RENDER_NODE              = 0,
	// A node containing a stack of children
	CONTAINER_NODE                 = 1,
	// A node drawing a `cairo_surface_t`
	CAIRO_NODE                     = 2,
	// A node drawing a single color rectangle
	COLOR_NODE                     = 3,
	// A node drawing a linear gradient
	LINEAR_GRADIENT_NODE           = 4,
	// A node drawing a repeating linear gradient
	REPEATING_LINEAR_GRADIENT_NODE = 5,
	// A node drawing a radial gradient
	RADIAL_GRADIENT_NODE           = 6,
	// A node drawing a repeating radial gradient
	REPEATING_RADIAL_GRADIENT_NODE = 7,
	// A node drawing a conic gradient
	CONIC_GRADIENT_NODE            = 8,
	// A node stroking a border around an area
	BORDER_NODE                    = 9,
	// A node drawing a `GdkTexture`
	TEXTURE_NODE                   = 10,
	// A node drawing an inset shadow
	INSET_SHADOW_NODE              = 11,
	// A node drawing an outset shadow
	OUTSET_SHADOW_NODE             = 12,
	// A node that renders its child after applying a matrix transform
	TRANSFORM_NODE                 = 13,
	// A node that changes the opacity of its child
	OPACITY_NODE                   = 14,
	// A node that applies a color matrix to every pixel
	COLOR_MATRIX_NODE              = 15,
	// A node that repeats the child's contents
	REPEAT_NODE                    = 16,
	// A node that clips its child to a rectangular area
	CLIP_NODE                      = 17,
	// A node that clips its child to a rounded rectangle
	ROUNDED_CLIP_NODE              = 18,
	// A node that draws a shadow below its child
	SHADOW_NODE                    = 19,
	// A node that blends two children together
	BLEND_NODE                     = 20,
	// A node that cross-fades between two children
	CROSS_FADE_NODE                = 21,
	// A node containing a glyph string
	TEXT_NODE                      = 22,
	// A node that applies a blur
	BLUR_NODE                      = 23,
	// Debug information that does not affect the rendering
	DEBUG_NODE                     = 24,
	// A node that uses OpenGL fragment shaders to render
	GL_SHADER_NODE                 = 25,
	// A node drawing a `GdkTexture` scaled and filtered.
	TEXTURE_SCALE_NODE             = 26,
	// A node that masks one child with another.
	MASK_NODE                      = 27,
	// A node that fills a path.
	FILL_NODE                      = 28,
	// A node that strokes a path.
	STROKE_NODE                    = 29,
	// A node that possibly redirects part of the scene graph to a subsurface.
	SUBSURFACE_NODE                = 30,
	// A node that applies some function to each color component.
	COMPONENT_TRANSFER_NODE        = 31,
	// A node that copies the rendering canvas to be pasted later.
	COPY_NODE                      = 32,
	// A node that pastes a previously copied canvas.
	PASTE_NODE                     = 33,
	// A node that combines a child with the background using Porter/Duff
	// operations.
	COMPOSITE_NODE                 = 34,
	// A node that isolated content of its child from previous content.
	ISOLATION_NODE                 = 35,
	// A node that displaces content according to some mask.
	DISPLACEMENT_NODE              = 36,
	// A node that combines two child nodes in an arithmetic way.
	ARITHMETIC_NODE                = 37,
	// A node that generates a Perlin noise or fractal Brownian motion pattern.
	TURBULENCE_NODE                = 38,
}

// The filters used when scaling texture data.
//
// The actual implementation of each filter is deferred to the
// rendering pipeline.
ScalingFilter :: enum c.int {
	// linear interpolation filter
	LINEAR    = 0,
	// nearest neighbor interpolation filter
	NEAREST   = 1,
	// linear interpolation along each axis,
	//   plus mipmap generation, with linear interpolation along the mipmap
	//   levels
	TRILINEAR = 2,
}

// Errors that can happen during (de)serialization.
SerializationError :: enum c.int {
	// The format can not be identified
	UNSUPPORTED_FORMAT  = 0,
	// The version of the data is not
	//   understood
	UNSUPPORTED_VERSION = 1,
	// The given data may not exist in
	//   a proper serialization
	INVALID_DATA        = 2,
}

// The sides of a rectangle as used by `GskRectSnap` or `GskBorderNode`.
//
// This is the order used by CSS shorthand arguments.
Side :: enum c.int {
	// The top side
	TOP    = 0,
	// The right side
	RIGHT  = 1,
	// The bottom side
	BOTTOM = 2,
	// The left side
	LEFT   = 3,
}

// Specifies how a coordinate should be snapped to the pixel grid.
//
// Note that the top and left sides of rectangles need to be snapped
// in the opposite direction from the bottom and right sides to make
// the rectangle grow or shrink.
SnapDirection :: enum c.int {
	// Don't snap the value
	NONE  = 0,
	// Use floor() to snap
	FLOOR = 1,
	// Use ceil() to snap
	CEIL  = 2,
	// Use round() to snap
	ROUND = 3,
}

// The categories of matrices relevant for GSK and GTK.
//
// Note that any category includes matrices of all later categories.
// So if you want to for example check if a matrix is a 2D matrix,
// `category >= GSK_TRANSFORM_CATEGORY_2D` is the way to do this.
//
// Also keep in mind that rounding errors may cause matrices to not
// conform to their categories. Otherwise, matrix operations done via
// multiplication will not worsen categories. So for the matrix
// multiplication `C = A * B`, `category(C) = MIN (category(A), category(B))`.
TransformCategory :: enum c.int {
	// The category of the matrix has not been
	//   determined.
	UNKNOWN       = 0,
	// Analyzing the matrix concluded that it does
	//   not fit in any other category.
	ANY           = 1,
	// The matrix is a 3D matrix. This means that
	//   the w column (the last column) has the values (0, 0, 0, 1).
	_3D           = 2,
	// The matrix is a 2D matrix. This is equivalent
	//   to graphene_matrix_is_2d() returning %TRUE. In particular, this
	//   means that Cairo can deal with the matrix.
	_2D           = 3,
	// The matrix is a combination of 2D scale
	//   and 2D translation operations. In particular, this means that any
	//   rectangle can be transformed exactly using this matrix.
	_2D_AFFINE    = 4,
	// The matrix is a 2D translation.
	_2D_TRANSLATE = 5,
	// The matrix is the identity matrix.
	IDENTITY      = 6,
}

// These flags describe the types of isolations possible with a
// [class@Gsk.IsolationNode].
//
// More isolation options may be added in the future.
Isolation_Flag :: enum c.int {
	// If the background should be made available.
	//   If the background is not available, future operations will be rendered
	//   to a transparent background and added to the existing background later.
	BACKGROUND = 0,
	// If copies should be available to paste nodes.
	//   If copies are not available, paste nodes can only paste from copies that
	//   are made inside the isolated contents.
	COPY_PASTE = 1,
}
Isolation :: bit_set[Isolation_Flag;c.uint]
Isolation_NONE :: Isolation{}
Isolation_ALL :: c.uint(0xffffffff)

// Flags that can be passed to gsk_path_foreach() to influence what
// kinds of operations the path is decomposed into.
//
// By default, [method@Gsk.Path.foreach] will only emit a path with all
// operations flattened to straight lines to allow for maximum compatibility.
// The only operations emitted will be `GSK_PATH_MOVE`, `GSK_PATH_LINE` and
// `GSK_PATH_CLOSE`.
PathForeachFlags_Flag :: enum c.int {
	// Allow emission of `GSK_PATH_QUAD` operations
	QUAD  = 0,
	// Allow emission of `GSK_PATH_CUBIC` operations.
	CUBIC = 1,
	// Allow emission of `GSK_PATH_CONIC` operations.
	CONIC = 2,
}
PathForeachFlags :: bit_set[PathForeachFlags_Flag;c.uint]
PathForeachFlags_ONLY_LINES :: PathForeachFlags{}

// Type of callback that is called when an error occurs
// during node deserialization.
ParseErrorFunc :: #type proc "c" (
	start: ^ParseLocation,
	end: ^ParseLocation,
	error_: ^glib.Error,
	user_data: rawptr,
)

// Type of the callback to iterate through the operations of a path.
//
// For each operation, the callback is given the @op itself, the points
// that the operation is applied to in @pts, and a @weight for conic
// curves. The @n_pts argument is somewhat redundant, since the number
// of points can be inferred from the operation.
//
// Each contour of the path starts with a @GSK_PATH_MOVE operation.
// Closed contours end with a @GSK_PATH_CLOSE operation.
PathForeachFunc :: #type proc "c" (
	op: PathOperation,
	pts: [^]graphene.Point,
	n_pts: c.size_t,
	weight: c.float,
	user_data: rawptr,
) -> b32

// Prototype of the callback to iterate through the
// intersections of two paths.
PathIntersectionFunc :: #type proc "c" (
	path1: ^Path,
	point1: ^PathPoint,
	path2: ^Path,
	point2: ^PathPoint,
	kind: PathIntersection,
	user_data: rawptr,
) -> b32

// A function that filters fonts.
//
// The function will be called by the default replay function for
// all nodes with fonts. They will then generate a node using the
// returned font.
//
// It is valid for the function to return the passed in font if
// the font shuld not be modified.
RenderReplayFontFilter :: #type proc "c" (
	replay: ^RenderReplay,
	font: ^pango.Font,
	user_data: rawptr,
) -> ^pango.Font

// A function to replay a node.
//
// The node may be returned unmodified.
//
// The node may be discarded by returning %NULL.
//
// If you do not want to do any handling yourself, call
// [method@Gsk.RenderReplay.default] to use the default handler
// that calls your function on the children of the node.
RenderReplayNodeFilter :: #type proc "c" (
	replay: ^RenderReplay,
	node: ^RenderNode,
	user_data: rawptr,
) -> ^RenderNode

// A function that filters textures.
//
// The function will be called by the default replay function for
// all nodes with textures. They will then generate a node using the
// returned texture.
//
// It is valid for the function to return the passed in texture if
// the texture shuld not be modified.
RenderReplayTextureFilter :: #type proc "c" (
	replay: ^RenderReplay,
	texture: ^gdk.Texture,
	user_data: rawptr,
) -> ^gdk.Texture

BroadwayRendererClass :: struct {}

CairoRendererClass :: struct {}

// A color stop in a gradient node.
ColorStop :: struct {
	// the offset of the color stop
	offset: c.float,
	// the color at the given offset
	color:  gdk.RGBA,
}

// Specifies a transfer function for a color component to be applied
// while rendering.
//
// The available functions include linear, piecewise-linear,
// gamma and step functions.
//
// Note that the transfer function is applied to un-premultiplied
// values, and all results are clamped to the [0, 1] range.
ComponentTransfer :: struct {}

GLRendererClass :: struct {}

GLShaderClass :: struct {
	parent_class: gobject.ObjectClass,
}

// A location in a parse buffer.
ParseLocation :: struct {
	// the offset of the location in the parse buffer, as bytes
	bytes:      c.size_t,
	// the offset of the location in the parse buffer, as characters
	chars:      c.size_t,
	// the line of the location in the parse buffer
	lines:      c.size_t,
	// the position in the line, as bytes
	line_bytes: c.size_t,
	// the position in the line, as characters
	line_chars: c.size_t,
}

// Describes lines and curves that are more complex than simple rectangles.
//
// Paths can used for rendering (filling or stroking) and for animations
// (e.g. as trajectories).
//
// `GskPath` is an immutable, opaque, reference-counted struct.
// After creation, you cannot change the types it represents. Instead,
// new `GskPath` objects have to be created. The [struct@Gsk.PathBuilder]
// structure is meant to help in this endeavor.
//
// Conceptually, a path consists of zero or more contours (continuous, connected
// curves), each of which may or may not be closed. Contours are typically
// constructed from Bézier segments.
//
// <picture>
//   <source srcset="path-dark.png" media="(prefers-color-scheme: dark)">
//   <img alt="A Path" src="path-light.png">
// </picture>
Path :: struct {}

// Constructs `GskPath` objects.
//
// A path is constructed like this:
//
// ```c
// GskPath *
// construct_path (void)
// {
//   GskPathBuilder *builder;
//
//   builder = gsk_path_builder_new ();
//
//   // add contours to the path here
//
//   return gsk_path_builder_free_to_path (builder);
// ```
//
// Adding contours to the path can be done in two ways.
// The easiest option is to use the `gsk_path_builder_add_*` group
// of functions that add predefined contours to the current path,
// either common shapes like [method@Gsk.PathBuilder.add_circle]
// or by adding from other paths like [method@Gsk.PathBuilder.add_path].
//
// The `gsk_path_builder_add_*` methods always add complete contours,
// and do not use or modify the current point.
//
// The other option is to define each line and curve manually with
// the `gsk_path_builder_*_to` group of functions. You start with
// a call to [method@Gsk.PathBuilder.move_to] to set the starting point
// and then use multiple calls to any of the drawing functions to
// move the pen along the plane. Once you are done, you can call
// [method@Gsk.PathBuilder.close] to close the path by connecting it
// back with a line to the starting point.
//
// This is similar to how paths are drawn in Cairo.
//
// Note that `GskPathBuilder` will reduce the degree of added Bézier
// curves as much as possible, to simplify rendering.
PathBuilder :: struct {}

// Performs measurements on paths such as determining the length of the path.
//
// Many measuring operations require sampling the path length
// at intermediate points. Therefore, a `GskPathMeasure` has
// a tolerance that determines what precision is required
// for such approximations.
//
// A `GskPathMeasure` struct is a reference counted struct
// and should be treated as opaque.
PathMeasure :: struct {}

// Represents a point on a path.
//
// It can be queried for properties of the path at that point,
// such as its tangent or its curvature.
//
// To obtain a `GskPathPoint`, use [method@Gsk.Path.get_closest_point],
// [method@Gsk.Path.get_start_point], [method@Gsk.Path.get_end_point]
// or [method@Gsk.PathMeasure.get_point].
//
// Note that `GskPathPoint` structs are meant to be stack-allocated,
// and don't hold a reference to the path object they are obtained from.
// It is the callers responsibility to keep a reference to the path
// as long as the `GskPathPoint` is used.
PathPoint :: struct {
	_field_0: struct #raw_union {
		_field_0:  struct {
			contour: c.size_t,
			idx:     c.size_t,
			t:       c.float,
		},
		padding:   [8]rawptr,
		alignment: graphene.Vec4,
	},
}

// A facility to replay a [class@Gsk.RenderNode] and its children, potentially
// modifying them.
//
// This is a utility tool to walk a rendernode tree. The most powerful way
// is to provide a function via [method@Gsk.RenderReplay.set_node_filter]
// to filter each individual node and then run
// [method@Gsk.RenderReplay.filter_node] on the nodes you want to filter.
//
// If you want to just walk the node tree and extract information
// without any modifications, you can also use [method@Gsk.RenderNode.get_children].
//
// Here is a little example application that redacts text in a node file:
//
// ```
// #include <gtk/gtk.h>
//
// static GskRenderNode *
// redact_nodes (GskRenderReplay *replay,
//               GskRenderNode   *node,
//               gpointer         user_data)
// {
//   GskRenderNode *result;
//
//   if (gsk_render_node_get_node_type (node) == GSK_TEXT_NODE)
//     {
//       graphene_rect_t bounds;
//       const GdkRGBA *color;
//
//       gsk_render_node_get_bounds (node, &bounds);
//       color = gsk_text_node_get_color (node);
//
//       result = gsk_color_node_new (color, &bounds);
//     }
//   else
//     {
//       result = gsk_render_replay_default (replay, node);
//     }
//
//   return result;
// }
//
// int
// main (int argc, char *argv[])
// {
//   GFile *file;
//   GBytes *bytes;
//   GskRenderNode *result, *node;
//   GskRenderReplay *replay;
//
//   gtk_init ();
//
//   if (argc != 3)
//     {
//       g_print ("usage: %s INFILE OUTFILE\n", argv[0]);
//       return 0;
//     }
//
//   file = g_file_new_for_commandline_arg (argv[1]);
//   bytes = g_file_load_bytes (file, NULL, NULL, NULL);
//   g_object_unref (file);
//   if (bytes == NULL)
//     return 1;
//
//   node = gsk_render_node_deserialize (bytes, NULL, NULL);
//   g_bytes_unref (bytes);
//   if (node == NULL)
//     return 1;
//
//   replay = gsk_render_replay_new ();
//   gsk_render_replay_set_node_filter (replay, redact_nodes, NULL, NULL);
//   result = gsk_render_replay_filter_node (replay, node);
//   gsk_render_replay_free (replay);
//
//   if (!gsk_render_node_write_to_file (result, argv[2], NULL))
//     return 1;
//
//   gsk_render_node_unref (result);
//   gsk_render_node_unref (node);
//
//   return 0;
// }
// ```
RenderReplay :: struct {}

RendererClass :: struct {}

// A rectangular region with rounded corners.
//
// Application code should normalize rectangles using
// [method@Gsk.RoundedRect.normalize]; this function will ensure that
// the bounds of the rectangle are normalized and ensure that the corner
// values are positive and the corners do not overlap.
//
// All functions taking a `GskRoundedRect` as an argument will internally
// operate on a normalized copy; all functions returning a `GskRoundedRect`
// will always return a normalized one.
//
// The algorithm used for normalizing corner sizes is described in
// [the CSS specification](https://drafts.csswg.org/css-backgrounds-3/#border-radius).
RoundedRect :: struct {
	// the bounds of the rectangle
	bounds: graphene.Rect,
	// the size of the 4 rounded corners
	corner: [4]graphene.Size,
}

// Builds the uniforms data for a `GskGLShader`.
ShaderArgsBuilder :: struct {}

// The shadow parameters in a shadow node.
Shadow :: struct {
	// the color of the shadow
	color:  gdk.RGBA,
	// the horizontal offset of the shadow
	dx:     c.float,
	// the vertical offset of the shadow
	dy:     c.float,
	// the radius of the shadow
	radius: c.float,
}

// Collects the parameters that are needed when stroking a path.
Stroke :: struct {}

// Describes a 3D transform.
//
// Unlike `graphene_matrix_t`, `GskTransform` retains the steps in how
// a transform was constructed, and allows inspecting them. It is modeled
// after the way CSS describes transforms.
//
// `GskTransform` objects are immutable and cannot be changed after creation.
// This means code can safely expose them as properties of objects without
// having to worry about others changing them.
Transform :: struct {}

VulkanRendererClass :: struct {}

// A render node applying a blending function between its two child nodes.
// parent: RenderNode
BlendNode :: struct {
	using _: RenderNode,
}

// A render node applying a blur effect to its single child.
// parent: RenderNode
BlurNode :: struct {
	using _: RenderNode,
}

// A render node for a border.
// parent: RenderNode
BorderNode :: struct {
	using _: RenderNode,
}

// A Broadway based renderer.
//
// See [class@Gsk.Renderer].
// parent: Renderer
BroadwayRenderer :: struct {
	using _: Renderer,
}

// A render node for a Cairo surface.
// parent: RenderNode
CairoNode :: struct {
	using _: RenderNode,
}

// Renders a GSK rendernode tree with cairo.
//
// Since it is using cairo, this renderer cannot support
// 3D transformations.
// parent: Renderer
CairoRenderer :: struct {
	using _: Renderer,
}

// A render node applying a rectangular clip to its single child node.
// parent: RenderNode
ClipNode :: struct {
	using _: RenderNode,
}

// A render node controlling the color matrix of its single child node.
// parent: RenderNode
ColorMatrixNode :: struct {
	using _: RenderNode,
}

// A render node for a solid color.
// parent: RenderNode
ColorNode :: struct {
	using _: RenderNode,
}

// A render node for applying a `GskComponentTransfer` for each color
// component of the child node.
// parent: RenderNode
ComponentTransferNode :: struct {
	using _: RenderNode,
}

// A render node that uses Porter/Duff compositing operators to combine
// its child with the background.
// parent: RenderNode
CompositeNode :: struct {
	using _: RenderNode,
}

// A render node for a conic gradient.
// parent: RenderNode
ConicGradientNode :: struct {
	using _: RenderNode,
}

// A render node that can contain other render nodes.
// parent: RenderNode
ContainerNode :: struct {
	using _: RenderNode,
}

// A render node that copies the current state of the rendering canvas
// so a [class@Gsk.PasteNode] can draw it.
// parent: RenderNode
CopyNode :: struct {
	using _: RenderNode,
}

// A render node cross fading between two child nodes.
// parent: RenderNode
CrossFadeNode :: struct {
	using _: RenderNode,
}

// A render node that emits a debugging message when drawing its
// child node.
// parent: RenderNode
DebugNode :: struct {
	using _: RenderNode,
}

// A render node filling the area given by [struct@Gsk.Path]
// and [enum@Gsk.FillRule] with the child node.
// parent: RenderNode
FillNode :: struct {
	using _: RenderNode,
}

// Renders a GSK rendernode tree with OpenGL.
//
// See [class@Gsk.Renderer].
// parent: Renderer
GLRenderer :: struct {
	using _: Renderer,
}

// Implements a fragment shader using GLSL.
//
// A fragment shader gets the coordinates being rendered as input and
// produces the pixel values for that particular pixel. Additionally,
// the shader can declare a set of other input arguments, called
// uniforms (as they are uniform over all the calls to your shader in
// each instance of use). A shader can also receive up to 4
// textures that it can use as input when producing the pixel data.
//
// `GskGLShader` is usually used with gtk_snapshot_push_gl_shader()
// to produce a [class@Gsk.GLShaderNode] in the rendering hierarchy,
// and then its input textures are constructed by rendering the child
// nodes to textures before rendering the shader node itself. (You can
// pass texture nodes as children if you want to directly use a texture
// as input).
//
// The actual shader code is GLSL code that gets combined with
// some other code into the fragment shader. Since the exact
// capabilities of the GPU driver differs between different OpenGL
// drivers and hardware, GTK adds some defines that you can use
// to ensure your GLSL code runs on as many drivers as it can.
//
// If the OpenGL driver is GLES, then the shader language version
// is set to 100, and GSK_GLES will be defined in the shader.
//
// Otherwise, if the OpenGL driver does not support the 3.2 core profile,
// then the shader will run with language version 110 for GL2 and 130 for GL3,
// and GSK_LEGACY will be defined in the shader.
//
// If the OpenGL driver supports the 3.2 code profile, it will be used,
// the shader language version is set to 150, and GSK_GL3 will be defined
// in the shader.
//
// The main function the shader must implement is:
//
// ```glsl
//  void mainImage(out vec4 fragColor,
//                 in vec2 fragCoord,
//                 in vec2 resolution,
//                 in vec2 uv)
// ```
//
// Where the input @fragCoord is the coordinate of the pixel we're
// currently rendering, relative to the boundary rectangle that was
// specified in the `GskGLShaderNode`, and @resolution is the width and
// height of that rectangle. This is in the typical GTK coordinate
// system with the origin in the top left. @uv contains the u and v
// coordinates that can be used to index a texture at the
// corresponding point. These coordinates are in the [0..1]x[0..1]
// region, with 0, 0 being in the lower left corder (which is typical
// for OpenGL).
//
// The output @fragColor should be a RGBA color (with
// premultiplied alpha) that will be used as the output for the
// specified pixel location. Note that this output will be
// automatically clipped to the clip region of the glshader node.
//
// In addition to the function arguments the shader can define
// up to 4 uniforms for textures which must be called u_textureN
// (i.e. u_texture1 to u_texture4) as well as any custom uniforms
// you want of types int, uint, bool, float, vec2, vec3 or vec4.
//
// All textures sources contain premultiplied alpha colors, but if some
// there are outer sources of colors there is a gsk_premultiply() helper
// to compute premultiplication when needed.
//
// Note that GTK parses the uniform declarations, so each uniform has to
// be on a line by itself with no other code, like so:
//
// ```glsl
// uniform float u_time;
// uniform vec3 u_color;
// uniform sampler2D u_texture1;
// uniform sampler2D u_texture2;
// ```
//
// GTK uses the "gsk" namespace in the symbols it uses in the
// shader, so your code should not use any symbols with the prefix gsk
// or GSK. There are some helper functions declared that you can use:
//
// ```glsl
// vec4 GskTexture(sampler2D sampler, vec2 texCoords);
// ```
//
// This samples a texture (e.g. u_texture1) at the specified
// coordinates, and contains some helper ifdefs to ensure that
// it works on all OpenGL versions.
//
// You can compile the shader yourself using [method@Gsk.GLShader.compile],
// otherwise the GSK renderer will do it when it handling the glshader
// node. If errors occurs, the returned @error will include the glsl
// sources, so you can see what GSK was passing to the compiler. You
// can also set GSK_DEBUG=shaders in the environment to see the sources
// and other relevant information about all shaders that GSK is handling.
//
// # An example shader
//
// ```glsl
// uniform float position;
// uniform sampler2D u_texture1;
// uniform sampler2D u_texture2;
//
// void mainImage(out vec4 fragColor,
//                in vec2 fragCoord,
//                in vec2 resolution,
//                in vec2 uv) {
//   vec4 source1 = GskTexture(u_texture1, uv);
//   vec4 source2 = GskTexture(u_texture2, uv);
//
//   fragColor = position * source1 + (1.0 - position) * source2;
// }
// ```
// parent: GObject.Object
GLShader :: struct {
	using _: gobject.Object,
}

// A render node using a GL shader when drawing its children nodes.
// parent: RenderNode
GLShaderNode :: struct {
	using _: RenderNode,
}

// A render node for an inset shadow.
// parent: RenderNode
InsetShadowNode :: struct {
	using _: RenderNode,
}

// A render node that isolates its child from surrounding rendernodes.
// parent: RenderNode
IsolationNode :: struct {
	using _: RenderNode,
}

// A render node for a linear gradient.
// parent: RenderNode
LinearGradientNode :: struct {
	using _: RenderNode,
}

// A render node masking one child node with another.
// parent: RenderNode
MaskNode :: struct {
	using _: RenderNode,
}

// A GL based renderer.
//
// See [class@Gsk.Renderer].
// parent: Renderer
NglRenderer :: struct {
	using _: Renderer,
}

// A render node controlling the opacity of its single child node.
// parent: RenderNode
OpacityNode :: struct {
	using _: RenderNode,
}

// A render node for an outset shadow.
// parent: RenderNode
OutsetShadowNode :: struct {
	using _: RenderNode,
}

// A render node for a paste.
// parent: RenderNode
PasteNode :: struct {
	using _: RenderNode,
}

// A render node for a radial gradient.
// parent: RenderNode
RadialGradientNode :: struct {
	using _: RenderNode,
}

// The basic block in a scene graph to be rendered using [class@Gsk.Renderer].
//
// Each node has a parent, except the top-level node; each node may have
// children nodes.
//
// Each node has an associated drawing surface, which has the size of
// the rectangle set when creating it.
//
// Render nodes are meant to be transient; once they have been associated
// to a [class@Gsk.Renderer] it's safe to release any reference you have on
// them. All [class@Gsk.RenderNode]s are immutable, you can only specify their
// properties during construction.
RenderNode :: struct {}

// Renders a scene graph defined via a tree of [class@Gsk.RenderNode] instances.
//
// Typically you will use a `GskRenderer` instance to repeatedly call
// [method@Gsk.Renderer.render] to update the contents of its associated
// [class@Gdk.Surface].
//
// It is necessary to realize a `GskRenderer` instance using
// [method@Gsk.Renderer.realize] before calling [method@Gsk.Renderer.render],
// in order to create the appropriate windowing system resources needed
// to render the scene.
// parent: GObject.Object
Renderer :: struct {
	using _: gobject.Object,
}

// A render node repeating its single child node.
// parent: RenderNode
RepeatNode :: struct {
	using _: RenderNode,
}

// A render node for a repeating linear gradient.
// parent: RenderNode
RepeatingLinearGradientNode :: struct {
	using _: RenderNode,
}

// A render node for a repeating radial gradient.
// parent: RenderNode
RepeatingRadialGradientNode :: struct {
	using _: RenderNode,
}

// A render node applying a rounded rectangle clip to its single child.
// parent: RenderNode
RoundedClipNode :: struct {
	using _: RenderNode,
}

// A render node drawing one or more shadows behind its single child node.
// parent: RenderNode
ShadowNode :: struct {
	using _: RenderNode,
}

// A render node that will fill the area determined by stroking the the given
// [struct@Gsk.Path] using the [struct@Gsk.Stroke] attributes.
// parent: RenderNode
StrokeNode :: struct {
	using _: RenderNode,
}

// A render node that potentially diverts a part of the scene graph to a subsurface.
// parent: RenderNode
SubsurfaceNode :: struct {
	using _: RenderNode,
}

// A render node drawing a set of glyphs.
// parent: RenderNode
TextNode :: struct {
	using _: RenderNode,
}

// A render node for a `GdkTexture`.
// parent: RenderNode
TextureNode :: struct {
	using _: RenderNode,
}

// A render node for a `GdkTexture`, with control over scaling.
// parent: RenderNode
TextureScaleNode :: struct {
	using _: RenderNode,
}

// A render node applying a `GskTransform` to its single child node.
// parent: RenderNode
TransformNode :: struct {
	using _: RenderNode,
}

// Renders a GSK rendernode tree with Vulkan.
//
// This renderer will fail to realize if Vulkan is not supported.
// parent: Renderer
VulkanRenderer :: struct {
	using _: Renderer,
}

// Makes the rectangle grow in every direction.
//
// This is useful to avoid seams but can lead to overlap with adjacent content.
//
// ![Snap by growing](snap-grow.svg)
RECT_SNAP_GROW :: 16908801
// Makes the rectangle not snap at all.
//
// This is the default value for snapping.
RECT_SNAP_NONE :: 0
// Makes the rectangle round to the closest pixel edge on all sides.
//
// This is useful when multiple rectangles are placed next to each other at the same coordinate, and they should
// do so without any seams.
//
// ![Snap by rounding](snap-round.svg)
RECT_SNAP_ROUND :: 50529027
// Makes the rectangle shrink in every direction.
//
// This is useful to make sure the rectangle fits into the allocated area and does not overlap content
// that is not snapped.
//
// ![Snap by shrinking](snap-shrink.svg)
RECT_SNAP_SHRINK :: 33620226

foreign import lib "system:gtk-4"

foreign lib {
	// Compares two component transfers for equality.
	@(link_name = "gsk_component_transfer_equal")
	component_transfer_equal :: proc(self: rawptr, other: rawptr) -> b32 ---
	// Constructs a path from a serialized form.
	//
	// The string is expected to be in (a superset of)
	// [SVG path syntax](https://www.w3.org/TR/SVG11/paths.html#PathData),
	// as e.g. produced by [method@Gsk.Path.to_string].
	//
	// A high-level summary of the syntax:
	//
	// - `M x y` Move to `(x, y)`
	// - `L x y` Add a line from the current point to `(x, y)`
	// - `Q x1 y1 x2 y2` Add a quadratic Bézier from the current point to `(x2, y2)`, with control point `(x1, y1)`
	// - `C x1 y1 x2 y2 x3 y3` Add a cubic Bézier from the current point to `(x3, y3)`, with control points `(x1, y1)` and `(x2, y2)`
	// - `Z` Close the contour by drawing a line back to the start point
	// - `H x` Add a horizontal line from the current point to the given x value
	// - `V y` Add a vertical line from the current point to the given y value
	// - `T x2 y2` Add a quadratic Bézier, using the reflection of the previous segments' control point as control point
	// - `S x2 y2 x3 y3` Add a cubic Bézier, using the reflection of the previous segments' second control point as first control point
	// - `A rx ry r l s x y` Add an elliptical arc from the current point to `(x, y)` with radii rx and ry. See the SVG documentation for how the other parameters influence the arc.
	// - `O x1 y1 x2 y2 w` Add a rational quadratic Bézier from the current point to `(x2, y2)` with control point `(x1, y1)` and weight `w`.
	//
	// All the commands have lowercase variants that interpret coordinates
	// relative to the current point.
	//
	// The `O` command is an extension that is not supported in SVG.
	// return transfer: full, nullable: true
	@(link_name = "gsk_path_parse")
	path_parse :: proc(string_: cstring) -> ^Path ---
	// Queries the way a given border is snapped.
	@(link_name = "gsk_rect_snap_get_direction")
	rect_snap_get_direction :: proc(snap: RectSnap, side: Side) -> SnapDirection ---
	// Creates a new way to snap rectangles for the 4 given sides.
	@(link_name = "gsk_rect_snap_new")
	rect_snap_new :: proc(top: SnapDirection, right: SnapDirection, bottom: SnapDirection, left: SnapDirection) -> RectSnap ---
	// Registers an error quark for [class@Gsk.RenderNode] errors.
	@(link_name = "gsk_serialization_error_quark")
	serialization_error_quark :: proc() -> glib.Quark ---
	// Checks if two strokes are identical.
	@(link_name = "gsk_stroke_equal")
	stroke_equal :: proc(stroke1: rawptr, stroke2: rawptr) -> b32 ---
	// Parses a given into a transform.
	//
	// Strings printed via [method@Gsk.Transform.to_string]
	// can be read in again successfully using this function.
	//
	// If @string does not describe a valid transform, false
	// is returned and `NULL` is put in @out_transform.
	@(link_name = "gsk_transform_parse")
	transform_parse_c :: proc(string_: cstring, out_transform: ^^Transform) -> b32 ---
	// Retrieves the render node stored inside a `GValue`,
	// and acquires a reference to it.
	// return transfer: full, nullable: true
	@(link_name = "gsk_value_dup_render_node")
	value_dup_render_node :: proc(value: ^gobject.Value) -> ^RenderNode ---
	// Retrieves the render node stored inside a `GValue`.
	// return transfer: none, nullable: true
	@(link_name = "gsk_value_get_render_node")
	value_get_render_node :: proc(value: ^gobject.Value) -> ^RenderNode ---
	// Stores the given render node inside a `GValue`.
	//
	// The [struct@GObject.Value] will acquire a reference
	// to the render node.
	@(link_name = "gsk_value_set_render_node")
	value_set_render_node :: proc(value: ^gobject.Value, node: ^RenderNode) ---
	// Stores the given render node inside a `GValue`.
	//
	// This function transfers the ownership of the
	// render node to the `GValue`.
	@(link_name = "gsk_value_take_render_node")
	value_take_render_node :: proc(value: ^gobject.Value, node: ^RenderNode) ---
	@(link_name = "gsk_blend_mode_get_type")
	blend_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_corner_get_type")
	corner_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_fill_rule_get_type")
	fill_rule_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_gl_uniform_type_get_type")
	gl_uniform_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_line_cap_get_type")
	line_cap_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_line_join_get_type")
	line_join_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_mask_mode_get_type")
	mask_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_path_direction_get_type")
	path_direction_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_path_intersection_get_type")
	path_intersection_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_path_operation_get_type")
	path_operation_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_porter_duff_get_type")
	porter_duff_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_render_node_type_get_type")
	render_node_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_scaling_filter_get_type")
	scaling_filter_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_serialization_error_get_type")
	serialization_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_side_get_type")
	side_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_snap_direction_get_type")
	snap_direction_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_transform_category_get_type")
	transform_category_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_isolation_get_type")
	isolation_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_path_foreach_flags_get_type")
	path_foreach_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gsk_component_transfer_get_type")
	component_transfer_get_type :: proc() -> c.size_t ---
	// Creates a new component transfer that applies
	// a step function.
	//
	// The new value is computed as
	//
	//     C' = values[k]
	//
	// where k is the smallest value such that
	//
	//     k / n <= C < (k + 1) / n
	//
	// <figure>
	//   <picture>
	//     <source srcset="discrete-dark.png" media="(prefers-color-scheme: dark)">
	//       <img alt="Component transfer: discrete" src="discrete-light.png">
	//   </picture>
	// </figure>
	// return transfer: full, nullable: false
	@(link_name = "gsk_component_transfer_new_discrete")
	component_transfer_new_discrete_c :: proc(n: c.uint, values: [^]c.float) -> ^ComponentTransfer ---
	// Creates a new component transfer that applies
	// a gamma transform.
	//
	// The new value is computed as
	//
	//     C' = amp * pow (C, exp) + ofs
	//
	// <figure>
	//   <picture>
	//     <source srcset="gamma-dark.png" media="(prefers-color-scheme: dark)">
	//       <img alt="Component transfer: gamma" src="gamma-light.png">
	//   </picture>
	// </figure>
	// return transfer: full, nullable: false
	@(link_name = "gsk_component_transfer_new_gamma")
	component_transfer_new_gamma :: proc(amp: c.float, exp: c.float, ofs: c.float) -> ^ComponentTransfer ---
	// Creates a new component transfer that doesn't
	// change the component value.
	//
	// <figure>
	//   <picture>
	//     <source srcset="identity-dark.png" media="(prefers-color-scheme: dark)">
	//       <img alt="Component transfer: identity" src="identity-light.png">
	//   </picture>
	// </figure>
	// return transfer: full, nullable: false
	@(link_name = "gsk_component_transfer_new_identity")
	component_transfer_new_identity :: proc() -> ^ComponentTransfer ---
	// Creates a new component transfer that limits
	// the values of the component to `n` levels.
	//
	// The new value is computed as
	//
	//     C' = (floor (C * n) + 0.5) / n
	//
	// <figure>
	//   <picture>
	//     <source srcset="levels-dark.png" media="(prefers-color-scheme: dark)">
	//       <img alt="Component transfer: levels" src="levels-light.png">
	//   </picture>
	// </figure>
	// return transfer: full, nullable: false
	@(link_name = "gsk_component_transfer_new_levels")
	component_transfer_new_levels :: proc(n: c.float) -> ^ComponentTransfer ---
	// Creates a new component transfer that applies
	// a linear transform.
	//
	// The new value is computed as
	//
	//     C' = C * m + b
	//
	// <figure>
	//   <picture>
	//     <source srcset="linear-dark.png" media="(prefers-color-scheme: dark)">
	//       <img alt="Component transfer: linear" src="linear-light.png">
	//   </picture>
	// </figure>
	// return transfer: full, nullable: false
	@(link_name = "gsk_component_transfer_new_linear")
	component_transfer_new_linear :: proc(m: c.float, b: c.float) -> ^ComponentTransfer ---
	// Creates a new component transfer that applies
	// a piecewise linear function.
	//
	// The new value is computed as
	//
	//     C' = values[k] + (C - k / (n - 1)) * n * (values[k + 1] - values[k])
	//
	// where k is the smallest value such that
	//
	//     k / (n - 1) <= C < (k + 1) / (n - 1)
	//
	// <figure>
	//   <picture>
	//     <source srcset="table-dark.png" media="(prefers-color-scheme: dark)">
	//       <img alt="Component transfer: table" src="table-light.png">
	//   </picture>
	// </figure>
	// return transfer: full, nullable: false
	@(link_name = "gsk_component_transfer_new_table")
	component_transfer_new_table_c :: proc(n: c.uint, values: [^]c.float) -> ^ComponentTransfer ---
	// Creates a copy of @other.
	// return transfer: full, nullable: false
	@(link_name = "gsk_component_transfer_copy")
	component_transfer_copy :: proc(other: ^ComponentTransfer) -> ^ComponentTransfer ---
	// Frees a component transfer.
	@(link_name = "gsk_component_transfer_free")
	component_transfer_free :: proc(self: ^ComponentTransfer) ---
	@(link_name = "gsk_path_get_type")
	path_get_type :: proc() -> c.size_t ---
	// Returns whether two paths have identical structure.
	//
	// Note that it is possible to construct paths that render
	// identical even though they don't have the same structure.
	@(link_name = "gsk_path_equal")
	path_equal :: proc(path1: ^Path, path2: ^Path) -> b32 ---
	// Calls @func for every operation of the path.
	//
	// Note that this may only approximate @self, because paths can contain
	// optimizations for various specialized contours, and depending on the
	// @flags, the path may be decomposed into simpler curves than the ones
	// that it contained originally.
	//
	// This function serves two purposes:
	//
	// - When the @flags allow everything, it provides access to the raw,
	//   unmodified data of the path.
	// - When the @flags disallow certain operations, it provides
	//   an approximation of the path using just the allowed operations.
	@(link_name = "gsk_path_foreach")
	path_foreach :: proc(self: ^Path, flags: PathForeachFlags, func: PathForeachFunc, user_data: rawptr) -> b32 ---
	// Finds intersections between two paths.
	//
	// This function finds intersections between @path1 and @path2,
	// and calls @func for each of them, in increasing order for @path1.
	//
	// If @path2 is not provided or equal to @path1, the function finds
	// non-trivial self-intersections of @path1.
	//
	// When segments of the paths coincide, the callback is called once
	// for the start of the segment, with @GSK_PATH_INTERSECTION_START, and
	// once for the end of the segment, with @GSK_PATH_INTERSECTION_END.
	// Note that other intersections may occur between the start and end
	// of such a segment.
	//
	// If @func returns `FALSE`, the iteration is stopped.
	@(link_name = "gsk_path_foreach_intersection")
	path_foreach_intersection :: proc(path1: ^Path, path2: ^Path, func: PathIntersectionFunc, user_data: rawptr) -> b32 ---
	// Computes the bounds of the given path.
	//
	// The returned bounds may be larger than necessary, because this
	// function aims to be fast, not accurate. The bounds are guaranteed
	// to contain the path. For accurate bounds, use
	// [method@Gsk.Path.get_tight_bounds].
	//
	// It is possible that the returned rectangle has 0 width and/or height.
	// This can happen when the path only describes a point or an
	// axis-aligned line.
	//
	// If the path is empty, false is returned and @bounds are set to
	// graphene_rect_zero(). This is different from the case where the path
	// is a single point at the origin, where the @bounds will also be set to
	// the zero rectangle but true will be returned.
	@(link_name = "gsk_path_get_bounds")
	path_get_bounds_c :: proc(self: ^Path, bounds: ^graphene.Rect) -> b32 ---
	// Computes the closest point on the path to the given point.
	//
	// If there is no point closer than the given threshold,
	// false is returned.
	@(link_name = "gsk_path_get_closest_point")
	path_get_closest_point_c :: proc(self: ^Path, point: ^graphene.Point, threshold: c.float, result: ^PathPoint, distance: ^c.float) -> b32 ---
	// Gets the end point of the path.
	//
	// An empty path has no points, so false
	// is returned in this case.
	@(link_name = "gsk_path_get_end_point")
	path_get_end_point_c :: proc(self: ^Path, result: ^PathPoint) -> b32 ---
	// Moves @point to the next vertex.
	//
	// An empty path has no points, so false
	// is returned in this case.
	@(link_name = "gsk_path_get_next")
	path_get_next :: proc(self: ^Path, point: ^PathPoint) -> b32 ---
	// Moves @point to the previous vertex.
	//
	// An empty path has no points, so false
	// is returned in this case.
	@(link_name = "gsk_path_get_previous")
	path_get_previous :: proc(self: ^Path, point: ^PathPoint) -> b32 ---
	// Gets the start point of the path.
	//
	// An empty path has no points, so false
	// is returned in this case.
	@(link_name = "gsk_path_get_start_point")
	path_get_start_point_c :: proc(self: ^Path, result: ^PathPoint) -> b32 ---
	// Computes the bounds for stroking the given path with the
	// given parameters.
	//
	// The returned bounds may be larger than necessary, because this
	// function aims to be fast, not accurate. The bounds are guaranteed
	// to contain the area affected by the stroke, including protrusions
	// like miters.
	@(link_name = "gsk_path_get_stroke_bounds")
	path_get_stroke_bounds_c :: proc(self: ^Path, stroke: ^Stroke, bounds: ^graphene.Rect) -> b32 ---
	// Computes the tight bounds of the given path.
	//
	// This function works harder than [method@Gsk.Path.get_bounds] to
	// produce the smallest possible bounds.
	@(link_name = "gsk_path_get_tight_bounds")
	path_get_tight_bounds_c :: proc(self: ^Path, bounds: ^graphene.Rect) -> b32 ---
	// Returns whether a point is inside the fill area of a path.
	//
	// Note that this function assumes that filling a contour
	// implicitly closes it.
	@(link_name = "gsk_path_in_fill")
	path_in_fill :: proc(self: ^Path, point: ^graphene.Point, fill_rule: FillRule) -> b32 ---
	// Returns if the path represents a single closed contour.
	@(link_name = "gsk_path_is_closed")
	path_is_closed :: proc(self: ^Path) -> b32 ---
	// Checks if the path is empty, i.e. contains no lines or curves.
	@(link_name = "gsk_path_is_empty")
	path_is_empty :: proc(self: ^Path) -> b32 ---
	// Converts the path into a human-readable representation.
	//
	// The string is compatible with (a superset of)
	// [SVG path syntax](https://www.w3.org/TR/SVG11/paths.html#PathData),
	// see [func@Gsk.Path.parse] for a summary of the syntax.
	@(link_name = "gsk_path_print")
	path_print :: proc(self: ^Path, string_: ^glib.String) ---
	// Increases the reference count of a path by one.
	// return transfer: full, nullable: false
	@(link_name = "gsk_path_ref")
	path_ref :: proc(self: ^Path) -> ^Path ---
	// Appends the path to a cairo context for drawing with Cairo.
	//
	// This may cause some suboptimal conversions to be performed as
	// Cairo does not support all features of `GskPath`.
	//
	// This function does not clear the existing Cairo path. Call
	// cairo_new_path() if you want this.
	@(link_name = "gsk_path_to_cairo")
	path_to_cairo :: proc(self: ^Path, cr: ^cairo.Context) ---
	// Converts the path into a human-readable string.
	//
	// You can use this function in a debugger to get a quick overview
	// of the path.
	//
	// This is a wrapper around [method@Gsk.Path.print], see that function
	// for details.
	// return transfer: full, nullable: false
	@(link_name = "gsk_path_to_string")
	path_to_string :: proc(self: ^Path) -> cstring ---
	// Decreases the reference count of a path by one.
	//
	// If the resulting reference count is zero, frees the path.
	@(link_name = "gsk_path_unref")
	path_unref :: proc(self: ^Path) ---
	@(link_name = "gsk_path_builder_get_type")
	path_builder_get_type :: proc() -> c.size_t ---
	// Create a new `GskPathBuilder` object.
	//
	// The resulting builder would create an empty `GskPath`.
	// Use addition functions to add types to it.
	// return transfer: full, nullable: false
	@(link_name = "gsk_path_builder_new")
	path_builder_new :: proc() -> ^PathBuilder ---
	// Adds a Cairo path to the builder.
	//
	// You can use cairo_copy_path() to access the path
	// from a Cairo context.
	@(link_name = "gsk_path_builder_add_cairo_path")
	path_builder_add_cairo_path :: proc(self: ^PathBuilder, path: ^cairo.Path) ---
	// Adds a circle as a new contour.
	//
	// The path is going around the circle in clockwise direction.
	//
	// If @radius is zero, the contour will be a closed point.
	@(link_name = "gsk_path_builder_add_circle")
	path_builder_add_circle :: proc(self: ^PathBuilder, center: ^graphene.Point, radius: c.float) ---
	// Adds the outlines for the glyphs in @layout to the builder.
	@(link_name = "gsk_path_builder_add_layout")
	path_builder_add_layout :: proc(self: ^PathBuilder, layout: ^pango.Layout) ---
	// Appends all of @path to the builder.
	@(link_name = "gsk_path_builder_add_path")
	path_builder_add_path :: proc(self: ^PathBuilder, path: ^Path) ---
	// Adds a rectangle as a new contour.
	//
	// The path is going around the rectangle in clockwise direction.
	//
	// If the the width or height are 0, the path will be a closed
	// horizontal or vertical line. If both are 0, it'll be a closed dot.
	@(link_name = "gsk_path_builder_add_rect")
	path_builder_add_rect :: proc(self: ^PathBuilder, rect: ^graphene.Rect) ---
	// Appends all of @path to the builder, in reverse order.
	@(link_name = "gsk_path_builder_add_reverse_path")
	path_builder_add_reverse_path :: proc(self: ^PathBuilder, path: ^Path) ---
	// Adds a rounded rectangle as a new contour.
	//
	// The path is going around the rectangle in clockwise direction.
	@(link_name = "gsk_path_builder_add_rounded_rect")
	path_builder_add_rounded_rect :: proc(self: ^PathBuilder, rect: ^RoundedRect) ---
	// Adds a segment of a path to the builder.
	//
	// If @start is equal to or after @end, the path will first add the
	// segment from @start to the end of the path, and then add the segment
	// from the beginning to @end. If the path is closed, these segments
	// will be connected.
	//
	// Note that this method always adds a path with the given start point
	// and end point. To add a closed path, use [method@Gsk.PathBuilder.add_path].
	@(link_name = "gsk_path_builder_add_segment")
	path_builder_add_segment :: proc(self: ^PathBuilder, path: ^Path, start: ^PathPoint, end: ^PathPoint) ---
	// Adds an elliptical arc from the current point to @x2, @y2
	// with @x1, @y1 determining the tangent directions.
	//
	// After this, @x2, @y2 will be the new current point.
	//
	// Note: Two points and their tangents do not determine
	// a unique ellipse, so GSK just picks one. If you need more
	// precise control, use [method@Gsk.PathBuilder.conic_to]
	// or [method@Gsk.PathBuilder.svg_arc_to].
	//
	// <picture>
	//   <source srcset="arc-dark.png" media="(prefers-color-scheme: dark)">
	//   <img alt="Arc To" src="arc-light.png">
	// </picture>
	@(link_name = "gsk_path_builder_arc_to")
	path_builder_arc_to :: proc(self: ^PathBuilder, x1: c.float, y1: c.float, x2: c.float, y2: c.float) ---
	// Ends the current contour with a line back to the start point.
	//
	// Note that this is different from calling [method@Gsk.PathBuilder.line_to]
	// with the start point in that the contour will be closed. A closed
	// contour behaves differently from an open one. When stroking, its
	// start and end point are considered connected, so they will be
	// joined via the line join, and not ended with line caps.
	@(link_name = "gsk_path_builder_close")
	path_builder_close :: proc(self: ^PathBuilder) ---
	// Adds a [conic curve](https://en.wikipedia.org/wiki/Non-uniform_rational_B-spline)
	// from the current point to @x2, @y2 with the given @weight and @x1, @y1 as the
	// control point.
	//
	// The weight determines how strongly the curve is pulled towards the control point.
	// A conic with weight 1 is identical to a quadratic Bézier curve with the same points,
	// a conic with weight 0 is identical to a straight line from the start point to
	// the end point.
	//
	// Conic curves can be used to draw ellipses and circles. They are also known as
	// rational quadratic Bézier curves.
	//
	// After this, @x2, @y2 will be the new current point.
	//
	// <picture>
	//   <source srcset="conic-dark.png" media="(prefers-color-scheme: dark)">
	//   <img alt="Conic To" src="conic-light.png">
	// </picture>
	@(link_name = "gsk_path_builder_conic_to")
	path_builder_conic_to :: proc(self: ^PathBuilder, x1: c.float, y1: c.float, x2: c.float, y2: c.float, weight: c.float) ---
	// Adds a [cubic Bézier curve](https://en.wikipedia.org/wiki/B%C3%A9zier_curve)
	// from the current point to @x3, @y3 with @x1, @y1 and @x2, @y2 as the control
	// points.
	//
	// After this, @x3, @y3 will be the new current point.
	//
	// <picture>
	//   <source srcset="cubic-dark.png" media="(prefers-color-scheme: dark)">
	//   <img alt="Cubic To" src="cubic-light.png">
	// </picture>
	@(link_name = "gsk_path_builder_cubic_to")
	path_builder_cubic_to :: proc(self: ^PathBuilder, x1: c.float, y1: c.float, x2: c.float, y2: c.float, x3: c.float, y3: c.float) ---
	// Gets the current point.
	//
	// The current point is used for relative drawing commands and
	// updated after every operation.
	//
	// When the builder is created, the default current point is set
	// to `0, 0`. Note that this is different from cairo, which starts
	// out without a current point.
	@(link_name = "gsk_path_builder_get_current_point")
	path_builder_get_current_point :: proc(self: ^PathBuilder) -> ^graphene.Point ---
	// Implements arc-to according to the HTML Canvas spec.
	//
	// A convenience function that implements the
	// [HTML arc_to](https://html.spec.whatwg.org/multipage/canvas.html#dom-context-2d-arcto-dev)
	// functionality.
	//
	// After this, the current point will be the point where
	// the circle with the given radius touches the line from
	// @x1, @y1 to @x2, @y2.
	@(link_name = "gsk_path_builder_html_arc_to")
	path_builder_html_arc_to :: proc(self: ^PathBuilder, x1: c.float, y1: c.float, x2: c.float, y2: c.float, radius: c.float) ---
	// Draws a line from the current point to @x, @y and makes it
	// the new current point.
	//
	// <picture>
	//   <source srcset="line-dark.png" media="(prefers-color-scheme: dark)">
	//   <img alt="Line To" src="line-light.png">
	// </picture>
	@(link_name = "gsk_path_builder_line_to")
	path_builder_line_to :: proc(self: ^PathBuilder, x: c.float, y: c.float) ---
	// Starts a new contour by placing the pen at @x, @y.
	//
	// If this function is called twice in succession, the first
	// call will result in a contour made up of a single point.
	// The second call will start a new contour.
	@(link_name = "gsk_path_builder_move_to")
	path_builder_move_to :: proc(self: ^PathBuilder, x: c.float, y: c.float) ---
	// Adds a [quadratic Bézier curve](https://en.wikipedia.org/wiki/B%C3%A9zier_curve)
	// from the current point to @x2, @y2 with @x1, @y1 as the control point.
	//
	// After this, @x2, @y2 will be the new current point.
	//
	// <picture>
	//   <source srcset="quad-dark.png" media="(prefers-color-scheme: dark)">
	//   <img alt="Quad To" src="quad-light.png">
	// </picture>
	@(link_name = "gsk_path_builder_quad_to")
	path_builder_quad_to :: proc(self: ^PathBuilder, x1: c.float, y1: c.float, x2: c.float, y2: c.float) ---
	// Acquires a reference on the given builder.
	//
	// This function is intended primarily for language bindings.
	// `GskPathBuilder` objects should not be kept around.
	@(link_name = "gsk_path_builder_ref")
	path_builder_ref :: proc(self: ^PathBuilder) -> ^PathBuilder ---
	// Adds an elliptical arc from the current point to @x2, @y2
	// with @x1, @y1 determining the tangent directions.
	//
	// All coordinates are given relative to the current point.
	//
	// This is the relative version of [method@Gsk.PathBuilder.arc_to].
	@(link_name = "gsk_path_builder_rel_arc_to")
	path_builder_rel_arc_to :: proc(self: ^PathBuilder, x1: c.float, y1: c.float, x2: c.float, y2: c.float) ---
	// Adds a [conic curve](https://en.wikipedia.org/wiki/Non-uniform_rational_B-spline)
	// from the current point to @x2, @y2 with the given @weight and @x1, @y1 as the
	// control point.
	//
	// All coordinates are given relative to the current point.
	//
	// This is the relative version of [method@Gsk.PathBuilder.conic_to].
	@(link_name = "gsk_path_builder_rel_conic_to")
	path_builder_rel_conic_to :: proc(self: ^PathBuilder, x1: c.float, y1: c.float, x2: c.float, y2: c.float, weight: c.float) ---
	// Adds a [cubic Bézier curve](https://en.wikipedia.org/wiki/B%C3%A9zier_curve)
	// from the current point to @x3, @y3 with @x1, @y1 and @x2, @y2 as the control
	// points.
	//
	// All coordinates are given relative to the current point.
	//
	// This is the relative version of [method@Gsk.PathBuilder.cubic_to].
	@(link_name = "gsk_path_builder_rel_cubic_to")
	path_builder_rel_cubic_to :: proc(self: ^PathBuilder, x1: c.float, y1: c.float, x2: c.float, y2: c.float, x3: c.float, y3: c.float) ---
	// Implements arc-to according to the HTML Canvas spec.
	//
	// All coordinates are given relative to the current point.
	//
	// This is the relative version of [method@Gsk.PathBuilder.html_arc_to].
	@(link_name = "gsk_path_builder_rel_html_arc_to")
	path_builder_rel_html_arc_to :: proc(self: ^PathBuilder, x1: c.float, y1: c.float, x2: c.float, y2: c.float, radius: c.float) ---
	// Draws a line from the current point to a point offset from it
	// by @x, @y and makes it the new current point.
	//
	// This is the relative version of [method@Gsk.PathBuilder.line_to].
	@(link_name = "gsk_path_builder_rel_line_to")
	path_builder_rel_line_to :: proc(self: ^PathBuilder, x: c.float, y: c.float) ---
	// Starts a new contour by placing the pen at @x, @y
	// relative to the current point.
	//
	// This is the relative version of [method@Gsk.PathBuilder.move_to].
	@(link_name = "gsk_path_builder_rel_move_to")
	path_builder_rel_move_to :: proc(self: ^PathBuilder, x: c.float, y: c.float) ---
	// Adds a [quadratic Bézier curve](https://en.wikipedia.org/wiki/B%C3%A9zier_curve)
	// from the current point to @x2, @y2 with @x1, @y1 the control point.
	//
	// All coordinates are given relative to the current point.
	//
	// This is the relative version of [method@Gsk.PathBuilder.quad_to].
	@(link_name = "gsk_path_builder_rel_quad_to")
	path_builder_rel_quad_to :: proc(self: ^PathBuilder, x1: c.float, y1: c.float, x2: c.float, y2: c.float) ---
	// Implements arc-to according to the SVG spec.
	//
	// All coordinates are given relative to the current point.
	//
	// This is the relative version of [method@Gsk.PathBuilder.svg_arc_to].
	@(link_name = "gsk_path_builder_rel_svg_arc_to")
	path_builder_rel_svg_arc_to :: proc(self: ^PathBuilder, rx: c.float, ry: c.float, x_axis_rotation: c.float, large_arc: b32, positive_sweep: b32, x: c.float, y: c.float) ---
	// Implements arc-to according to the SVG spec.
	//
	// A convenience function that implements the
	// [SVG arc_to](https://www.w3.org/TR/SVG11/paths.html#PathDataEllipticalArcCommands)
	// functionality.
	//
	// After this, @x, @y will be the new current point.
	@(link_name = "gsk_path_builder_svg_arc_to")
	path_builder_svg_arc_to :: proc(self: ^PathBuilder, rx: c.float, ry: c.float, x_axis_rotation: c.float, large_arc: b32, positive_sweep: b32, x: c.float, y: c.float) ---
	// Creates a new path from the given builder.
	//
	// The given `GskPathBuilder` is reset to the initial state once this
	// function returns. Calling this function again on the same builder
	// instance will therefore produce an empty path, not a copy of the same
	// path.
	//
	// This function is intended primarily for language bindings.
	// C code should use [method@Gsk.PathBuilder.free_to_path].
	// return transfer: full, nullable: false
	@(link_name = "gsk_path_builder_to_path")
	path_builder_to_path :: proc(self: ^PathBuilder) -> ^Path ---
	// Releases a reference on the given builder.
	@(link_name = "gsk_path_builder_unref")
	path_builder_unref :: proc(self: ^PathBuilder) ---
	@(link_name = "gsk_path_measure_get_type")
	path_measure_get_type :: proc() -> c.size_t ---
	// Creates a measure object for the given @path with the
	// default tolerance.
	// return transfer: full, nullable: false
	@(link_name = "gsk_path_measure_new")
	path_measure_new :: proc(path: ^Path) -> ^PathMeasure ---
	// Creates a measure object for the given @path and @tolerance.
	// return transfer: full, nullable: false
	@(link_name = "gsk_path_measure_new_with_tolerance")
	path_measure_new_with_tolerance :: proc(path: ^Path, tolerance: c.float) -> ^PathMeasure ---
	// Gets the length of the path being measured.
	//
	// The length is cached, so this function does not do any work.
	@(link_name = "gsk_path_measure_get_length")
	path_measure_get_length :: proc(self: ^PathMeasure) -> c.float ---
	// Returns the path that the measure was created for.
	@(link_name = "gsk_path_measure_get_path")
	path_measure_get_path :: proc(self: ^PathMeasure) -> ^Path ---
	// Gets the point at the given distance into the path.
	//
	// An empty path has no points, so false is returned in that case.
	@(link_name = "gsk_path_measure_get_point")
	path_measure_get_point_c :: proc(self: ^PathMeasure, distance: c.float, result: ^PathPoint) -> b32 ---
	// Returns the tolerance that the measure was created with.
	@(link_name = "gsk_path_measure_get_tolerance")
	path_measure_get_tolerance :: proc(self: ^PathMeasure) -> c.float ---
	// Increases the reference count of a `GskPathMeasure` by one.
	// return transfer: full, nullable: false
	@(link_name = "gsk_path_measure_ref")
	path_measure_ref :: proc(self: ^PathMeasure) -> ^PathMeasure ---
	// Decreases the reference count of a `GskPathMeasure` by one.
	//
	// If the resulting reference count is zero, frees the object.
	@(link_name = "gsk_path_measure_unref")
	path_measure_unref :: proc(self: ^PathMeasure) ---
	@(link_name = "gsk_path_point_get_type")
	path_point_get_type :: proc() -> c.size_t ---
	// Returns whether @point1 is before or after @point2.
	@(link_name = "gsk_path_point_compare")
	path_point_compare :: proc(point1: ^PathPoint, point2: ^PathPoint) -> c.int ---
	// Copies a path point.
	// return transfer: full, nullable: false
	@(link_name = "gsk_path_point_copy")
	path_point_copy :: proc(point: ^PathPoint) -> ^PathPoint ---
	// Returns whether the two path points refer to the same
	// location on all paths.
	//
	// Note that the start- and endpoint of a closed contour
	// will compare nonequal according to this definition.
	// Use [method@Gsk.Path.is_closed] to find out if the
	// start- and endpoint of a concrete path refer to the
	// same location.
	@(link_name = "gsk_path_point_equal")
	path_point_equal :: proc(point1: ^PathPoint, point2: ^PathPoint) -> b32 ---
	// Frees a path point copied by [method@Gsk.PathPoint.copy].
	@(link_name = "gsk_path_point_free")
	path_point_free :: proc(point: ^PathPoint) ---
	// Calculates the curvature of the path at the point.
	//
	// Optionally, returns the center of the osculating circle as well.
	// The curvature is the inverse of the radius of the osculating circle.
	//
	// Lines have a curvature of zero (indicating an osculating circle of
	// infinite radius). In this case, the @center is not modified.
	//
	// Circles with a radius of zero have `INFINITY` as curvature
	//
	// Note that certain points on a path may not have a single curvature,
	// such as sharp turns. At such points, there are two curvatures — the
	// (limit of) the curvature of the path going into the point, and the
	// (limit of) the curvature of the path coming out of it. The @direction
	// argument lets you choose which one to get.
	//
	// <picture>
	//   <source srcset="curvature-dark.png" media="(prefers-color-scheme: dark)">
	//   <img alt="Osculating circle" src="curvature-light.png">
	// </picture>
	@(link_name = "gsk_path_point_get_curvature")
	path_point_get_curvature_c :: proc(point: ^PathPoint, path: ^Path, direction: PathDirection, center: ^graphene.Point) -> c.float ---
	// Returns the distance from the beginning of the path
	// to the point.
	@(link_name = "gsk_path_point_get_distance")
	path_point_get_distance :: proc(point: ^PathPoint, measure: ^PathMeasure) -> c.float ---
	// Gets the position of the point.
	@(link_name = "gsk_path_point_get_position")
	path_point_get_position_c :: proc(point: ^PathPoint, path: ^Path, position: ^graphene.Point) ---
	// Gets the direction of the tangent at a given point.
	//
	// This is a convenience variant of [method@Gsk.PathPoint.get_tangent]
	// that returns the angle between the tangent and the X axis. The angle
	// can e.g. be used in
	// [gtk_snapshot_rotate()](../gtk4/method.Snapshot.rotate.html).
	@(link_name = "gsk_path_point_get_rotation")
	path_point_get_rotation :: proc(point: ^PathPoint, path: ^Path, direction: PathDirection) -> c.float ---
	// Gets the tangent of the path at the point.
	//
	// Note that certain points on a path may not have a single
	// tangent, such as sharp turns. At such points, there are
	// two tangents — the direction of the path going into the
	// point, and the direction coming out of it. The @direction
	// argument lets you choose which one to get.
	//
	// If the path is just a single point (e.g. a circle with
	// radius zero), then the tangent is set to `0, 0`.
	//
	// If you want to orient something in the direction of the
	// path, [method@Gsk.PathPoint.get_rotation] may be more
	// convenient to use.
	@(link_name = "gsk_path_point_get_tangent")
	path_point_get_tangent_c :: proc(point: ^PathPoint, path: ^Path, direction: PathDirection, tangent: ^graphene.Vec2) ---
	@(link_name = "gsk_render_replay_get_type")
	render_replay_get_type :: proc() -> c.size_t ---
	// Creates a new replay object to replay nodes.
	// return transfer: full, nullable: false
	@(link_name = "gsk_render_replay_new")
	render_replay_new :: proc() -> ^RenderReplay ---
	// Replays the node using the default method.
	//
	// The default method calls [method@Gsk.RenderReplay.filter_node]
	// on all its child nodes and the filter functions for all its
	// properties. If none of them are changed, it returns the passed
	// in node. Otherwise it constructs a new node with the changed
	// children and properties.
	//
	// It may not be possible to construct a new node when any of the
	// callbacks return NULL. In that case, this function will return
	// NULL, too.
	// return transfer: full, nullable: true
	@(link_name = "gsk_render_replay_default")
	render_replay_default :: proc(self: ^RenderReplay, node: ^RenderNode) -> ^RenderNode ---
	// Filters a font using the current filter function.
	// return transfer: full, nullable: false
	@(link_name = "gsk_render_replay_filter_font")
	render_replay_filter_font :: proc(self: ^RenderReplay, font: ^pango.Font) -> ^pango.Font ---
	// Replays a node using the replay's filter function.
	//
	// After the replay the node may be unchanged, or it may be
	// removed, which will result in %NULL being returned.
	//
	// If no filter node is set, [method@Gsk.RenderReplay.default] is
	// called instead.
	// return transfer: full, nullable: true
	@(link_name = "gsk_render_replay_filter_node")
	render_replay_filter_node :: proc(self: ^RenderReplay, node: ^RenderNode) -> ^RenderNode ---
	// Filters a texture using the current filter function.
	// return transfer: full, nullable: false
	@(link_name = "gsk_render_replay_filter_texture")
	render_replay_filter_texture :: proc(self: ^RenderReplay, texture: ^gdk.Texture) -> ^gdk.Texture ---
	// Frees a `GskRenderReplay`.
	@(link_name = "gsk_render_replay_free")
	render_replay_free :: proc(self: ^RenderReplay) ---
	// Sets a filter function to be called by [method@Gsk.RenderReplay.default]
	// for nodes that contain fonts.
	//
	// You can call [method@GskRenderReplay.filter_font] to filter
	// a font yourself.
	@(link_name = "gsk_render_replay_set_font_filter")
	render_replay_set_font_filter :: proc(self: ^RenderReplay, filter: RenderReplayFontFilter, user_data: rawptr, user_destroy: glib.DestroyNotify) ---
	// Sets the function to use as a node filter.
	//
	// This is the most complex function to use for replaying nodes.
	// It can either:
	//
	// * keep the node and just return it unchanged
	//
	// * create a replacement node and return that
	//
	// * discard the node by returning `NULL`
	//
	// * call [method@Gsk.RenderReplay.default] to have the default handler
	//   run for this node, which calls your function on its children
	@(link_name = "gsk_render_replay_set_node_filter")
	render_replay_set_node_filter :: proc(self: ^RenderReplay, filter: RenderReplayNodeFilter, user_data: rawptr, user_destroy: glib.DestroyNotify) ---
	// Sets a filter function to be called by [method@Gsk.RenderReplay.default]
	// for nodes that contain textures.
	//
	// You can call [method@GskRenderReplay.filter_texture] to filter
	// a texture yourself.
	@(link_name = "gsk_render_replay_set_texture_filter")
	render_replay_set_texture_filter :: proc(self: ^RenderReplay, filter: RenderReplayTextureFilter, user_data: rawptr, user_destroy: glib.DestroyNotify) ---
	// Checks if the given point is inside the rounded rectangle.
	@(link_name = "gsk_rounded_rect_contains_point")
	rounded_rect_contains_point :: proc(self: ^RoundedRect, point: ^graphene.Point) -> b32 ---
	// Checks if the given rectangle is contained inside the rounded rectangle.
	@(link_name = "gsk_rounded_rect_contains_rect")
	rounded_rect_contains_rect :: proc(self: ^RoundedRect, rect: ^graphene.Rect) -> b32 ---
	// Initializes a rounded rectangle with the given values.
	//
	// This function will implicitly normalize the rounded rectangle
	// before returning.
	@(link_name = "gsk_rounded_rect_init")
	rounded_rect_init :: proc(self: ^RoundedRect, bounds: ^graphene.Rect, top_left: ^graphene.Size, top_right: ^graphene.Size, bottom_right: ^graphene.Size, bottom_left: ^graphene.Size) -> ^RoundedRect ---
	// Initializes a rounded rectangle with a copy.
	//
	// This function will not normalize the rounded rectangle,
	// so make sure the source is normalized.
	@(link_name = "gsk_rounded_rect_init_copy")
	rounded_rect_init_copy :: proc(self: ^RoundedRect, src: ^RoundedRect) -> ^RoundedRect ---
	// Initializes a rounded rectangle to the given bounds
	// and sets the radius of all four corners equally.
	@(link_name = "gsk_rounded_rect_init_from_rect")
	rounded_rect_init_from_rect :: proc(self: ^RoundedRect, bounds: ^graphene.Rect, radius: c.float) -> ^RoundedRect ---
	// Checks if part a rectangle is contained
	// inside the rounded rectangle.
	@(link_name = "gsk_rounded_rect_intersects_rect")
	rounded_rect_intersects_rect :: proc(self: ^RoundedRect, rect: ^graphene.Rect) -> b32 ---
	// Checks if all corners of a rounded rectangle are right angles
	// and the rectangle covers all of its bounds.
	//
	// This information can be used to decide if [ctor@Gsk.ClipNode.new]
	// or [ctor@Gsk.RoundedClipNode.new] should be called.
	@(link_name = "gsk_rounded_rect_is_rectilinear")
	rounded_rect_is_rectilinear :: proc(self: ^RoundedRect) -> b32 ---
	// Normalizes a rounded rectangle.
	//
	// This function will ensure that the bounds of the rounded rectangle
	// are normalized and ensure that the corner values are positive
	// and the corners do not overlap.
	@(link_name = "gsk_rounded_rect_normalize")
	rounded_rect_normalize :: proc(self: ^RoundedRect) -> ^RoundedRect ---
	// Offsets the rounded rectangle's origin by @dx and @dy.
	//
	// The size and corners of the rounded rectangle are unchanged.
	@(link_name = "gsk_rounded_rect_offset")
	rounded_rect_offset :: proc(self: ^RoundedRect, dx: c.float, dy: c.float) -> ^RoundedRect ---
	// Shrinks (or grows) a rounded rectangle by moving the 4 sides
	// according to the offsets given.
	//
	// The corner radii will be changed in a way that tries to keep
	// the center of the corner circle intact. This emulates CSS behavior.
	//
	// This function also works for growing rounded rectangles
	// if you pass negative values for the @top, @right, @bottom or @left.
	@(link_name = "gsk_rounded_rect_shrink")
	rounded_rect_shrink :: proc(self: ^RoundedRect, top: c.float, right: c.float, bottom: c.float, left: c.float) -> ^RoundedRect ---
	@(link_name = "gsk_shader_args_builder_get_type")
	shader_args_builder_get_type :: proc() -> c.size_t ---
	// Allocates a builder that can be used to construct a new uniform data
	// chunk.
	// return transfer: full, nullable: false
	@(link_name = "gsk_shader_args_builder_new")
	shader_args_builder_new :: proc(shader: ^GLShader, initial_values: ^glib.Bytes) -> ^ShaderArgsBuilder ---
	// Increases the reference count of a `GskShaderArgsBuilder` by one.
	// return transfer: full, nullable: false
	@(link_name = "gsk_shader_args_builder_ref")
	shader_args_builder_ref :: proc(builder: ^ShaderArgsBuilder) -> ^ShaderArgsBuilder ---
	// Sets the value of the uniform @idx.
	//
	// The uniform must be of bool type.
	@(link_name = "gsk_shader_args_builder_set_bool")
	shader_args_builder_set_bool :: proc(builder: ^ShaderArgsBuilder, idx: c.int, value: b32) ---
	// Sets the value of the uniform @idx.
	//
	// The uniform must be of float type.
	@(link_name = "gsk_shader_args_builder_set_float")
	shader_args_builder_set_float :: proc(builder: ^ShaderArgsBuilder, idx: c.int, value: c.float) ---
	// Sets the value of the uniform @idx.
	//
	// The uniform must be of int type.
	@(link_name = "gsk_shader_args_builder_set_int")
	shader_args_builder_set_int :: proc(builder: ^ShaderArgsBuilder, idx: c.int, value: i32) ---
	// Sets the value of the uniform @idx.
	//
	// The uniform must be of uint type.
	@(link_name = "gsk_shader_args_builder_set_uint")
	shader_args_builder_set_uint :: proc(builder: ^ShaderArgsBuilder, idx: c.int, value: u32) ---
	// Sets the value of the uniform @idx.
	//
	// The uniform must be of vec2 type.
	@(link_name = "gsk_shader_args_builder_set_vec2")
	shader_args_builder_set_vec2 :: proc(builder: ^ShaderArgsBuilder, idx: c.int, value: ^graphene.Vec2) ---
	// Sets the value of the uniform @idx.
	//
	// The uniform must be of vec3 type.
	@(link_name = "gsk_shader_args_builder_set_vec3")
	shader_args_builder_set_vec3 :: proc(builder: ^ShaderArgsBuilder, idx: c.int, value: ^graphene.Vec3) ---
	// Sets the value of the uniform @idx.
	//
	// The uniform must be of vec4 type.
	@(link_name = "gsk_shader_args_builder_set_vec4")
	shader_args_builder_set_vec4 :: proc(builder: ^ShaderArgsBuilder, idx: c.int, value: ^graphene.Vec4) ---
	// Creates a new `GBytes` args from the current state of the
	// given @builder.
	//
	// Any uniforms of the shader that have not been explicitly set on
	// the @builder are zero-initialized.
	//
	// The given `GskShaderArgsBuilder` is reset once this function returns;
	// you cannot call this function multiple times on the same @builder instance.
	//
	// This function is intended primarily for bindings. C code should use
	// [method@Gsk.ShaderArgsBuilder.free_to_args].
	// return transfer: full, nullable: false
	@(link_name = "gsk_shader_args_builder_to_args")
	shader_args_builder_to_args :: proc(builder: ^ShaderArgsBuilder) -> ^glib.Bytes ---
	// Decreases the reference count of a `GskShaderArgBuilder` by one.
	//
	// If the resulting reference count is zero, frees the builder.
	@(link_name = "gsk_shader_args_builder_unref")
	shader_args_builder_unref :: proc(builder: ^ShaderArgsBuilder) ---
	@(link_name = "gsk_stroke_get_type")
	stroke_get_type :: proc() -> c.size_t ---
	// Creates a new `GskStroke` with the given @line_width.
	// return transfer: full, nullable: false
	@(link_name = "gsk_stroke_new")
	stroke_new :: proc(line_width: c.float) -> ^Stroke ---
	// Creates a copy of a `GskStroke`.
	// return transfer: full, nullable: false
	@(link_name = "gsk_stroke_copy")
	stroke_copy :: proc(other: ^Stroke) -> ^Stroke ---
	// Frees a `GskStroke`.
	@(link_name = "gsk_stroke_free")
	stroke_free :: proc(self: ^Stroke) ---
	// Gets the dash array in use.
	// return transfer: none, nullable: true
	@(link_name = "gsk_stroke_get_dash")
	stroke_get_dash_c :: proc(self: ^Stroke, n_dash: ^c.size_t) -> [^]c.float ---
	// Gets the dash offset.
	@(link_name = "gsk_stroke_get_dash_offset")
	stroke_get_dash_offset :: proc(self: ^Stroke) -> c.float ---
	// Gets the line cap used.
	//
	// See [enum@Gsk.LineCap] for details.
	@(link_name = "gsk_stroke_get_line_cap")
	stroke_get_line_cap :: proc(self: ^Stroke) -> LineCap ---
	// Gets the line join used.
	//
	// See [enum@Gsk.LineJoin] for details.
	@(link_name = "gsk_stroke_get_line_join")
	stroke_get_line_join :: proc(self: ^Stroke) -> LineJoin ---
	// Gets the line width used.
	@(link_name = "gsk_stroke_get_line_width")
	stroke_get_line_width :: proc(self: ^Stroke) -> c.float ---
	// Gets the miter limit.
	@(link_name = "gsk_stroke_get_miter_limit")
	stroke_get_miter_limit :: proc(self: ^Stroke) -> c.float ---
	// Sets the dash pattern to use.
	//
	// A dash pattern is specified by an array of alternating non-negative
	// values. Each value provides the length of alternate "on" and "off"
	// portions of the stroke.
	//
	// Each "on" segment will have caps applied as if the segment were a
	// separate contour. In particular, it is valid to use an "on" length
	// of 0 with [enum@Gsk.LineCap.round] or [enum@Gsk.LineCap.square]
	// to draw dots or squares along a path.
	//
	// If @n_dash is 0, if all elements in @dash are 0, or if there are
	// negative values in @dash, then dashing is disabled.
	//
	// If @n_dash is 1, an alternating "on" and "off" pattern with the
	// single dash length provided is assumed.
	//
	// If @n_dash is uneven, the dash array will be used with the first
	// element in @dash defining an "on" or "off" in alternating passes
	// through the array.
	//
	// You can specify a starting offset into the dash with
	// [method@Gsk.Stroke.set_dash_offset].
	@(link_name = "gsk_stroke_set_dash")
	stroke_set_dash_c :: proc(self: ^Stroke, dash: [^]c.float, n_dash: c.size_t) ---
	// Sets the offset into the dash pattern where dashing should begin.
	//
	// This is an offset into the length of the path, not an index into
	// the array values of the dash array.
	//
	// See [method@Gsk.Stroke.set_dash] for more details on dashing.
	@(link_name = "gsk_stroke_set_dash_offset")
	stroke_set_dash_offset :: proc(self: ^Stroke, offset: c.float) ---
	// Sets the line cap to be used when stroking.
	//
	// See [enum@Gsk.LineCap] for details.
	@(link_name = "gsk_stroke_set_line_cap")
	stroke_set_line_cap :: proc(self: ^Stroke, line_cap: LineCap) ---
	// Sets the line join to be used when stroking.
	//
	// See [enum@Gsk.LineJoin] for details.
	@(link_name = "gsk_stroke_set_line_join")
	stroke_set_line_join :: proc(self: ^Stroke, line_join: LineJoin) ---
	// Sets the line width to be used when stroking.
	//
	// The line width must be >= 0.
	@(link_name = "gsk_stroke_set_line_width")
	stroke_set_line_width :: proc(self: ^Stroke, line_width: c.float) ---
	// Sets the miter limit to be used when stroking.
	//
	// The miter limit is the distance from the corner where sharp
	// turns of joins get cut off.
	//
	// The limit is specfied in units of line width and must be non-negative.
	//
	// For joins of type [enum@Gsk.LineJoin.miter] that exceed the miter limit,
	// the join gets rendered as if it was of type [enum@Gsk.LineJoin.bevel].
	@(link_name = "gsk_stroke_set_miter_limit")
	stroke_set_miter_limit :: proc(self: ^Stroke, limit: c.float) ---
	// A helper function that sets the stroke parameters
	// of a cairo context from a `GskStroke`.
	@(link_name = "gsk_stroke_to_cairo")
	stroke_to_cairo :: proc(self: ^Stroke, cr: ^cairo.Context) ---
	@(link_name = "gsk_transform_get_type")
	transform_get_type :: proc() -> c.size_t ---
	// Creates a new identity transform.
	//
	// This function is meant to be used by language
	// bindings. For C code, this is equivalent to using `NULL`.
	// return transfer: full, nullable: false
	@(link_name = "gsk_transform_new")
	transform_new :: proc() -> ^Transform ---
	// Checks two transforms for equality.
	@(link_name = "gsk_transform_equal")
	transform_equal :: proc(first: ^Transform, second: ^Transform) -> b32 ---
	// Returns the category this transform belongs to.
	@(link_name = "gsk_transform_get_category")
	transform_get_category :: proc(self: ^Transform) -> TransformCategory ---
	// Inverts the given transform.
	//
	// If @self is not invertible, `NULL` is returned.
	// Note that inverting `NULL` also returns `NULL`, which is
	// the correct inverse of `NULL`. If you need to differentiate
	// between those cases, you should check @self is not `NULL`
	// before calling this function.
	//
	// This function consumes @self. Use [method@Gsk.Transform.ref] first
	// if you want to keep it around.
	// return transfer: full, nullable: true
	@(link_name = "gsk_transform_invert")
	transform_invert :: proc(self: ^Transform) -> ^Transform ---
	// Multiplies @next with the given @matrix.
	//
	// This function consumes @next. Use [method@Gsk.Transform.ref] first
	// if you want to keep it around.
	// return transfer: full, nullable: false
	@(link_name = "gsk_transform_matrix")
	transform_matrix :: proc(next: ^Transform, matrix_: ^graphene.Matrix) -> ^Transform ---
	// Multiplies @next with the matrix [ xx yx x0; xy yy y0; 0 0 1 ].
	//
	// The result of calling [method@Gsk.Transform.to_2d] on the returned
	// [struct@Gsk.Transform] should match the input passed to this
	// function.
	//
	// This function consumes @next. Use [method@Gsk.Transform.ref] first
	// if you want to keep it around.
	// return transfer: full, nullable: true
	@(link_name = "gsk_transform_matrix_2d")
	transform_matrix_2d :: proc(next: ^Transform, xx: c.float, yx: c.float, xy: c.float, yy: c.float, dx: c.float, dy: c.float) -> ^Transform ---
	// Applies a perspective projection transform.
	//
	// This transform scales points in X and Y based on their Z value,
	// scaling points with positive Z values away from the origin, and
	// those with negative Z values towards the origin. Points
	// on the z=0 plane are unchanged.
	//
	// This function consumes @next. Use [method@Gsk.Transform.ref] first
	// if you want to keep it around.
	// return transfer: full, nullable: false
	@(link_name = "gsk_transform_perspective")
	transform_perspective :: proc(next: ^Transform, depth: c.float) -> ^Transform ---
	// Converts the transform into a human-readable representation.
	//
	// The result of this function can later be parsed with
	// [func@Gsk.Transform.parse].
	@(link_name = "gsk_transform_print")
	transform_print :: proc(self: ^Transform, string_: ^glib.String) ---
	// Acquires a reference on the given transform.
	// return transfer: none, nullable: true
	@(link_name = "gsk_transform_ref")
	transform_ref :: proc(self: ^Transform) -> ^Transform ---
	// Rotates @next by an angle around the Z axis.
	//
	// The rotation happens around the origin point of (0, 0).
	//
	// This function consumes @next. Use [method@Gsk.Transform.ref] first
	// if you want to keep it around.
	// return transfer: full, nullable: true
	@(link_name = "gsk_transform_rotate")
	transform_rotate :: proc(next: ^Transform, angle: c.float) -> ^Transform ---
	// Rotates @next @angle degrees around @axis.
	//
	// For a rotation in 2D space, use [method@Gsk.Transform.rotate]
	//
	// This function consumes @next. Use [method@Gsk.Transform.ref] first
	// if you want to keep it around.
	// return transfer: full, nullable: true
	@(link_name = "gsk_transform_rotate_3d")
	transform_rotate_3d :: proc(next: ^Transform, angle: c.float, axis: ^graphene.Vec3) -> ^Transform ---
	// Scales @next in 2-dimensional space by the given factors.
	//
	// Use [method@Gsk.Transform.scale_3d] to scale in all 3 dimensions.
	//
	// This function consumes @next. Use [method@Gsk.Transform.ref] first
	// if you want to keep it around.
	// return transfer: full, nullable: true
	@(link_name = "gsk_transform_scale")
	transform_scale :: proc(next: ^Transform, factor_x: c.float, factor_y: c.float) -> ^Transform ---
	// Scales @next by the given factors.
	//
	// This function consumes @next. Use [method@Gsk.Transform.ref] first
	// if you want to keep it around.
	// return transfer: full, nullable: true
	@(link_name = "gsk_transform_scale_3d")
	transform_scale_3d :: proc(next: ^Transform, factor_x: c.float, factor_y: c.float, factor_z: c.float) -> ^Transform ---
	// Applies a skew transform.
	//
	// This function consumes @next. Use [method@Gsk.Transform.ref] first
	// if you want to keep it around.
	// return transfer: full, nullable: true
	@(link_name = "gsk_transform_skew")
	transform_skew :: proc(next: ^Transform, skew_x: c.float, skew_y: c.float) -> ^Transform ---
	// Converts a transform to a 2D transformation matrix.
	//
	// @self must be a 2D transformation. If you are not
	// sure, use
	//
	//     gsk_transform_get_category() >= GSK_TRANSFORM_CATEGORY_2D
	//
	// to check.
	//
	// The returned values are a subset of the full 4x4 matrix that
	// is computed by [method@Gsk.Transform.to_matrix] and have the
	// following layout:
	//
	// ```
	//   | xx yx |   |  a  b  0 |
	//   | xy yy | = |  c  d  0 |
	//   | dx dy |   | tx ty  1 |
	// ```
	//
	// This function can be used to convert between a `GskTransform`
	// and a matrix type from other 2D drawing libraries, in particular
	// Cairo.
	@(link_name = "gsk_transform_to_2d")
	transform_to_2d_c :: proc(self: ^Transform, out_xx: ^c.float, out_yx: ^c.float, out_xy: ^c.float, out_yy: ^c.float, out_dx: ^c.float, out_dy: ^c.float) ---
	// Converts a transform to 2D transformation factors.
	//
	// To recreate an equivalent transform from the factors returned
	// by this function, use
	//
	//     gsk_transform_skew (
	//         gsk_transform_scale (
	//             gsk_transform_rotate (
	//                 gsk_transform_translate (NULL, &GRAPHENE_POINT_INIT (dx, dy)),
	//                 angle),
	//             scale_x, scale_y),
	//         skew_x, skew_y)
	//
	// @self must be a 2D transformation. If you are not sure, use
	//
	//     gsk_transform_get_category() >= GSK_TRANSFORM_CATEGORY_2D
	//
	// to check.
	@(link_name = "gsk_transform_to_2d_components")
	transform_to_2d_components_c :: proc(self: ^Transform, out_skew_x: ^c.float, out_skew_y: ^c.float, out_scale_x: ^c.float, out_scale_y: ^c.float, out_angle: ^c.float, out_dx: ^c.float, out_dy: ^c.float) ---
	// Converts a transform to 2D affine transformation factors.
	//
	// To recreate an equivalent transform from the factors returned
	// by this function, use
	//
	//     gsk_transform_scale (
	//         gsk_transform_translate (
	//             NULL,
	//             &GRAPHENE_POINT_T (dx, dy)),
	//         sx, sy)
	//
	// @self must be a 2D affine transformation. If you are not
	// sure, use
	//
	//     gsk_transform_get_category() >= GSK_TRANSFORM_CATEGORY_2D_AFFINE
	//
	// to check.
	@(link_name = "gsk_transform_to_affine")
	transform_to_affine_c :: proc(self: ^Transform, out_scale_x: ^c.float, out_scale_y: ^c.float, out_dx: ^c.float, out_dy: ^c.float) ---
	// Computes the 4x4 matrix for the transform.
	//
	// The previous value of @out_matrix will be ignored.
	@(link_name = "gsk_transform_to_matrix")
	transform_to_matrix_c :: proc(self: ^Transform, out_matrix: ^graphene.Matrix) ---
	// Converts the transform into a human-readable string.
	//
	// The resulting string can be parsed with [func@Gsk.Transform.parse].
	//
	// This is a wrapper around [method@Gsk.Transform.print].
	// return transfer: full, nullable: false
	@(link_name = "gsk_transform_to_string")
	transform_to_string :: proc(self: ^Transform) -> cstring ---
	// Converts a transform to a translation operation.
	//
	// @self must be a 2D transformation. If you are not
	// sure, use
	//
	//     gsk_transform_get_category() >= GSK_TRANSFORM_CATEGORY_2D_TRANSLATE
	//
	// to check.
	@(link_name = "gsk_transform_to_translate")
	transform_to_translate_c :: proc(self: ^Transform, out_dx: ^c.float, out_dy: ^c.float) ---
	// Applies all the operations from @other to @next.
	//
	// This function consumes @next. Use [method@Gsk.Transform.ref] first
	// if you want to keep it around.
	// return transfer: full, nullable: true
	@(link_name = "gsk_transform_transform")
	transform_transform :: proc(next: ^Transform, other: ^Transform) -> ^Transform ---
	// Transforms a rectangle using the given transform.
	//
	// The result is the bounding box containing the coplanar quad.
	//
	// The input and output rect may point to the same rectangle.
	@(link_name = "gsk_transform_transform_bounds")
	transform_transform_bounds_c :: proc(self: ^Transform, rect: ^graphene.Rect, out_rect: ^graphene.Rect) ---
	// Transforms a point using the given transform.
	@(link_name = "gsk_transform_transform_point")
	transform_transform_point_c :: proc(self: ^Transform, point: ^graphene.Point, out_point: ^graphene.Point) ---
	// Translates @next in 2-dimensional space by @point.
	//
	// This function consumes @next. Use [method@Gsk.Transform.ref] first
	// if you want to keep it around.
	// return transfer: full, nullable: true
	@(link_name = "gsk_transform_translate")
	transform_translate :: proc(next: ^Transform, point: ^graphene.Point) -> ^Transform ---
	// Translates @next by @point.
	//
	// This function consumes @next. Use [method@Gsk.Transform.ref] first
	// if you want to keep it around.
	// return transfer: full, nullable: true
	@(link_name = "gsk_transform_translate_3d")
	transform_translate_3d :: proc(next: ^Transform, point: ^graphene.Point3D) -> ^Transform ---
	// Releases a reference on the given transform.
	//
	// If the reference was the last, the resources associated to the @self are
	// freed.
	@(link_name = "gsk_transform_unref")
	transform_unref :: proc(self: ^Transform) ---
	@(link_name = "gsk_blend_node_get_type")
	blend_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will use @blend_mode to blend the @top
	// node onto the @bottom node.
	// return transfer: full, nullable: false
	@(link_name = "gsk_blend_node_new")
	blend_node_new :: proc(bottom: ^RenderNode, top: ^RenderNode, blend_mode: BlendMode) -> ^BlendNode ---
	// Retrieves the blend mode used by @node.
	@(link_name = "gsk_blend_node_get_blend_mode")
	blend_node_get_blend_mode :: proc(node: ^BlendNode) -> BlendMode ---
	// Retrieves the bottom `GskRenderNode` child of the @node.
	@(link_name = "gsk_blend_node_get_bottom_child")
	blend_node_get_bottom_child :: proc(node: ^BlendNode) -> ^RenderNode ---
	// Retrieves the top `GskRenderNode` child of the @node.
	@(link_name = "gsk_blend_node_get_top_child")
	blend_node_get_top_child :: proc(node: ^BlendNode) -> ^RenderNode ---
	@(link_name = "gsk_blur_node_get_type")
	blur_node_get_type :: proc() -> c.size_t ---
	// Creates a render node that blurs the child.
	// return transfer: full, nullable: false
	@(link_name = "gsk_blur_node_new")
	blur_node_new :: proc(child: ^RenderNode, radius: c.float) -> ^BlurNode ---
	// Retrieves the child `GskRenderNode` of the blur @node.
	@(link_name = "gsk_blur_node_get_child")
	blur_node_get_child :: proc(node: ^BlurNode) -> ^RenderNode ---
	// Retrieves the blur radius of the @node.
	@(link_name = "gsk_blur_node_get_radius")
	blur_node_get_radius :: proc(node: ^BlurNode) -> c.float ---
	@(link_name = "gsk_border_node_get_type")
	border_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will stroke a border rectangle inside the
	// given @outline.
	//
	// The 4 sides of the border can have different widths and colors.
	// return transfer: full, nullable: false
	@(link_name = "gsk_border_node_new")
	border_node_new :: proc(outline: ^RoundedRect, border_width: ^[4]c.float, border_color: ^[4]gdk.RGBA) -> ^BorderNode ---
	// Retrieves the snap value for the border
	@(link_name = "gsk_border_node_get_border_snap")
	border_node_get_border_snap :: proc(node: ^BorderNode) -> RectSnap ---
	// Retrieves the colors of the border.
	@(link_name = "gsk_border_node_get_colors")
	border_node_get_colors :: proc(node: ^BorderNode) -> ^[4]gdk.RGBA ---
	// Retrieves the outline of the border.
	@(link_name = "gsk_border_node_get_outline")
	border_node_get_outline :: proc(node: ^BorderNode) -> ^RoundedRect ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_border_node_get_snap")
	border_node_get_snap :: proc(node: ^BorderNode) -> RectSnap ---
	// Retrieves the stroke widths of the border.
	@(link_name = "gsk_border_node_get_widths")
	border_node_get_widths :: proc(node: ^BorderNode) -> ^[4]c.float ---
	@(link_name = "gsk_broadway_renderer_get_type")
	broadway_renderer_get_type :: proc() -> c.size_t ---
	// Creates a new Broadway renderer.
	//
	// The Broadway renderer is the default renderer for the broadway backend.
	// It will only work with broadway surfaces, otherwise it will fail the
	// call to gsk_renderer_realize().
	//
	// This function is only available when GTK was compiled with Broadway
	// support.
	// return transfer: full, nullable: false
	@(link_name = "gsk_broadway_renderer_new")
	broadway_renderer_new :: proc() -> ^BroadwayRenderer ---
	@(link_name = "gsk_cairo_node_get_type")
	cairo_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will render a cairo surface
	// into the area given by @bounds.
	//
	// You can draw to the cairo surface using [method@Gsk.CairoNode.get_draw_context].
	// return transfer: full, nullable: false
	@(link_name = "gsk_cairo_node_new")
	cairo_node_new :: proc(bounds: ^graphene.Rect) -> ^CairoNode ---
	// Creates a Cairo context for drawing using the surface associated
	// to the render node.
	//
	// If no surface exists yet, a surface will be created optimized for
	// rendering to @renderer.
	// return transfer: full, nullable: false
	@(link_name = "gsk_cairo_node_get_draw_context")
	cairo_node_get_draw_context :: proc(node: ^CairoNode) -> ^cairo.Context ---
	// Retrieves the Cairo surface used by the render node.
	@(link_name = "gsk_cairo_node_get_surface")
	cairo_node_get_surface :: proc(node: ^CairoNode) -> ^cairo.Surface ---
	@(link_name = "gsk_cairo_renderer_get_type")
	cairo_renderer_get_type :: proc() -> c.size_t ---
	// Creates a new Cairo renderer.
	//
	// The Cairo renderer is the fallback renderer drawing in ways similar
	// to how GTK 3 drew its content. Its primary use is as comparison tool.
	//
	// The Cairo renderer is incomplete. It cannot render 3D transformed
	// content and will instead render an error marker. Its usage should be
	// avoided.
	// return transfer: full, nullable: false
	@(link_name = "gsk_cairo_renderer_new")
	cairo_renderer_new :: proc() -> ^CairoRenderer ---
	@(link_name = "gsk_clip_node_get_type")
	clip_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will clip the @child to the area
	// given by @clip.
	// return transfer: full, nullable: false
	@(link_name = "gsk_clip_node_new")
	clip_node_new :: proc(child: ^RenderNode, clip: ^graphene.Rect) -> ^ClipNode ---
	// Gets the child node that is getting clipped by the given @node.
	@(link_name = "gsk_clip_node_get_child")
	clip_node_get_child :: proc(node: ^ClipNode) -> ^RenderNode ---
	// Retrieves the clip rectangle for @node.
	@(link_name = "gsk_clip_node_get_clip")
	clip_node_get_clip :: proc(node: ^ClipNode) -> ^graphene.Rect ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_clip_node_get_snap")
	clip_node_get_snap :: proc(node: ^ClipNode) -> RectSnap ---
	@(link_name = "gsk_color_matrix_node_get_type")
	color_matrix_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will drawn the @child with
	// @color_matrix.
	//
	// In particular, the node will transform colors by applying
	//
	//     pixel = transpose(color_matrix) * pixel + color_offset
	//
	// for every pixel. The transformation operates on unpremultiplied
	// colors, with color components ordered R, G, B, A.
	// return transfer: full, nullable: false
	@(link_name = "gsk_color_matrix_node_new")
	color_matrix_node_new :: proc(child: ^RenderNode, color_matrix: ^graphene.Matrix, color_offset: ^graphene.Vec4) -> ^ColorMatrixNode ---
	// Gets the child node that is getting its colors modified by the given @node.
	@(link_name = "gsk_color_matrix_node_get_child")
	color_matrix_node_get_child :: proc(node: ^ColorMatrixNode) -> ^RenderNode ---
	// Retrieves the color matrix used by the @node.
	@(link_name = "gsk_color_matrix_node_get_color_matrix")
	color_matrix_node_get_color_matrix :: proc(node: ^ColorMatrixNode) -> ^graphene.Matrix ---
	// Retrieves the color offset used by the @node.
	@(link_name = "gsk_color_matrix_node_get_color_offset")
	color_matrix_node_get_color_offset :: proc(node: ^ColorMatrixNode) -> ^graphene.Vec4 ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_color_matrix_node_get_snap")
	color_matrix_node_get_snap :: proc(node: ^ColorMatrixNode) -> RectSnap ---
	@(link_name = "gsk_color_node_get_type")
	color_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will render the color specified by @rgba into
	// the area given by @bounds.
	// return transfer: full, nullable: false
	@(link_name = "gsk_color_node_new")
	color_node_new :: proc(rgba: ^gdk.RGBA, bounds: ^graphene.Rect) -> ^ColorNode ---
	// Retrieves the color of the given @node.
	//
	// The value returned by this function will not be correct
	// if the render node was created for a non-sRGB color.
	@(link_name = "gsk_color_node_get_color")
	color_node_get_color :: proc(node: ^ColorNode) -> ^gdk.RGBA ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_color_node_get_snap")
	color_node_get_snap :: proc(node: ^ColorNode) -> RectSnap ---
	@(link_name = "gsk_component_transfer_node_get_type")
	component_transfer_node_get_type :: proc() -> c.size_t ---
	// Creates a render node that will apply component
	// transfers to a child node.
	// return transfer: full, nullable: false
	@(link_name = "gsk_component_transfer_node_new")
	component_transfer_node_new :: proc(child: ^RenderNode, r: ^ComponentTransfer, g: ^ComponentTransfer, b: ^ComponentTransfer, a: ^ComponentTransfer) -> ^ComponentTransferNode ---
	// Gets the child node that is getting drawn by the given @node.
	@(link_name = "gsk_component_transfer_node_get_child")
	component_transfer_node_get_child :: proc(node: ^ComponentTransferNode) -> ^RenderNode ---
	// Gets the component transfer for one of the components.
	@(link_name = "gsk_component_transfer_node_get_transfer")
	component_transfer_node_get_transfer :: proc(node: ^ComponentTransferNode, component: gdk.ColorChannel) -> ^ComponentTransfer ---
	@(link_name = "gsk_composite_node_get_type")
	composite_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will composite the child onto the
	// background with the given operator wherever the mask is set.
	//
	// Note that various operations can modify the background outside of
	// the child's bounds, so the mask may cause visual changes outside
	// of the child.
	// return transfer: full, nullable: false
	@(link_name = "gsk_composite_node_new")
	composite_node_new :: proc(child: ^RenderNode, mask: ^RenderNode, op: PorterDuff) -> ^CompositeNode ---
	// Gets the child node that is getting composited by the given @node.
	@(link_name = "gsk_composite_node_get_child")
	composite_node_get_child :: proc(node: ^CompositeNode) -> ^RenderNode ---
	// Gets the mask node that describes the region where the compositing
	// applies.
	@(link_name = "gsk_composite_node_get_mask")
	composite_node_get_mask :: proc(node: ^CompositeNode) -> ^RenderNode ---
	// Gets the compositing operator used by this node.
	@(link_name = "gsk_composite_node_get_operator")
	composite_node_get_operator :: proc(node: ^CompositeNode) -> PorterDuff ---
	@(link_name = "gsk_conic_gradient_node_get_type")
	conic_gradient_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that draws a conic gradient.
	//
	// The conic gradient
	// starts around @center in the direction of @rotation. A rotation of 0 means
	// that the gradient points up. Color stops are then added clockwise.
	// return transfer: full, nullable: false
	@(link_name = "gsk_conic_gradient_node_new")
	conic_gradient_node_new_c :: proc(bounds: ^graphene.Rect, center: ^graphene.Point, rotation: c.float, color_stops: [^]ColorStop, n_color_stops: c.size_t) -> ^ConicGradientNode ---
	// Retrieves the angle for the gradient in radians, normalized in [0, 2 * PI].
	//
	// The angle is starting at the top and going clockwise, as expressed
	// in the css specification:
	//
	//     angle = 90 - gsk_conic_gradient_node_get_rotation()
	@(link_name = "gsk_conic_gradient_node_get_angle")
	conic_gradient_node_get_angle :: proc(node: ^ConicGradientNode) -> c.float ---
	// Retrieves the center pointer for the gradient.
	@(link_name = "gsk_conic_gradient_node_get_center")
	conic_gradient_node_get_center :: proc(node: ^ConicGradientNode) -> ^graphene.Point ---
	// Retrieves the color stops in the gradient.
	@(link_name = "gsk_conic_gradient_node_get_color_stops")
	conic_gradient_node_get_color_stops_c :: proc(node: ^ConicGradientNode, n_stops: ^c.size_t) -> [^]ColorStop ---
	// Retrieves the number of color stops in the gradient.
	@(link_name = "gsk_conic_gradient_node_get_n_color_stops")
	conic_gradient_node_get_n_color_stops :: proc(node: ^ConicGradientNode) -> c.size_t ---
	// Retrieves the rotation for the gradient in degrees.
	@(link_name = "gsk_conic_gradient_node_get_rotation")
	conic_gradient_node_get_rotation :: proc(node: ^ConicGradientNode) -> c.float ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_conic_gradient_node_get_snap")
	conic_gradient_node_get_snap :: proc(node: ^ConicGradientNode) -> RectSnap ---
	@(link_name = "gsk_container_node_get_type")
	container_node_get_type :: proc() -> c.size_t ---
	// Creates a new `GskRenderNode` instance for holding the given @children.
	//
	// The new node will acquire a reference to each of the children.
	// return transfer: full, nullable: false
	@(link_name = "gsk_container_node_new")
	container_node_new_c :: proc(children: [^]^RenderNode, n_children: c.uint) -> ^ContainerNode ---
	// Gets one of the children of @container.
	@(link_name = "gsk_container_node_get_child")
	container_node_get_child :: proc(node: ^ContainerNode, idx: c.uint) -> ^RenderNode ---
	// Retrieves the number of direct children of @node.
	@(link_name = "gsk_container_node_get_n_children")
	container_node_get_n_children :: proc(node: ^ContainerNode) -> c.uint ---
	@(link_name = "gsk_copy_node_get_type")
	copy_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that copies the current rendering
	// canvas for playback by paste nodes that are part of the child.
	// return transfer: full, nullable: false
	@(link_name = "gsk_copy_node_new")
	copy_node_new :: proc(child: ^RenderNode) -> ^CopyNode ---
	// Gets the child node that is getting drawn by the given @node.
	@(link_name = "gsk_copy_node_get_child")
	copy_node_get_child :: proc(node: ^CopyNode) -> ^RenderNode ---
	@(link_name = "gsk_cross_fade_node_get_type")
	cross_fade_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will do a cross-fade between @start and @end.
	// return transfer: full, nullable: false
	@(link_name = "gsk_cross_fade_node_new")
	cross_fade_node_new :: proc(start: ^RenderNode, end: ^RenderNode, progress: c.float) -> ^CrossFadeNode ---
	// Retrieves the child `GskRenderNode` at the end of the cross-fade.
	@(link_name = "gsk_cross_fade_node_get_end_child")
	cross_fade_node_get_end_child :: proc(node: ^CrossFadeNode) -> ^RenderNode ---
	// Retrieves the progress value of the cross fade.
	@(link_name = "gsk_cross_fade_node_get_progress")
	cross_fade_node_get_progress :: proc(node: ^CrossFadeNode) -> c.float ---
	// Retrieves the child `GskRenderNode` at the beginning of the cross-fade.
	@(link_name = "gsk_cross_fade_node_get_start_child")
	cross_fade_node_get_start_child :: proc(node: ^CrossFadeNode) -> ^RenderNode ---
	@(link_name = "gsk_debug_node_get_type")
	debug_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will add debug information about
	// the given @child.
	//
	// Adding this node has no visual effect.
	// return transfer: full, nullable: false
	@(link_name = "gsk_debug_node_new")
	debug_node_new :: proc(child: ^RenderNode, message: cstring) -> ^DebugNode ---
	// Gets the child node that is getting drawn by the given @node.
	@(link_name = "gsk_debug_node_get_child")
	debug_node_get_child :: proc(node: ^DebugNode) -> ^RenderNode ---
	// Gets the debug message that was set on this node
	@(link_name = "gsk_debug_node_get_message")
	debug_node_get_message :: proc(node: ^DebugNode) -> cstring ---
	@(link_name = "gsk_fill_node_get_type")
	fill_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will fill the @child in the area
	// given by @path and @fill_rule.
	@(link_name = "gsk_fill_node_new")
	fill_node_new :: proc(child: ^RenderNode, path: ^Path, fill_rule: FillRule) -> ^FillNode ---
	// Gets the child node that is getting drawn by the given @node.
	@(link_name = "gsk_fill_node_get_child")
	fill_node_get_child :: proc(node: ^FillNode) -> ^RenderNode ---
	// Retrieves the fill rule used to determine how the path is filled.
	@(link_name = "gsk_fill_node_get_fill_rule")
	fill_node_get_fill_rule :: proc(node: ^FillNode) -> FillRule ---
	// Retrieves the path used to describe the area filled with the contents of
	// the @node.
	@(link_name = "gsk_fill_node_get_path")
	fill_node_get_path :: proc(node: ^FillNode) -> ^Path ---
	@(link_name = "gsk_gl_renderer_get_type")
	gl_renderer_get_type :: proc() -> c.size_t ---
	// Creates an instance of the GL renderer.
	// return transfer: full, nullable: false
	@(link_name = "gsk_gl_renderer_new")
	gl_renderer_new :: proc() -> ^GLRenderer ---
	@(link_name = "gsk_gl_shader_get_type")
	gl_shader_get_type :: proc() -> c.size_t ---
	// Creates a `GskGLShader` that will render pixels using the specified code.
	// return transfer: full, nullable: false
	@(link_name = "gsk_gl_shader_new_from_bytes")
	gl_shader_new_from_bytes :: proc(sourcecode: ^glib.Bytes) -> ^GLShader ---
	// Creates a `GskGLShader` that will render pixels using the specified code.
	// return transfer: full, nullable: false
	@(link_name = "gsk_gl_shader_new_from_resource")
	gl_shader_new_from_resource :: proc(resource_path: cstring) -> ^GLShader ---
	// Tries to compile the @shader for the given @renderer.
	//
	// If there is a problem, this function returns %FALSE and reports
	// an error. You should use this function before relying on the shader
	// for rendering and use a fallback with a simpler shader or without
	// shaders if it fails.
	//
	// Note that this will modify the rendering state (for example
	// change the current GL context) and requires the renderer to be
	// set up. This means that the widget has to be realized. Commonly you
	// want to call this from the realize signal of a widget, or during
	// widget snapshot.
	@(link_name = "gsk_gl_shader_compile")
	gl_shader_compile_c :: proc(shader: ^GLShader, renderer: ^Renderer, error_: ^^glib.Error) -> b32 ---
	// Looks for a uniform by the name @name, and returns the index
	// of the uniform, or -1 if it was not found.
	@(link_name = "gsk_gl_shader_find_uniform_by_name")
	gl_shader_find_uniform_by_name :: proc(shader: ^GLShader, name: cstring) -> c.int ---
	// Gets the value of the uniform @idx in the @args block.
	//
	// The uniform must be of bool type.
	@(link_name = "gsk_gl_shader_get_arg_bool")
	gl_shader_get_arg_bool :: proc(shader: ^GLShader, args: ^glib.Bytes, idx: c.int) -> b32 ---
	// Gets the value of the uniform @idx in the @args block.
	//
	// The uniform must be of float type.
	@(link_name = "gsk_gl_shader_get_arg_float")
	gl_shader_get_arg_float :: proc(shader: ^GLShader, args: ^glib.Bytes, idx: c.int) -> c.float ---
	// Gets the value of the uniform @idx in the @args block.
	//
	// The uniform must be of int type.
	@(link_name = "gsk_gl_shader_get_arg_int")
	gl_shader_get_arg_int :: proc(shader: ^GLShader, args: ^glib.Bytes, idx: c.int) -> i32 ---
	// Gets the value of the uniform @idx in the @args block.
	//
	// The uniform must be of uint type.
	@(link_name = "gsk_gl_shader_get_arg_uint")
	gl_shader_get_arg_uint :: proc(shader: ^GLShader, args: ^glib.Bytes, idx: c.int) -> u32 ---
	// Gets the value of the uniform @idx in the @args block.
	//
	// The uniform must be of vec2 type.
	@(link_name = "gsk_gl_shader_get_arg_vec2")
	gl_shader_get_arg_vec2 :: proc(shader: ^GLShader, args: ^glib.Bytes, idx: c.int, out_value: ^graphene.Vec2) ---
	// Gets the value of the uniform @idx in the @args block.
	//
	// The uniform must be of vec3 type.
	@(link_name = "gsk_gl_shader_get_arg_vec3")
	gl_shader_get_arg_vec3 :: proc(shader: ^GLShader, args: ^glib.Bytes, idx: c.int, out_value: ^graphene.Vec3) ---
	// Gets the value of the uniform @idx in the @args block.
	//
	// The uniform must be of vec4 type.
	@(link_name = "gsk_gl_shader_get_arg_vec4")
	gl_shader_get_arg_vec4 :: proc(shader: ^GLShader, args: ^glib.Bytes, idx: c.int, out_value: ^graphene.Vec4) ---
	// Get the size of the data block used to specify arguments for this shader.
	@(link_name = "gsk_gl_shader_get_args_size")
	gl_shader_get_args_size :: proc(shader: ^GLShader) -> c.size_t ---
	// Returns the number of textures that the shader requires.
	//
	// This can be used to check that the a passed shader works
	// in your usecase. It is determined by looking at the highest
	// u_textureN value that the shader defines.
	@(link_name = "gsk_gl_shader_get_n_textures")
	gl_shader_get_n_textures :: proc(shader: ^GLShader) -> c.int ---
	// Get the number of declared uniforms for this shader.
	@(link_name = "gsk_gl_shader_get_n_uniforms")
	gl_shader_get_n_uniforms :: proc(shader: ^GLShader) -> c.int ---
	// Gets the resource path for the GLSL sourcecode being used
	// to render this shader.
	// return transfer: none, nullable: true
	@(link_name = "gsk_gl_shader_get_resource")
	gl_shader_get_resource :: proc(shader: ^GLShader) -> cstring ---
	// Gets the GLSL sourcecode being used to render this shader.
	@(link_name = "gsk_gl_shader_get_source")
	gl_shader_get_source :: proc(shader: ^GLShader) -> ^glib.Bytes ---
	// Get the name of the declared uniform for this shader at index @idx.
	@(link_name = "gsk_gl_shader_get_uniform_name")
	gl_shader_get_uniform_name :: proc(shader: ^GLShader, idx: c.int) -> cstring ---
	// Get the offset into the data block where data for this uniforms is stored.
	@(link_name = "gsk_gl_shader_get_uniform_offset")
	gl_shader_get_uniform_offset :: proc(shader: ^GLShader, idx: c.int) -> c.int ---
	// Get the type of the declared uniform for this shader at index @idx.
	@(link_name = "gsk_gl_shader_get_uniform_type")
	gl_shader_get_uniform_type :: proc(shader: ^GLShader, idx: c.int) -> GLUniformType ---
	@(link_name = "gsk_gl_shader_node_get_type")
	gl_shader_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will render the given @shader into the
	// area given by @bounds.
	//
	// The @args is a block of data to use for uniform input, as per types and
	// offsets defined by the @shader. Normally this is generated by
	// [method@Gsk.GLShader.format_args] or [struct@Gsk.ShaderArgsBuilder].
	//
	// See [class@Gsk.GLShader] for details about how the shader should be written.
	//
	// All the children will be rendered into textures (if they aren't already
	// `GskTextureNodes`, which will be used directly). These textures will be
	// sent as input to the shader.
	//
	// If the renderer doesn't support GL shaders, or if there is any problem
	// when compiling the shader, then the node will draw pink. You should use
	// [method@Gsk.GLShader.compile] to ensure the @shader will work for the
	// renderer before using it.
	// return transfer: full, nullable: false
	@(link_name = "gsk_gl_shader_node_new")
	gl_shader_node_new_c :: proc(shader: ^GLShader, bounds: ^graphene.Rect, args: ^glib.Bytes, children: [^]^RenderNode, n_children: c.uint) -> ^GLShaderNode ---
	// Gets args for the node.
	@(link_name = "gsk_gl_shader_node_get_args")
	gl_shader_node_get_args :: proc(node: ^GLShaderNode) -> ^glib.Bytes ---
	// Gets one of the children.
	@(link_name = "gsk_gl_shader_node_get_child")
	gl_shader_node_get_child :: proc(node: ^GLShaderNode, idx: c.uint) -> ^RenderNode ---
	// Returns the number of children
	@(link_name = "gsk_gl_shader_node_get_n_children")
	gl_shader_node_get_n_children :: proc(node: ^GLShaderNode) -> c.uint ---
	// Gets shader code for the node.
	@(link_name = "gsk_gl_shader_node_get_shader")
	gl_shader_node_get_shader :: proc(node: ^GLShaderNode) -> ^GLShader ---
	@(link_name = "gsk_inset_shadow_node_get_type")
	inset_shadow_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will render an inset shadow
	// into the box given by @outline.
	// return transfer: full, nullable: false
	@(link_name = "gsk_inset_shadow_node_new")
	inset_shadow_node_new :: proc(outline: ^RoundedRect, color: ^gdk.RGBA, dx: c.float, dy: c.float, spread: c.float, blur_radius: c.float) -> ^InsetShadowNode ---
	// Retrieves the blur radius to apply to the shadow.
	@(link_name = "gsk_inset_shadow_node_get_blur_radius")
	inset_shadow_node_get_blur_radius :: proc(node: ^InsetShadowNode) -> c.float ---
	// Retrieves the color of the inset shadow.
	//
	// The value returned by this function will not be correct
	// if the render node was created for a non-sRGB color.
	@(link_name = "gsk_inset_shadow_node_get_color")
	inset_shadow_node_get_color :: proc(node: ^InsetShadowNode) -> ^gdk.RGBA ---
	// Retrieves the horizontal offset of the inset shadow.
	@(link_name = "gsk_inset_shadow_node_get_dx")
	inset_shadow_node_get_dx :: proc(node: ^InsetShadowNode) -> c.float ---
	// Retrieves the vertical offset of the inset shadow.
	@(link_name = "gsk_inset_shadow_node_get_dy")
	inset_shadow_node_get_dy :: proc(node: ^InsetShadowNode) -> c.float ---
	// Retrieves the outline rectangle of the inset shadow.
	@(link_name = "gsk_inset_shadow_node_get_outline")
	inset_shadow_node_get_outline :: proc(node: ^InsetShadowNode) -> ^RoundedRect ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_inset_shadow_node_get_snap")
	inset_shadow_node_get_snap :: proc(node: ^InsetShadowNode) -> RectSnap ---
	// Retrieves how much the shadow spreads inwards.
	@(link_name = "gsk_inset_shadow_node_get_spread")
	inset_shadow_node_get_spread :: proc(node: ^InsetShadowNode) -> c.float ---
	@(link_name = "gsk_isolation_node_get_type")
	isolation_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that isolates the drawing operations of
	// the child from surrounding ones.
	//
	// You can express "everything but these flags" in a forward compatible
	// way by using bit math:
	// `GSK_ISOLATION_ALL & ~(GSK_ISOLATION_BACKGROUND | GSK_ISOLATION_COPY_PASTE)`
	// will isolate everything but background and copy/paste.
	//
	// For the available isolations, see [flags@Gsk.Isolation].
	// return transfer: full, nullable: false
	@(link_name = "gsk_isolation_node_new")
	isolation_node_new :: proc(child: ^RenderNode, isolations: Isolation) -> ^IsolationNode ---
	// Gets the child node that is getting drawn by the given @node.
	@(link_name = "gsk_isolation_node_get_child")
	isolation_node_get_child :: proc(node: ^IsolationNode) -> ^RenderNode ---
	// Gets the isolation features that are enforced by this node.
	@(link_name = "gsk_isolation_node_get_isolations")
	isolation_node_get_isolations :: proc(node: ^IsolationNode) -> Isolation ---
	@(link_name = "gsk_linear_gradient_node_get_type")
	linear_gradient_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will create a linear gradient from the given
	// points and color stops, and render that into the area given by @bounds.
	// return transfer: full, nullable: false
	@(link_name = "gsk_linear_gradient_node_new")
	linear_gradient_node_new_c :: proc(bounds: ^graphene.Rect, start: ^graphene.Point, end: ^graphene.Point, color_stops: [^]ColorStop, n_color_stops: c.size_t) -> ^LinearGradientNode ---
	// Retrieves the color stops in the gradient.
	@(link_name = "gsk_linear_gradient_node_get_color_stops")
	linear_gradient_node_get_color_stops_c :: proc(node: ^LinearGradientNode, n_stops: ^c.size_t) -> [^]ColorStop ---
	// Retrieves the final point of the linear gradient.
	@(link_name = "gsk_linear_gradient_node_get_end")
	linear_gradient_node_get_end :: proc(node: ^LinearGradientNode) -> ^graphene.Point ---
	// Retrieves the number of color stops in the gradient.
	@(link_name = "gsk_linear_gradient_node_get_n_color_stops")
	linear_gradient_node_get_n_color_stops :: proc(node: ^LinearGradientNode) -> c.size_t ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_linear_gradient_node_get_snap")
	linear_gradient_node_get_snap :: proc(node: ^LinearGradientNode) -> RectSnap ---
	// Retrieves the initial point of the linear gradient.
	@(link_name = "gsk_linear_gradient_node_get_start")
	linear_gradient_node_get_start :: proc(node: ^LinearGradientNode) -> ^graphene.Point ---
	@(link_name = "gsk_mask_node_get_type")
	mask_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will mask a given node by another.
	//
	// The @mask_mode determines how the 'mask values' are derived from
	// the colors of the @mask. Applying the mask consists of multiplying
	// the 'mask value' with the alpha of the source.
	// return transfer: full, nullable: false
	@(link_name = "gsk_mask_node_new")
	mask_node_new :: proc(source: ^RenderNode, mask: ^RenderNode, mask_mode: MaskMode) -> ^MaskNode ---
	// Retrieves the mask `GskRenderNode` child of the @node.
	@(link_name = "gsk_mask_node_get_mask")
	mask_node_get_mask :: proc(node: ^MaskNode) -> ^RenderNode ---
	// Retrieves the mask mode used by @node.
	@(link_name = "gsk_mask_node_get_mask_mode")
	mask_node_get_mask_mode :: proc(node: ^MaskNode) -> MaskMode ---
	// Retrieves the source `GskRenderNode` child of the @node.
	@(link_name = "gsk_mask_node_get_source")
	mask_node_get_source :: proc(node: ^MaskNode) -> ^RenderNode ---
	@(link_name = "gsk_ngl_renderer_get_type")
	ngl_renderer_get_type :: proc() -> c.size_t ---
	// Same as gsk_gl_renderer_new().
	// return transfer: full, nullable: false
	@(link_name = "gsk_ngl_renderer_new")
	ngl_renderer_new :: proc() -> ^NglRenderer ---
	@(link_name = "gsk_opacity_node_get_type")
	opacity_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will drawn the @child with reduced
	// @opacity.
	// return transfer: full, nullable: false
	@(link_name = "gsk_opacity_node_new")
	opacity_node_new :: proc(child: ^RenderNode, opacity: c.float) -> ^OpacityNode ---
	// Gets the child node that is getting opacityed by the given @node.
	@(link_name = "gsk_opacity_node_get_child")
	opacity_node_get_child :: proc(node: ^OpacityNode) -> ^RenderNode ---
	// Gets the transparency factor for an opacity node.
	@(link_name = "gsk_opacity_node_get_opacity")
	opacity_node_get_opacity :: proc(node: ^OpacityNode) -> c.float ---
	@(link_name = "gsk_outset_shadow_node_get_type")
	outset_shadow_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will render an outset shadow
	// around the box given by @outline.
	// return transfer: full, nullable: false
	@(link_name = "gsk_outset_shadow_node_new")
	outset_shadow_node_new :: proc(outline: ^RoundedRect, color: ^gdk.RGBA, dx: c.float, dy: c.float, spread: c.float, blur_radius: c.float) -> ^OutsetShadowNode ---
	// Retrieves the blur radius of the shadow.
	@(link_name = "gsk_outset_shadow_node_get_blur_radius")
	outset_shadow_node_get_blur_radius :: proc(node: ^OutsetShadowNode) -> c.float ---
	// Retrieves the color of the outset shadow.
	//
	// The value returned by this function will not be correct
	// if the render node was created for a non-sRGB color.
	@(link_name = "gsk_outset_shadow_node_get_color")
	outset_shadow_node_get_color :: proc(node: ^OutsetShadowNode) -> ^gdk.RGBA ---
	// Retrieves the horizontal offset of the outset shadow.
	@(link_name = "gsk_outset_shadow_node_get_dx")
	outset_shadow_node_get_dx :: proc(node: ^OutsetShadowNode) -> c.float ---
	// Retrieves the vertical offset of the outset shadow.
	@(link_name = "gsk_outset_shadow_node_get_dy")
	outset_shadow_node_get_dy :: proc(node: ^OutsetShadowNode) -> c.float ---
	// Retrieves the outline rectangle of the outset shadow.
	@(link_name = "gsk_outset_shadow_node_get_outline")
	outset_shadow_node_get_outline :: proc(node: ^OutsetShadowNode) -> ^RoundedRect ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_outset_shadow_node_get_snap")
	outset_shadow_node_get_snap :: proc(node: ^OutsetShadowNode) -> RectSnap ---
	// Retrieves how much the shadow spreads outwards.
	@(link_name = "gsk_outset_shadow_node_get_spread")
	outset_shadow_node_get_spread :: proc(node: ^OutsetShadowNode) -> c.float ---
	@(link_name = "gsk_paste_node_get_type")
	paste_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will paste copied contents.
	// return transfer: full, nullable: false
	@(link_name = "gsk_paste_node_new")
	paste_node_new :: proc(bounds: ^graphene.Rect, depth: c.size_t) -> ^PasteNode ---
	// Retrieves the index of the copy that should be pasted.
	@(link_name = "gsk_paste_node_get_depth")
	paste_node_get_depth :: proc(node: ^PasteNode) -> c.size_t ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_paste_node_get_snap")
	paste_node_get_snap :: proc(node: ^PasteNode) -> RectSnap ---
	@(link_name = "gsk_radial_gradient_node_get_type")
	radial_gradient_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that draws a radial gradient.
	//
	// The radial gradient
	// starts around @center. The size of the gradient is dictated by @hradius
	// in horizontal orientation and by @vradius in vertical orientation.
	// return transfer: full, nullable: false
	@(link_name = "gsk_radial_gradient_node_new")
	radial_gradient_node_new_c :: proc(bounds: ^graphene.Rect, center: ^graphene.Point, hradius: c.float, vradius: c.float, start: c.float, end: c.float, color_stops: [^]ColorStop, n_color_stops: c.size_t) -> ^RadialGradientNode ---
	// Retrieves the center pointer for the gradient.
	@(link_name = "gsk_radial_gradient_node_get_center")
	radial_gradient_node_get_center :: proc(node: ^RadialGradientNode) -> ^graphene.Point ---
	// Retrieves the color stops in the gradient.
	@(link_name = "gsk_radial_gradient_node_get_color_stops")
	radial_gradient_node_get_color_stops_c :: proc(node: ^RadialGradientNode, n_stops: ^c.size_t) -> [^]ColorStop ---
	// Retrieves the end value for the gradient.
	@(link_name = "gsk_radial_gradient_node_get_end")
	radial_gradient_node_get_end :: proc(node: ^RadialGradientNode) -> c.float ---
	// Retrieves the horizontal radius for the gradient.
	@(link_name = "gsk_radial_gradient_node_get_hradius")
	radial_gradient_node_get_hradius :: proc(node: ^RadialGradientNode) -> c.float ---
	// Retrieves the number of color stops in the gradient.
	@(link_name = "gsk_radial_gradient_node_get_n_color_stops")
	radial_gradient_node_get_n_color_stops :: proc(node: ^RadialGradientNode) -> c.size_t ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_radial_gradient_node_get_snap")
	radial_gradient_node_get_snap :: proc(node: ^RadialGradientNode) -> RectSnap ---
	// Retrieves the start value for the gradient.
	@(link_name = "gsk_radial_gradient_node_get_start")
	radial_gradient_node_get_start :: proc(node: ^RadialGradientNode) -> c.float ---
	// Retrieves the vertical radius for the gradient.
	@(link_name = "gsk_radial_gradient_node_get_vradius")
	radial_gradient_node_get_vradius :: proc(node: ^RadialGradientNode) -> c.float ---
	@(link_name = "gsk_render_node_get_type")
	render_node_get_type :: proc() -> c.size_t ---
	// Draws the contents of a render node on a cairo context.
	//
	// Typically, you'll use this function to implement fallback rendering
	// of render nodes on an intermediate Cairo context, instead of using
	// the drawing context associated to a [class@Gdk.Surface]'s rendering buffer.
	//
	// For advanced nodes that cannot be supported using Cairo, in particular
	// for nodes doing 3D operations, this function may fail.
	@(link_name = "gsk_render_node_draw")
	render_node_draw :: proc(node: ^RenderNode, cr: ^cairo.Context) ---
	// Retrieves the boundaries of the @node.
	//
	// The node will not draw outside of its boundaries.
	@(link_name = "gsk_render_node_get_bounds")
	render_node_get_bounds_c :: proc(node: ^RenderNode, bounds: ^graphene.Rect) ---
	// Gets a list of all children nodes of the rendernode.
	//
	// Keep in mind that for various rendernodes, their children have different
	// semantics, like the mask vs the source of a mask node. If you care about
	// thse semantics, don't use this function, use the specific getters instead.
	// return transfer: none, nullable: true
	@(link_name = "gsk_render_node_get_children")
	render_node_get_children_c :: proc(self: ^RenderNode, n_children: ^c.size_t) -> [^]^RenderNode ---
	// Returns the type of the render node.
	@(link_name = "gsk_render_node_get_node_type")
	render_node_get_node_type :: proc(node: ^RenderNode) -> RenderNodeType ---
	// Gets an opaque rectangle inside the node that GTK can determine to
	// be fully opaque.
	//
	// There is no guarantee that this is indeed the largest opaque rectangle or
	// that regions outside the rectangle are not opaque. This function is a best
	// effort with that goal.
	//
	// The rectangle will be fully contained in the bounds of the node.
	@(link_name = "gsk_render_node_get_opaque_rect")
	render_node_get_opaque_rect_c :: proc(self: ^RenderNode, out_opaque: ^graphene.Rect) -> b32 ---
	// Acquires a reference on the given `GskRenderNode`.
	// return transfer: full, nullable: false
	@(link_name = "gsk_render_node_ref")
	render_node_ref :: proc(node: ^RenderNode) -> ^RenderNode ---
	// Serializes the @node for later deserialization via
	// gsk_render_node_deserialize(). No guarantees are made about the format
	// used other than that the same version of GTK will be able to deserialize
	// the result of a call to gsk_render_node_serialize() and
	// gsk_render_node_deserialize() will correctly reject files it cannot open
	// that were created with previous versions of GTK.
	//
	// The intended use of this functions is testing, benchmarking and debugging.
	// The format is not meant as a permanent storage format.
	// return transfer: full, nullable: false
	@(link_name = "gsk_render_node_serialize")
	render_node_serialize :: proc(node: ^RenderNode) -> ^glib.Bytes ---
	// Releases a reference on the given `GskRenderNode`.
	//
	// If the reference was the last, the resources associated to the @node are
	// freed.
	@(link_name = "gsk_render_node_unref")
	render_node_unref :: proc(node: ^RenderNode) ---
	// This function is equivalent to calling [method@Gsk.RenderNode.serialize]
	// followed by [func@GLib.file_set_contents].
	//
	// See those two functions for details on the arguments.
	//
	// It is mostly intended for use inside a debugger to quickly dump a render
	// node to a file for later inspection.
	@(link_name = "gsk_render_node_write_to_file")
	render_node_write_to_file_c :: proc(node: ^RenderNode, filename: cstring, error_: ^^glib.Error) -> b32 ---
	// Loads data previously created via [method@Gsk.RenderNode.serialize].
	//
	// For a discussion of the supported format, see that function.
	// return transfer: full, nullable: true
	@(link_name = "gsk_render_node_deserialize")
	render_node_deserialize :: proc(bytes: ^glib.Bytes, error_func: ParseErrorFunc, user_data: rawptr) -> ^RenderNode ---
	@(link_name = "gsk_renderer_get_type")
	renderer_get_type :: proc() -> c.size_t ---
	// Creates an appropriate `GskRenderer` instance for the given surface.
	//
	// If the `GSK_RENDERER` environment variable is set, GSK will
	// try that renderer first, before trying the backend-specific
	// default. The ultimate fallback is the cairo renderer.
	//
	// The renderer will be realized before it is returned.
	// return transfer: full, nullable: true
	@(link_name = "gsk_renderer_new_for_surface")
	renderer_new_for_surface :: proc(surface: ^gdk.Surface) -> ^Renderer ---
	// Retrieves the surface that the renderer is associated with.
	//
	// If the renderer has not been realized yet, `NULL` will be returned.
	// return transfer: none, nullable: true
	@(link_name = "gsk_renderer_get_surface")
	renderer_get_surface :: proc(renderer: ^Renderer) -> ^gdk.Surface ---
	// Checks whether the renderer is realized or not.
	@(link_name = "gsk_renderer_is_realized")
	renderer_is_realized :: proc(renderer: ^Renderer) -> b32 ---
	// Creates the resources needed by the renderer.
	//
	// Since GTK 4.6, the surface may be `NULL`, which allows using
	// renderers without having to create a surface. Since GTK 4.14,
	// it is recommended to use [method@Gsk.Renderer.realize_for_display]
	// for this case.
	//
	// Note that it is mandatory to call [method@Gsk.Renderer.unrealize]
	// before destroying the renderer.
	@(link_name = "gsk_renderer_realize")
	renderer_realize_c :: proc(renderer: ^Renderer, surface: ^gdk.Surface, error_: ^^glib.Error) -> b32 ---
	// Creates the resources needed by the renderer.
	//
	// Note that it is mandatory to call [method@Gsk.Renderer.unrealize]
	// before destroying the renderer.
	@(link_name = "gsk_renderer_realize_for_display")
	renderer_realize_for_display_c :: proc(renderer: ^Renderer, display: ^gdk.Display, error_: ^^glib.Error) -> b32 ---
	// Renders the scene graph, described by a tree of `GskRenderNode` instances
	// to the renderer's surface, ensuring that the given region gets redrawn.
	//
	// If the renderer has no associated surface, this function does nothing.
	//
	// Renderers must ensure that changes of the contents given by the @root
	// node as well as the area given by @region are redrawn. They are however
	// free to not redraw any pixel outside of @region if they can guarantee that
	// it didn't change.
	//
	// The renderer will acquire a reference on the `GskRenderNode` tree while
	// the rendering is in progress.
	@(link_name = "gsk_renderer_render")
	renderer_render :: proc(renderer: ^Renderer, root: ^RenderNode, region: ^cairo.Region) ---
	// Renders a scene graph, described by a tree of `GskRenderNode` instances,
	// to a texture.
	//
	// The renderer will acquire a reference on the `GskRenderNode` tree while
	// the rendering is in progress.
	//
	// If you want to apply any transformations to @root, you should put it into a
	// transform node and pass that node instead.
	// return transfer: full, nullable: false
	@(link_name = "gsk_renderer_render_texture")
	renderer_render_texture :: proc(renderer: ^Renderer, root: ^RenderNode, viewport: ^graphene.Rect) -> ^gdk.Texture ---
	// Releases all the resources created by [method@Gsk.Renderer.realize].
	@(link_name = "gsk_renderer_unrealize")
	renderer_unrealize :: proc(renderer: ^Renderer) ---
	@(link_name = "gsk_repeat_node_get_type")
	repeat_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will repeat the drawing of @child across
	// the given @bounds.
	// return transfer: full, nullable: false
	@(link_name = "gsk_repeat_node_new")
	repeat_node_new :: proc(bounds: ^graphene.Rect, child: ^RenderNode, child_bounds: ^graphene.Rect) -> ^RepeatNode ---
	// Retrieves the child of @node.
	@(link_name = "gsk_repeat_node_get_child")
	repeat_node_get_child :: proc(node: ^RepeatNode) -> ^RenderNode ---
	// Retrieves the bounding rectangle of the child of @node.
	@(link_name = "gsk_repeat_node_get_child_bounds")
	repeat_node_get_child_bounds :: proc(node: ^RepeatNode) -> ^graphene.Rect ---
	// Retrieves the snap value for the child's bounding
	// rectangle.
	@(link_name = "gsk_repeat_node_get_child_snap")
	repeat_node_get_child_snap :: proc(node: ^RepeatNode) -> RectSnap ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_repeat_node_get_snap")
	repeat_node_get_snap :: proc(node: ^RepeatNode) -> RectSnap ---
	@(link_name = "gsk_repeating_linear_gradient_node_get_type")
	repeating_linear_gradient_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will create a repeating linear gradient
	// from the given points and color stops, and render that into the area
	// given by @bounds.
	// return transfer: full, nullable: false
	@(link_name = "gsk_repeating_linear_gradient_node_new")
	repeating_linear_gradient_node_new_c :: proc(bounds: ^graphene.Rect, start: ^graphene.Point, end: ^graphene.Point, color_stops: [^]ColorStop, n_color_stops: c.size_t) -> ^RepeatingLinearGradientNode ---
	@(link_name = "gsk_repeating_radial_gradient_node_get_type")
	repeating_radial_gradient_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that draws a repeating radial gradient.
	//
	// The radial gradient starts around @center. The size of the gradient
	// is dictated by @hradius in horizontal orientation and by @vradius
	// in vertical orientation.
	// return transfer: full, nullable: false
	@(link_name = "gsk_repeating_radial_gradient_node_new")
	repeating_radial_gradient_node_new_c :: proc(bounds: ^graphene.Rect, center: ^graphene.Point, hradius: c.float, vradius: c.float, start: c.float, end: c.float, color_stops: [^]ColorStop, n_color_stops: c.size_t) -> ^RepeatingRadialGradientNode ---
	@(link_name = "gsk_rounded_clip_node_get_type")
	rounded_clip_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will clip the @child to the area
	// given by @clip.
	// return transfer: full, nullable: false
	@(link_name = "gsk_rounded_clip_node_new")
	rounded_clip_node_new :: proc(child: ^RenderNode, clip: ^RoundedRect) -> ^RoundedClipNode ---
	// Gets the child node that is getting clipped by the given @node.
	@(link_name = "gsk_rounded_clip_node_get_child")
	rounded_clip_node_get_child :: proc(node: ^RoundedClipNode) -> ^RenderNode ---
	// Retrieves the rounded rectangle used to clip the contents of the @node.
	@(link_name = "gsk_rounded_clip_node_get_clip")
	rounded_clip_node_get_clip :: proc(node: ^RoundedClipNode) -> ^RoundedRect ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_rounded_clip_node_get_snap")
	rounded_clip_node_get_snap :: proc(node: ^RoundedClipNode) -> RectSnap ---
	@(link_name = "gsk_shadow_node_get_type")
	shadow_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will draw a @child with the given
	// @shadows below it.
	// return transfer: full, nullable: false
	@(link_name = "gsk_shadow_node_new")
	shadow_node_new_c :: proc(child: ^RenderNode, shadows: [^]Shadow, n_shadows: c.size_t) -> ^ShadowNode ---
	// Retrieves the child `GskRenderNode` of the shadow @node.
	@(link_name = "gsk_shadow_node_get_child")
	shadow_node_get_child :: proc(node: ^ShadowNode) -> ^RenderNode ---
	// Retrieves the number of shadows in the @node.
	@(link_name = "gsk_shadow_node_get_n_shadows")
	shadow_node_get_n_shadows :: proc(node: ^ShadowNode) -> c.size_t ---
	// Retrieves the shadow data at the given index @i.
	@(link_name = "gsk_shadow_node_get_shadow")
	shadow_node_get_shadow :: proc(node: ^ShadowNode, i: c.size_t) -> ^Shadow ---
	@(link_name = "gsk_stroke_node_get_type")
	stroke_node_get_type :: proc() -> c.size_t ---
	// Creates a #GskRenderNode that will fill the outline generated by stroking
	// the given @path using the attributes defined in @stroke.
	//
	// The area is filled with @child.
	//
	// GSK aims to follow the SVG semantics for stroking paths.
	// E.g. zero-length contours will get round or square line
	// caps drawn, regardless whether they are closed or not.
	@(link_name = "gsk_stroke_node_new")
	stroke_node_new :: proc(child: ^RenderNode, path: ^Path, stroke: ^Stroke) -> ^StrokeNode ---
	// Gets the child node that is getting drawn by the given @node.
	@(link_name = "gsk_stroke_node_get_child")
	stroke_node_get_child :: proc(node: ^StrokeNode) -> ^RenderNode ---
	// Retrieves the path that will be stroked with the contents of
	// the @node.
	@(link_name = "gsk_stroke_node_get_path")
	stroke_node_get_path :: proc(node: ^StrokeNode) -> ^Path ---
	// Retrieves the stroke attributes used in this @node.
	@(link_name = "gsk_stroke_node_get_stroke")
	stroke_node_get_stroke :: proc(node: ^StrokeNode) -> ^Stroke ---
	@(link_name = "gsk_subsurface_node_get_type")
	subsurface_node_get_type :: proc() -> c.size_t ---
	// Gets the child node that is getting drawn by the given @node.
	@(link_name = "gsk_subsurface_node_get_child")
	subsurface_node_get_child :: proc(node: ^SubsurfaceNode) -> ^RenderNode ---
	@(link_name = "gsk_text_node_get_type")
	text_node_get_type :: proc() -> c.size_t ---
	// Creates a render node that renders the given glyphs.
	//
	// Note that @color may not be used if the font contains
	// color glyphs.
	// return transfer: full, nullable: true
	@(link_name = "gsk_text_node_new")
	text_node_new :: proc(font: ^pango.Font, glyphs: ^pango.GlyphString, color: ^gdk.RGBA, offset: ^graphene.Point) -> ^TextNode ---
	// Retrieves the color used by the text @node.
	//
	// The value returned by this function will not be correct
	// if the render node was created for a non-sRGB color.
	@(link_name = "gsk_text_node_get_color")
	text_node_get_color :: proc(node: ^TextNode) -> ^gdk.RGBA ---
	// Returns the font used by the text @node.
	@(link_name = "gsk_text_node_get_font")
	text_node_get_font :: proc(node: ^TextNode) -> ^pango.Font ---
	// Retrieves the glyph information in the @node.
	@(link_name = "gsk_text_node_get_glyphs")
	text_node_get_glyphs_c :: proc(node: ^TextNode, n_glyphs: ^c.uint) -> [^]pango.GlyphInfo ---
	// Retrieves the number of glyphs in the text node.
	@(link_name = "gsk_text_node_get_num_glyphs")
	text_node_get_num_glyphs :: proc(node: ^TextNode) -> c.uint ---
	// Retrieves the offset applied to the text.
	@(link_name = "gsk_text_node_get_offset")
	text_node_get_offset :: proc(node: ^TextNode) -> ^graphene.Point ---
	// Checks whether the text @node has color glyphs.
	@(link_name = "gsk_text_node_has_color_glyphs")
	text_node_has_color_glyphs :: proc(node: ^TextNode) -> b32 ---
	@(link_name = "gsk_texture_node_get_type")
	texture_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will render the given
	// @texture into the area given by @bounds.
	//
	// Note that GSK applies linear filtering when textures are
	// scaled and transformed. See [class@Gsk.TextureScaleNode]
	// for a way to influence filtering.
	// return transfer: full, nullable: false
	@(link_name = "gsk_texture_node_new")
	texture_node_new :: proc(texture: ^gdk.Texture, bounds: ^graphene.Rect) -> ^TextureNode ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_texture_node_get_snap")
	texture_node_get_snap :: proc(node: ^TextureNode) -> RectSnap ---
	// Retrieves the `GdkTexture` used when creating this `GskRenderNode`.
	@(link_name = "gsk_texture_node_get_texture")
	texture_node_get_texture :: proc(node: ^TextureNode) -> ^gdk.Texture ---
	@(link_name = "gsk_texture_scale_node_get_type")
	texture_scale_node_get_type :: proc() -> c.size_t ---
	// Creates a node that scales the texture to the size given by the
	// bounds using the filter and then places it at the bounds' position.
	//
	// Note that further scaling and other transformations which are
	// applied to the node will apply linear filtering to the resulting
	// texture, as usual.
	//
	// This node is intended for tight control over scaling applied
	// to a texture, such as in image editors and requires the
	// application to be aware of the whole render tree as further
	// transforms may be applied that conflict with the desired effect
	// of this node.
	// return transfer: full, nullable: false
	@(link_name = "gsk_texture_scale_node_new")
	texture_scale_node_new :: proc(texture: ^gdk.Texture, bounds: ^graphene.Rect, filter: ScalingFilter) -> ^TextureScaleNode ---
	// Retrieves the `GskScalingFilter` used when creating this `GskRenderNode`.
	@(link_name = "gsk_texture_scale_node_get_filter")
	texture_scale_node_get_filter :: proc(node: ^TextureScaleNode) -> ScalingFilter ---
	// Retrieves the snap value for this node
	@(link_name = "gsk_texture_scale_node_get_snap")
	texture_scale_node_get_snap :: proc(node: ^TextureScaleNode) -> RectSnap ---
	// Retrieves the `GdkTexture` used when creating this `GskRenderNode`.
	@(link_name = "gsk_texture_scale_node_get_texture")
	texture_scale_node_get_texture :: proc(node: ^TextureScaleNode) -> ^gdk.Texture ---
	@(link_name = "gsk_transform_node_get_type")
	transform_node_get_type :: proc() -> c.size_t ---
	// Creates a `GskRenderNode` that will transform the given @child
	// with the given @transform.
	// return transfer: full, nullable: false
	@(link_name = "gsk_transform_node_new")
	transform_node_new :: proc(child: ^RenderNode, transform: ^Transform) -> ^TransformNode ---
	// Gets the child node that is getting transformed by the given @node.
	@(link_name = "gsk_transform_node_get_child")
	transform_node_get_child :: proc(node: ^TransformNode) -> ^RenderNode ---
	// Retrieves the `GskTransform` used by the @node.
	@(link_name = "gsk_transform_node_get_transform")
	transform_node_get_transform :: proc(node: ^TransformNode) -> ^Transform ---
	@(link_name = "gsk_vulkan_renderer_get_type")
	vulkan_renderer_get_type :: proc() -> c.size_t ---
	// Creates a new Vulkan renderer.
	//
	// The Vulkan renderer is a renderer that uses the Vulkan library for
	// rendering.
	//
	// This renderer will fail to realize when GTK was not compiled with
	// Vulkan support.
	// return transfer: full, nullable: false
	@(link_name = "gsk_vulkan_renderer_new")
	vulkan_renderer_new :: proc() -> ^VulkanRenderer ---
}

transform_parse_vals :: proc(string_: cstring) -> (^Transform, bool) {
	out_out_transform: ^Transform
	res := transform_parse_c(string_, &out_out_transform)
	return out_out_transform, bool(res)
}
transform_parse :: proc {
	transform_parse_c,
	transform_parse_vals,
}
component_transfer_new_discrete_slice :: proc(values: []c.float) -> ^ComponentTransfer {
	return component_transfer_new_discrete_c(c.uint(len(values)), raw_data(values))
}
component_transfer_new_discrete :: proc {
	component_transfer_new_discrete_c,
	component_transfer_new_discrete_slice,
}
component_transfer_new_table_slice :: proc(values: []c.float) -> ^ComponentTransfer {
	return component_transfer_new_table_c(c.uint(len(values)), raw_data(values))
}
component_transfer_new_table :: proc {
	component_transfer_new_table_c,
	component_transfer_new_table_slice,
}
path_get_bounds_vals :: proc(self: ^Path) -> (graphene.Rect, bool) {
	out_bounds: graphene.Rect
	res := path_get_bounds_c(self, &out_bounds)
	return out_bounds, bool(res)
}
path_get_bounds :: proc {
	path_get_bounds_c,
	path_get_bounds_vals,
}
path_get_closest_point_vals :: proc(
	self: ^Path,
	point: ^graphene.Point,
	threshold: c.float,
) -> (
	PathPoint,
	c.float,
	bool,
) {
	out_result: PathPoint
	out_distance: c.float
	res := path_get_closest_point_c(self, point, threshold, &out_result, &out_distance)
	return out_result, out_distance, bool(res)
}
path_get_closest_point :: proc {
	path_get_closest_point_c,
	path_get_closest_point_vals,
}
path_get_end_point_vals :: proc(self: ^Path) -> (PathPoint, bool) {
	out_result: PathPoint
	res := path_get_end_point_c(self, &out_result)
	return out_result, bool(res)
}
path_get_end_point :: proc {
	path_get_end_point_c,
	path_get_end_point_vals,
}
path_get_start_point_vals :: proc(self: ^Path) -> (PathPoint, bool) {
	out_result: PathPoint
	res := path_get_start_point_c(self, &out_result)
	return out_result, bool(res)
}
path_get_start_point :: proc {
	path_get_start_point_c,
	path_get_start_point_vals,
}
path_get_stroke_bounds_vals :: proc(self: ^Path, stroke: ^Stroke) -> (graphene.Rect, bool) {
	out_bounds: graphene.Rect
	res := path_get_stroke_bounds_c(self, stroke, &out_bounds)
	return out_bounds, bool(res)
}
path_get_stroke_bounds :: proc {
	path_get_stroke_bounds_c,
	path_get_stroke_bounds_vals,
}
path_get_tight_bounds_vals :: proc(self: ^Path) -> (graphene.Rect, bool) {
	out_bounds: graphene.Rect
	res := path_get_tight_bounds_c(self, &out_bounds)
	return out_bounds, bool(res)
}
path_get_tight_bounds :: proc {
	path_get_tight_bounds_c,
	path_get_tight_bounds_vals,
}
path_measure_get_point_vals :: proc(self: ^PathMeasure, distance: c.float) -> (PathPoint, bool) {
	out_result: PathPoint
	res := path_measure_get_point_c(self, distance, &out_result)
	return out_result, bool(res)
}
path_measure_get_point :: proc {
	path_measure_get_point_c,
	path_measure_get_point_vals,
}
path_point_get_curvature_vals :: proc(
	point: ^PathPoint,
	path: ^Path,
	direction: PathDirection,
) -> (
	c.float,
	graphene.Point,
) {
	out_center: graphene.Point
	res := path_point_get_curvature_c(point, path, direction, &out_center)
	return res, out_center
}
path_point_get_curvature :: proc {
	path_point_get_curvature_c,
	path_point_get_curvature_vals,
}
path_point_get_position_vals :: proc(point: ^PathPoint, path: ^Path) -> graphene.Point {
	out_position: graphene.Point
	path_point_get_position_c(point, path, &out_position)
	return out_position
}
path_point_get_position :: proc {
	path_point_get_position_c,
	path_point_get_position_vals,
}
path_point_get_tangent_vals :: proc(
	point: ^PathPoint,
	path: ^Path,
	direction: PathDirection,
) -> graphene.Vec2 {
	out_tangent: graphene.Vec2
	path_point_get_tangent_c(point, path, direction, &out_tangent)
	return out_tangent
}
path_point_get_tangent :: proc {
	path_point_get_tangent_c,
	path_point_get_tangent_vals,
}
stroke_get_dash_out_slice :: proc(self: ^Stroke) -> []c.float {
	out_len: c.size_t
	ptr := stroke_get_dash_c(self, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
stroke_get_dash :: proc {
	stroke_get_dash_c,
	stroke_get_dash_out_slice,
}
stroke_set_dash_slice :: proc(self: ^Stroke, dash: []c.float) {
	stroke_set_dash_c(self, raw_data(dash), c.size_t(len(dash)))
}
stroke_set_dash :: proc {
	stroke_set_dash_c,
	stroke_set_dash_slice,
}
transform_to_2d_vals :: proc(
	self: ^Transform,
) -> (
	c.float,
	c.float,
	c.float,
	c.float,
	c.float,
	c.float,
) {
	out_out_xx: c.float
	out_out_yx: c.float
	out_out_xy: c.float
	out_out_yy: c.float
	out_out_dx: c.float
	out_out_dy: c.float
	transform_to_2d_c(
		self,
		&out_out_xx,
		&out_out_yx,
		&out_out_xy,
		&out_out_yy,
		&out_out_dx,
		&out_out_dy,
	)
	return out_out_xx, out_out_yx, out_out_xy, out_out_yy, out_out_dx, out_out_dy
}
transform_to_2d :: proc {
	transform_to_2d_c,
	transform_to_2d_vals,
}
transform_to_2d_components_vals :: proc(
	self: ^Transform,
) -> (
	c.float,
	c.float,
	c.float,
	c.float,
	c.float,
	c.float,
	c.float,
) {
	out_out_skew_x: c.float
	out_out_skew_y: c.float
	out_out_scale_x: c.float
	out_out_scale_y: c.float
	out_out_angle: c.float
	out_out_dx: c.float
	out_out_dy: c.float
	transform_to_2d_components_c(
		self,
		&out_out_skew_x,
		&out_out_skew_y,
		&out_out_scale_x,
		&out_out_scale_y,
		&out_out_angle,
		&out_out_dx,
		&out_out_dy,
	)
	return out_out_skew_x,
		out_out_skew_y,
		out_out_scale_x,
		out_out_scale_y,
		out_out_angle,
		out_out_dx,
		out_out_dy
}
transform_to_2d_components :: proc {
	transform_to_2d_components_c,
	transform_to_2d_components_vals,
}
transform_to_affine_vals :: proc(self: ^Transform) -> (c.float, c.float, c.float, c.float) {
	out_out_scale_x: c.float
	out_out_scale_y: c.float
	out_out_dx: c.float
	out_out_dy: c.float
	transform_to_affine_c(self, &out_out_scale_x, &out_out_scale_y, &out_out_dx, &out_out_dy)
	return out_out_scale_x, out_out_scale_y, out_out_dx, out_out_dy
}
transform_to_affine :: proc {
	transform_to_affine_c,
	transform_to_affine_vals,
}
transform_to_matrix_vals :: proc(self: ^Transform) -> graphene.Matrix {
	out_out_matrix: graphene.Matrix
	transform_to_matrix_c(self, &out_out_matrix)
	return out_out_matrix
}
transform_to_matrix :: proc {
	transform_to_matrix_c,
	transform_to_matrix_vals,
}
transform_to_translate_vals :: proc(self: ^Transform) -> (c.float, c.float) {
	out_out_dx: c.float
	out_out_dy: c.float
	transform_to_translate_c(self, &out_out_dx, &out_out_dy)
	return out_out_dx, out_out_dy
}
transform_to_translate :: proc {
	transform_to_translate_c,
	transform_to_translate_vals,
}
transform_transform_bounds_vals :: proc(self: ^Transform, rect: ^graphene.Rect) -> graphene.Rect {
	out_out_rect: graphene.Rect
	transform_transform_bounds_c(self, rect, &out_out_rect)
	return out_out_rect
}
transform_transform_bounds :: proc {
	transform_transform_bounds_c,
	transform_transform_bounds_vals,
}
transform_transform_point_vals :: proc(
	self: ^Transform,
	point: ^graphene.Point,
) -> graphene.Point {
	out_out_point: graphene.Point
	transform_transform_point_c(self, point, &out_out_point)
	return out_out_point
}
transform_transform_point :: proc {
	transform_transform_point_c,
	transform_transform_point_vals,
}
conic_gradient_node_new_slice :: proc(
	bounds: ^graphene.Rect,
	center: ^graphene.Point,
	rotation: c.float,
	color_stops: []ColorStop,
) -> ^ConicGradientNode {
	return conic_gradient_node_new_c(
		bounds,
		center,
		rotation,
		raw_data(color_stops),
		c.size_t(len(color_stops)),
	)
}
conic_gradient_node_new :: proc {
	conic_gradient_node_new_c,
	conic_gradient_node_new_slice,
}
conic_gradient_node_get_color_stops_out_slice :: proc(node: ^ConicGradientNode) -> []ColorStop {
	out_len: c.size_t
	ptr := conic_gradient_node_get_color_stops_c(node, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
conic_gradient_node_get_color_stops :: proc {
	conic_gradient_node_get_color_stops_c,
	conic_gradient_node_get_color_stops_out_slice,
}
container_node_new_slice :: proc(children: []^RenderNode) -> ^ContainerNode {
	return container_node_new_c(raw_data(children), c.uint(len(children)))
}
container_node_new :: proc {
	container_node_new_c,
	container_node_new_slice,
}
gl_shader_compile_err :: proc(shader: ^GLShader, renderer: ^Renderer) -> (b32, ^glib.Error) {
	err: ^glib.Error
	res := gl_shader_compile_c(shader, renderer, &err)
	return res, err
}
gl_shader_compile :: proc {
	gl_shader_compile_c,
	gl_shader_compile_err,
}
gl_shader_node_new_slice :: proc(
	shader: ^GLShader,
	bounds: ^graphene.Rect,
	args: ^glib.Bytes,
	children: []^RenderNode,
) -> ^GLShaderNode {
	return gl_shader_node_new_c(shader, bounds, args, raw_data(children), c.uint(len(children)))
}
gl_shader_node_new :: proc {
	gl_shader_node_new_c,
	gl_shader_node_new_slice,
}
linear_gradient_node_new_slice :: proc(
	bounds: ^graphene.Rect,
	start: ^graphene.Point,
	end: ^graphene.Point,
	color_stops: []ColorStop,
) -> ^LinearGradientNode {
	return linear_gradient_node_new_c(
		bounds,
		start,
		end,
		raw_data(color_stops),
		c.size_t(len(color_stops)),
	)
}
linear_gradient_node_new :: proc {
	linear_gradient_node_new_c,
	linear_gradient_node_new_slice,
}
linear_gradient_node_get_color_stops_out_slice :: proc(node: ^LinearGradientNode) -> []ColorStop {
	out_len: c.size_t
	ptr := linear_gradient_node_get_color_stops_c(node, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
linear_gradient_node_get_color_stops :: proc {
	linear_gradient_node_get_color_stops_c,
	linear_gradient_node_get_color_stops_out_slice,
}
radial_gradient_node_new_slice :: proc(
	bounds: ^graphene.Rect,
	center: ^graphene.Point,
	hradius: c.float,
	vradius: c.float,
	start: c.float,
	end: c.float,
	color_stops: []ColorStop,
) -> ^RadialGradientNode {
	return radial_gradient_node_new_c(
		bounds,
		center,
		hradius,
		vradius,
		start,
		end,
		raw_data(color_stops),
		c.size_t(len(color_stops)),
	)
}
radial_gradient_node_new :: proc {
	radial_gradient_node_new_c,
	radial_gradient_node_new_slice,
}
radial_gradient_node_get_color_stops_out_slice :: proc(node: ^RadialGradientNode) -> []ColorStop {
	out_len: c.size_t
	ptr := radial_gradient_node_get_color_stops_c(node, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
radial_gradient_node_get_color_stops :: proc {
	radial_gradient_node_get_color_stops_c,
	radial_gradient_node_get_color_stops_out_slice,
}
render_node_get_bounds_vals :: proc(node: ^RenderNode) -> graphene.Rect {
	out_bounds: graphene.Rect
	render_node_get_bounds_c(node, &out_bounds)
	return out_bounds
}
render_node_get_bounds :: proc {
	render_node_get_bounds_c,
	render_node_get_bounds_vals,
}
render_node_get_children_out_slice :: proc(self: ^RenderNode) -> []^RenderNode {
	out_len: c.size_t
	ptr := render_node_get_children_c(self, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
render_node_get_children :: proc {
	render_node_get_children_c,
	render_node_get_children_out_slice,
}
render_node_get_opaque_rect_vals :: proc(self: ^RenderNode) -> (graphene.Rect, bool) {
	out_out_opaque: graphene.Rect
	res := render_node_get_opaque_rect_c(self, &out_out_opaque)
	return out_out_opaque, bool(res)
}
render_node_get_opaque_rect :: proc {
	render_node_get_opaque_rect_c,
	render_node_get_opaque_rect_vals,
}
render_node_write_to_file_err :: proc(node: ^RenderNode, filename: cstring) -> (b32, ^glib.Error) {
	err: ^glib.Error
	res := render_node_write_to_file_c(node, filename, &err)
	return res, err
}
render_node_write_to_file :: proc {
	render_node_write_to_file_c,
	render_node_write_to_file_err,
}
renderer_realize_err :: proc(renderer: ^Renderer, surface: ^gdk.Surface) -> (b32, ^glib.Error) {
	err: ^glib.Error
	res := renderer_realize_c(renderer, surface, &err)
	return res, err
}
renderer_realize :: proc {
	renderer_realize_c,
	renderer_realize_err,
}
renderer_realize_for_display_err :: proc(
	renderer: ^Renderer,
	display: ^gdk.Display,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := renderer_realize_for_display_c(renderer, display, &err)
	return res, err
}
renderer_realize_for_display :: proc {
	renderer_realize_for_display_c,
	renderer_realize_for_display_err,
}
repeating_linear_gradient_node_new_slice :: proc(
	bounds: ^graphene.Rect,
	start: ^graphene.Point,
	end: ^graphene.Point,
	color_stops: []ColorStop,
) -> ^RepeatingLinearGradientNode {
	return repeating_linear_gradient_node_new_c(
		bounds,
		start,
		end,
		raw_data(color_stops),
		c.size_t(len(color_stops)),
	)
}
repeating_linear_gradient_node_new :: proc {
	repeating_linear_gradient_node_new_c,
	repeating_linear_gradient_node_new_slice,
}
repeating_radial_gradient_node_new_slice :: proc(
	bounds: ^graphene.Rect,
	center: ^graphene.Point,
	hradius: c.float,
	vradius: c.float,
	start: c.float,
	end: c.float,
	color_stops: []ColorStop,
) -> ^RepeatingRadialGradientNode {
	return repeating_radial_gradient_node_new_c(
		bounds,
		center,
		hradius,
		vradius,
		start,
		end,
		raw_data(color_stops),
		c.size_t(len(color_stops)),
	)
}
repeating_radial_gradient_node_new :: proc {
	repeating_radial_gradient_node_new_c,
	repeating_radial_gradient_node_new_slice,
}
shadow_node_new_slice :: proc(child: ^RenderNode, shadows: []Shadow) -> ^ShadowNode {
	return shadow_node_new_c(child, raw_data(shadows), c.size_t(len(shadows)))
}
shadow_node_new :: proc {
	shadow_node_new_c,
	shadow_node_new_slice,
}
text_node_get_glyphs_out_slice :: proc(node: ^TextNode) -> []pango.GlyphInfo {
	out_len: c.uint
	ptr := text_node_get_glyphs_c(node, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
text_node_get_glyphs :: proc {
	text_node_get_glyphs_c,
	text_node_get_glyphs_out_slice,
}

PROP_GLSHADER_RESOURCE :: "resource"
PROP_GLSHADER_SOURCE :: "source"
PROP_RENDERER_REALIZED :: "realized"
PROP_RENDERER_SURFACE :: "surface"
as_blend_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^BlendNode {return gobject.type_cast(BlendNode, instance, blend_node_get_type)}
as_blur_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^BlurNode {return gobject.type_cast(BlurNode, instance, blur_node_get_type)}
as_border_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^BorderNode {return gobject.type_cast(BorderNode, instance, border_node_get_type)}
as_broadway_renderer :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^BroadwayRenderer {return gobject.type_cast(
		BroadwayRenderer,
		instance,
		broadway_renderer_get_type,
	)}
as_cairo_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^CairoNode {return gobject.type_cast(CairoNode, instance, cairo_node_get_type)}
as_cairo_renderer :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^CairoRenderer {return gobject.type_cast(CairoRenderer, instance, cairo_renderer_get_type)}
as_clip_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ClipNode {return gobject.type_cast(ClipNode, instance, clip_node_get_type)}
as_color_matrix_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ColorMatrixNode {return gobject.type_cast(
		ColorMatrixNode,
		instance,
		color_matrix_node_get_type,
	)}
as_color_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ColorNode {return gobject.type_cast(ColorNode, instance, color_node_get_type)}
as_component_transfer_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ComponentTransferNode {return gobject.type_cast(
		ComponentTransferNode,
		instance,
		component_transfer_node_get_type,
	)}
as_composite_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^CompositeNode {return gobject.type_cast(CompositeNode, instance, composite_node_get_type)}
as_conic_gradient_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ConicGradientNode {return gobject.type_cast(
		ConicGradientNode,
		instance,
		conic_gradient_node_get_type,
	)}
as_container_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ContainerNode {return gobject.type_cast(ContainerNode, instance, container_node_get_type)}
as_copy_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^CopyNode {return gobject.type_cast(CopyNode, instance, copy_node_get_type)}
as_cross_fade_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^CrossFadeNode {return gobject.type_cast(CrossFadeNode, instance, cross_fade_node_get_type)}
as_debug_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DebugNode {return gobject.type_cast(DebugNode, instance, debug_node_get_type)}
as_fill_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^FillNode {return gobject.type_cast(FillNode, instance, fill_node_get_type)}
as_gl_renderer :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^GLRenderer {return gobject.type_cast(GLRenderer, instance, gl_renderer_get_type)}
as_gl_shader :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^GLShader {return gobject.type_cast(GLShader, instance, gl_shader_get_type)}
as_gl_shader_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^GLShaderNode {return gobject.type_cast(GLShaderNode, instance, gl_shader_node_get_type)}
as_inset_shadow_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^InsetShadowNode {return gobject.type_cast(
		InsetShadowNode,
		instance,
		inset_shadow_node_get_type,
	)}
as_isolation_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^IsolationNode {return gobject.type_cast(IsolationNode, instance, isolation_node_get_type)}
as_linear_gradient_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^LinearGradientNode {return gobject.type_cast(
		LinearGradientNode,
		instance,
		linear_gradient_node_get_type,
	)}
as_mask_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^MaskNode {return gobject.type_cast(MaskNode, instance, mask_node_get_type)}
as_ngl_renderer :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^NglRenderer {return gobject.type_cast(NglRenderer, instance, ngl_renderer_get_type)}
as_opacity_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^OpacityNode {return gobject.type_cast(OpacityNode, instance, opacity_node_get_type)}
as_outset_shadow_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^OutsetShadowNode {return gobject.type_cast(
		OutsetShadowNode,
		instance,
		outset_shadow_node_get_type,
	)}
as_paste_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PasteNode {return gobject.type_cast(PasteNode, instance, paste_node_get_type)}
as_radial_gradient_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^RadialGradientNode {return gobject.type_cast(
		RadialGradientNode,
		instance,
		radial_gradient_node_get_type,
	)}
as_render_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^RenderNode {return gobject.type_cast(RenderNode, instance, render_node_get_type)}
as_renderer :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Renderer {return gobject.type_cast(Renderer, instance, renderer_get_type)}
as_repeat_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^RepeatNode {return gobject.type_cast(RepeatNode, instance, repeat_node_get_type)}
as_repeating_linear_gradient_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^RepeatingLinearGradientNode {return gobject.type_cast(
		RepeatingLinearGradientNode,
		instance,
		repeating_linear_gradient_node_get_type,
	)}
as_repeating_radial_gradient_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^RepeatingRadialGradientNode {return gobject.type_cast(
		RepeatingRadialGradientNode,
		instance,
		repeating_radial_gradient_node_get_type,
	)}
as_rounded_clip_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^RoundedClipNode {return gobject.type_cast(
		RoundedClipNode,
		instance,
		rounded_clip_node_get_type,
	)}
as_shadow_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ShadowNode {return gobject.type_cast(ShadowNode, instance, shadow_node_get_type)}
as_stroke_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^StrokeNode {return gobject.type_cast(StrokeNode, instance, stroke_node_get_type)}
as_subsurface_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^SubsurfaceNode {return gobject.type_cast(SubsurfaceNode, instance, subsurface_node_get_type)}
as_text_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TextNode {return gobject.type_cast(TextNode, instance, text_node_get_type)}
as_texture_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TextureNode {return gobject.type_cast(TextureNode, instance, texture_node_get_type)}
as_texture_scale_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TextureScaleNode {return gobject.type_cast(
		TextureScaleNode,
		instance,
		texture_scale_node_get_type,
	)}
as_transform_node :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TransformNode {return gobject.type_cast(TransformNode, instance, transform_node_get_type)}
as_vulkan_renderer :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^VulkanRenderer {return gobject.type_cast(VulkanRenderer, instance, vulkan_renderer_get_type)}
