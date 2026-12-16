package graphene

import "core:c"

// Specify the order of the rotations on each axis.
//
// The %GRAPHENE_EULER_ORDER_DEFAULT value is special, and is used
// as an alias for one of the other orders.
EulerOrder :: enum c.int {
	// Rotate in the default order; the
	//   default order is one of the following enumeration values
	DEFAULT = -1,
	// Rotate in the X, Y, and Z order. Deprecated in
	//   Graphene 1.10, it's an alias for %GRAPHENE_EULER_ORDER_SXYZ
	XYZ     = 0,
	// Rotate in the Y, Z, and X order. Deprecated in
	//   Graphene 1.10, it's an alias for %GRAPHENE_EULER_ORDER_SYZX
	YZX     = 1,
	// Rotate in the Z, X, and Y order. Deprecated in
	//   Graphene 1.10, it's an alias for %GRAPHENE_EULER_ORDER_SZXY
	ZXY     = 2,
	// Rotate in the X, Z, and Y order. Deprecated in
	//   Graphene 1.10, it's an alias for %GRAPHENE_EULER_ORDER_SXZY
	XZY     = 3,
	// Rotate in the Y, X, and Z order. Deprecated in
	//   Graphene 1.10, it's an alias for %GRAPHENE_EULER_ORDER_SYXZ
	YXZ     = 4,
	// Rotate in the Z, Y, and X order. Deprecated in
	//   Graphene 1.10, it's an alias for %GRAPHENE_EULER_ORDER_SZYX
	ZYX     = 5,
	// Defines a static rotation along the X, Y, and Z axes (Since: 1.10)
	SXYZ    = 6,
	// Defines a static rotation along the X, Y, and X axes (Since: 1.10)
	SXYX    = 7,
	// Defines a static rotation along the X, Z, and Y axes (Since: 1.10)
	SXZY    = 8,
	// Defines a static rotation along the X, Z, and X axes (Since: 1.10)
	SXZX    = 9,
	// Defines a static rotation along the Y, Z, and X axes (Since: 1.10)
	SYZX    = 10,
	// Defines a static rotation along the Y, Z, and Y axes (Since: 1.10)
	SYZY    = 11,
	// Defines a static rotation along the Y, X, and Z axes (Since: 1.10)
	SYXZ    = 12,
	// Defines a static rotation along the Y, X, and Y axes (Since: 1.10)
	SYXY    = 13,
	// Defines a static rotation along the Z, X, and Y axes (Since: 1.10)
	SZXY    = 14,
	// Defines a static rotation along the Z, X, and Z axes (Since: 1.10)
	SZXZ    = 15,
	// Defines a static rotation along the Z, Y, and X axes (Since: 1.10)
	SZYX    = 16,
	// Defines a static rotation along the Z, Y, and Z axes (Since: 1.10)
	SZYZ    = 17,
	// Defines a relative rotation along the Z, Y, and X axes (Since: 1.10)
	RZYX    = 18,
	// Defines a relative rotation along the X, Y, and X axes (Since: 1.10)
	RXYX    = 19,
	// Defines a relative rotation along the Y, Z, and X axes (Since: 1.10)
	RYZX    = 20,
	// Defines a relative rotation along the X, Z, and X axes (Since: 1.10)
	RXZX    = 21,
	// Defines a relative rotation along the X, Z, and Y axes (Since: 1.10)
	RXZY    = 22,
	// Defines a relative rotation along the Y, Z, and Y axes (Since: 1.10)
	RYZY    = 23,
	// Defines a relative rotation along the Z, X, and Y axes (Since: 1.10)
	RZXY    = 24,
	// Defines a relative rotation along the Y, X, and Y axes (Since: 1.10)
	RYXY    = 25,
	// Defines a relative rotation along the Y, X, and Z axes (Since: 1.10)
	RYXZ    = 26,
	// Defines a relative rotation along the Z, X, and Z axes (Since: 1.10)
	RZXZ    = 27,
	// Defines a relative rotation along the X, Y, and Z axes (Since: 1.10)
	RXYZ    = 28,
	// Defines a relative rotation along the Z, Y, and Z axes (Since: 1.10)
	RZYZ    = 29,
}

// The type of intersection.
RayIntersectionKind :: enum c.int {
	// No intersection
	NONE  = 0,
	// The ray is entering the intersected
	//   object
	ENTER = 1,
	// The ray is leaving the intersected
	//   object
	LEAVE = 2,
}

// A 3D box, described as the volume between a minimum and
// a maximum vertices.
Box :: struct {
	min_: Vec3,
	max_: Vec3,
}

// Describe a rotation using Euler angles.
//
// The contents of the #graphene_euler_t structure are private
// and should never be accessed directly.
Euler :: struct {
	angles: Vec3,
	order:  EulerOrder,
}

// A 3D volume delimited by 2D clip planes.
//
// The contents of the `graphene_frustum_t` are private, and should not be
// modified directly.
Frustum :: struct {
	planes: [6]Plane,
}

// A structure capable of holding a 4x4 matrix.
//
// The contents of the #graphene_matrix_t structure are private and
// should never be accessed directly.
Matrix :: struct {
	value: Simd4X4F,
}

// A 2D plane that extends infinitely in a 3D volume.
//
// The contents of the `graphene_plane_t` are private, and should not be
// modified directly.
Plane :: struct {
	normal:   Vec3,
	constant: c.float,
}

// A point with two coordinates.
Point :: struct {
	// the X coordinate of the point
	x: c.float,
	// the Y coordinate of the point
	y: c.float,
}

// A point with three components: X, Y, and Z.
Point3D :: struct {
	// the X coordinate
	x: c.float,
	// the Y coordinate
	y: c.float,
	// the Z coordinate
	z: c.float,
}

// A 4 vertex quadrilateral, as represented by four #graphene_point_t.
//
// The contents of a #graphene_quad_t are private and should never be
// accessed directly.
Quad :: struct {
	points: [4]Point,
}

// A quaternion.
//
// The contents of the #graphene_quaternion_t structure are private
// and should never be accessed directly.
Quaternion :: struct {
	x: c.float,
	y: c.float,
	z: c.float,
	w: c.float,
}

// A ray emitted from an origin in a given direction.
//
// The contents of the `graphene_ray_t` structure are private, and should not
// be modified directly.
Ray :: struct {
	origin:    Vec3,
	direction: Vec3,
}

// The location and size of a rectangle region.
//
// The width and height of a #graphene_rect_t can be negative; for instance,
// a #graphene_rect_t with an origin of [ 0, 0 ] and a size of [ 10, 10 ] is
// equivalent to a #graphene_rect_t with an origin of [ 10, 10 ] and a size
// of [ -10, -10 ].
//
// Application code can normalize rectangles using graphene_rect_normalize();
// this function will ensure that the width and height of a rectangle are
// positive values. All functions taking a #graphene_rect_t as an argument
// will internally operate on a normalized copy; all functions returning a
// #graphene_rect_t will always return a normalized rectangle.
Rect :: struct {
	// the coordinates of the origin of the rectangle
	origin: Point,
	// the size of the rectangle
	size:   Size,
}

Simd4F :: struct #align (16) {
	x: c.float,
	y: c.float,
	z: c.float,
	w: c.float,
}

Simd4X4F :: struct {
	x: Simd4F,
	y: Simd4F,
	z: Simd4F,
	w: Simd4F,
}

// A size.
Size :: struct {
	// the width
	width:  c.float,
	// the height
	height: c.float,
}

// A sphere, represented by its center and radius.
Sphere :: struct {
	center: Vec3,
	radius: c.float,
}

// A triangle.
Triangle :: struct {
	a:  Vec3,
	b:  Vec3,
	c_: Vec3,
}

// A structure capable of holding a vector with two dimensions, x and y.
//
// The contents of the #graphene_vec2_t structure are private and should
// never be accessed directly.
Vec2 :: struct {
	value: Simd4F,
}

// A structure capable of holding a vector with three dimensions: x, y, and z.
//
// The contents of the #graphene_vec3_t structure are private and should
// never be accessed directly.
Vec3 :: struct {
	value: Simd4F,
}

// A structure capable of holding a vector with four dimensions: x, y, z, and w.
//
// The contents of the #graphene_vec4_t structure are private and should
// never be accessed directly.
Vec4 :: struct {
	value: Simd4F,
}

PI :: 3.141593
PI_2 :: 1.570796
// Evaluates to the number of components of a #graphene_vec2_t.
//
// This symbol is useful when declaring a C array of floating
// point values to be used with graphene_vec2_init_from_float() and
// graphene_vec2_to_float(), e.g.
//
// |[
//   float v[GRAPHENE_VEC2_LEN];
//
//   // vec is defined elsewhere
//   graphene_vec2_to_float (&vec, v);
//
//   for (int i = 0; i < GRAPHENE_VEC2_LEN; i++)
//     fprintf (stdout, "component %d: %g\n", i, v[i]);
// ]|
VEC2_LEN :: 2
// Evaluates to the number of components of a #graphene_vec3_t.
//
// This symbol is useful when declaring a C array of floating
// point values to be used with graphene_vec3_init_from_float() and
// graphene_vec3_to_float(), e.g.
//
// |[
//   float v[GRAPHENE_VEC3_LEN];
//
//   // vec is defined elsewhere
//   graphene_vec3_to_float (&vec, v);
//
//   for (int i = 0; i < GRAPHENE_VEC2_LEN; i++)
//     fprintf (stdout, "component %d: %g\n", i, v[i]);
// ]|
VEC3_LEN :: 3
// Evaluates to the number of components of a #graphene_vec4_t.
//
// This symbol is useful when declaring a C array of floating
// point values to be used with graphene_vec4_init_from_float() and
// graphene_vec4_to_float(), e.g.
//
// |[
//   float v[GRAPHENE_VEC4_LEN];
//
//   // vec is defined elsewhere
//   graphene_vec4_to_float (&vec, v);
//
//   for (int i = 0; i < GRAPHENE_VEC4_LEN; i++)
//     fprintf (stdout, "component %d: %g\n", i, v[i]);
// ]|
VEC4_LEN :: 4

foreign import lib "system:graphene-1.0"

foreign lib {
	// A degenerate #graphene_box_t that can only be expanded.
	//
	// The returned value is owned by Graphene and should not be modified or freed.
	@(link_name = "graphene_box_empty")
	box_empty :: proc() -> ^Box ---
	// A degenerate #graphene_box_t that cannot be expanded.
	//
	// The returned value is owned by Graphene and should not be modified or freed.
	@(link_name = "graphene_box_infinite")
	box_infinite :: proc() -> ^Box ---
	// A #graphene_box_t with the minimum vertex set at (-1, -1, -1) and the
	// maximum vertex set at (0, 0, 0).
	//
	// The returned value is owned by Graphene and should not be modified or freed.
	@(link_name = "graphene_box_minus_one")
	box_minus_one :: proc() -> ^Box ---
	// A #graphene_box_t with the minimum vertex set at (0, 0, 0) and the
	// maximum vertex set at (1, 1, 1).
	//
	// The returned value is owned by Graphene and should not be modified or freed.
	@(link_name = "graphene_box_one")
	box_one :: proc() -> ^Box ---
	// A #graphene_box_t with the minimum vertex set at (-1, -1, -1) and the
	// maximum vertex set at (1, 1, 1).
	//
	// The returned value is owned by Graphene and should not be modified or freed.
	@(link_name = "graphene_box_one_minus_one")
	box_one_minus_one :: proc() -> ^Box ---
	// A #graphene_box_t with both the minimum and maximum vertices set at (0, 0, 0).
	//
	// The returned value is owned by Graphene and should not be modified or freed.
	@(link_name = "graphene_box_zero")
	box_zero :: proc() -> ^Box ---
	// Retrieves a constant point with all three coordinates set to 0.
	@(link_name = "graphene_point3d_zero")
	point3d_zero :: proc() -> ^Point3D ---
	// Returns a point fixed at (0, 0).
	@(link_name = "graphene_point_zero")
	point_zero :: proc() -> ^Point ---
	// Allocates a new #graphene_rect_t.
	//
	// The contents of the returned rectangle are undefined.
	// return transfer: full, nullable: false
	@(link_name = "graphene_rect_alloc")
	rect_alloc :: proc() -> ^Rect ---
	// Returns a degenerate rectangle with origin fixed at (0, 0) and
	// a size of 0, 0.
	@(link_name = "graphene_rect_zero")
	rect_zero :: proc() -> ^Rect ---
	// A constant pointer to a zero #graphene_size_t, useful for
	// equality checks and interpolations.
	@(link_name = "graphene_size_zero")
	size_zero :: proc() -> ^Size ---
	// Retrieves a constant vector with (1, 1) components.
	@(link_name = "graphene_vec2_one")
	vec2_one :: proc() -> ^Vec2 ---
	// Retrieves a constant vector with (1, 0) components.
	@(link_name = "graphene_vec2_x_axis")
	vec2_x_axis :: proc() -> ^Vec2 ---
	// Retrieves a constant vector with (0, 1) components.
	@(link_name = "graphene_vec2_y_axis")
	vec2_y_axis :: proc() -> ^Vec2 ---
	// Retrieves a constant vector with (0, 0) components.
	@(link_name = "graphene_vec2_zero")
	vec2_zero :: proc() -> ^Vec2 ---
	// Provides a constant pointer to a vector with three components,
	// all sets to 1.
	@(link_name = "graphene_vec3_one")
	vec3_one :: proc() -> ^Vec3 ---
	// Provides a constant pointer to a vector with three components
	// with values set to (1, 0, 0).
	@(link_name = "graphene_vec3_x_axis")
	vec3_x_axis :: proc() -> ^Vec3 ---
	// Provides a constant pointer to a vector with three components
	// with values set to (0, 1, 0).
	@(link_name = "graphene_vec3_y_axis")
	vec3_y_axis :: proc() -> ^Vec3 ---
	// Provides a constant pointer to a vector with three components
	// with values set to (0, 0, 1).
	@(link_name = "graphene_vec3_z_axis")
	vec3_z_axis :: proc() -> ^Vec3 ---
	// Provides a constant pointer to a vector with three components,
	// all sets to 0.
	@(link_name = "graphene_vec3_zero")
	vec3_zero :: proc() -> ^Vec3 ---
	// Retrieves a pointer to a #graphene_vec4_t with all its
	// components set to 1.
	@(link_name = "graphene_vec4_one")
	vec4_one :: proc() -> ^Vec4 ---
	// Retrieves a pointer to a #graphene_vec4_t with its
	// components set to (0, 0, 0, 1).
	@(link_name = "graphene_vec4_w_axis")
	vec4_w_axis :: proc() -> ^Vec4 ---
	// Retrieves a pointer to a #graphene_vec4_t with its
	// components set to (1, 0, 0, 0).
	@(link_name = "graphene_vec4_x_axis")
	vec4_x_axis :: proc() -> ^Vec4 ---
	// Retrieves a pointer to a #graphene_vec4_t with its
	// components set to (0, 1, 0, 0).
	@(link_name = "graphene_vec4_y_axis")
	vec4_y_axis :: proc() -> ^Vec4 ---
	// Retrieves a pointer to a #graphene_vec4_t with its
	// components set to (0, 0, 1, 0).
	@(link_name = "graphene_vec4_z_axis")
	vec4_z_axis :: proc() -> ^Vec4 ---
	// Retrieves a pointer to a #graphene_vec4_t with all its
	// components set to 0.
	@(link_name = "graphene_vec4_zero")
	vec4_zero :: proc() -> ^Vec4 ---
	@(link_name = "graphene_box_get_type")
	box_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_box_t.
	//
	// The contents of the returned structure are undefined.
	// return transfer: full, nullable: false
	@(link_name = "graphene_box_alloc")
	box_alloc :: proc() -> ^Box ---
	// Checks whether the #graphene_box_t @a contains the given
	// #graphene_box_t @b.
	@(link_name = "graphene_box_contains_box")
	box_contains_box :: proc(a: ^Box, b: ^Box) -> b32 ---
	// Checks whether @box contains the given @point.
	@(link_name = "graphene_box_contains_point")
	box_contains_point :: proc(box: ^Box, point: ^Point3D) -> b32 ---
	// Checks whether the two given boxes are equal.
	@(link_name = "graphene_box_equal")
	box_equal :: proc(a: ^Box, b: ^Box) -> b32 ---
	// Expands the dimensions of @box to include the coordinates at @point.
	@(link_name = "graphene_box_expand")
	box_expand_c :: proc(box: ^Box, point: ^Point3D, res: ^Box) ---
	// Expands the dimensions of @box by the given @scalar value.
	//
	// If @scalar is positive, the #graphene_box_t will grow; if @scalar is
	// negative, the #graphene_box_t will shrink.
	@(link_name = "graphene_box_expand_scalar")
	box_expand_scalar_c :: proc(box: ^Box, scalar: c.float, res: ^Box) ---
	// Expands the dimensions of @box to include the coordinates of the
	// given vector.
	@(link_name = "graphene_box_expand_vec3")
	box_expand_vec3_c :: proc(box: ^Box, vec: ^Vec3, res: ^Box) ---
	// Frees the resources allocated by graphene_box_alloc().
	@(link_name = "graphene_box_free")
	box_free :: proc(box: ^Box) ---
	// Computes the bounding #graphene_sphere_t capable of containing the given
	// #graphene_box_t.
	@(link_name = "graphene_box_get_bounding_sphere")
	box_get_bounding_sphere_c :: proc(box: ^Box, sphere: ^Sphere) ---
	// Retrieves the coordinates of the center of a #graphene_box_t.
	@(link_name = "graphene_box_get_center")
	box_get_center_c :: proc(box: ^Box, center: ^Point3D) ---
	// Retrieves the size of the @box on the Z axis.
	@(link_name = "graphene_box_get_depth")
	box_get_depth :: proc(box: ^Box) -> c.float ---
	// Retrieves the size of the @box on the Y axis.
	@(link_name = "graphene_box_get_height")
	box_get_height :: proc(box: ^Box) -> c.float ---
	// Retrieves the coordinates of the maximum point of the given
	// #graphene_box_t.
	@(link_name = "graphene_box_get_max")
	box_get_max_c :: proc(box: ^Box, max_: ^Point3D) ---
	// Retrieves the coordinates of the minimum point of the given
	// #graphene_box_t.
	@(link_name = "graphene_box_get_min")
	box_get_min_c :: proc(box: ^Box, min_: ^Point3D) ---
	// Retrieves the size of the box on all three axes, and stores
	// it into the given @size vector.
	@(link_name = "graphene_box_get_size")
	box_get_size_c :: proc(box: ^Box, size: ^Vec3) ---
	// Computes the vertices of the given #graphene_box_t.
	@(link_name = "graphene_box_get_vertices")
	box_get_vertices :: proc(box: ^Box, vertices: ^[8]Vec3) ---
	// Retrieves the size of the @box on the X axis.
	@(link_name = "graphene_box_get_width")
	box_get_width :: proc(box: ^Box) -> c.float ---
	// Initializes the given #graphene_box_t with two vertices.
	@(link_name = "graphene_box_init")
	box_init :: proc(box: ^Box, min_: ^Point3D, max_: ^Point3D) -> ^Box ---
	// Initializes the given #graphene_box_t with the vertices of
	// another #graphene_box_t.
	@(link_name = "graphene_box_init_from_box")
	box_init_from_box :: proc(box: ^Box, src: ^Box) -> ^Box ---
	// Initializes the given #graphene_box_t with the given array
	// of vertices.
	//
	// If @n_points is 0, the returned box is initialized with
	// graphene_box_empty().
	@(link_name = "graphene_box_init_from_points")
	box_init_from_points_c :: proc(box: ^Box, n_points: c.uint, points: [^]Point3D) -> ^Box ---
	// Initializes the given #graphene_box_t with two vertices
	// stored inside #graphene_vec3_t.
	@(link_name = "graphene_box_init_from_vec3")
	box_init_from_vec3 :: proc(box: ^Box, min_: ^Vec3, max_: ^Vec3) -> ^Box ---
	// Initializes the given #graphene_box_t with the given array
	// of vertices.
	//
	// If @n_vectors is 0, the returned box is initialized with
	// graphene_box_empty().
	@(link_name = "graphene_box_init_from_vectors")
	box_init_from_vectors_c :: proc(box: ^Box, n_vectors: c.uint, vectors: [^]Vec3) -> ^Box ---
	// Intersects the two given #graphene_box_t.
	//
	// If the two boxes do not intersect, @res will contain a degenerate box
	// initialized with graphene_box_empty().
	@(link_name = "graphene_box_intersection")
	box_intersection_c :: proc(a: ^Box, b: ^Box, res: ^Box) -> b32 ---
	// Unions the two given #graphene_box_t.
	@(link_name = "graphene_box_union")
	box_union_c :: proc(a: ^Box, b: ^Box, res: ^Box) ---
	@(link_name = "graphene_euler_get_type")
	euler_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_euler_t.
	//
	// The contents of the returned structure are undefined.
	// return transfer: full, nullable: false
	@(link_name = "graphene_euler_alloc")
	euler_alloc :: proc() -> ^Euler ---
	// Checks if two #graphene_euler_t are equal.
	@(link_name = "graphene_euler_equal")
	euler_equal :: proc(a: ^Euler, b: ^Euler) -> b32 ---
	// Frees the resources allocated by graphene_euler_alloc().
	@(link_name = "graphene_euler_free")
	euler_free :: proc(e: ^Euler) ---
	// Retrieves the first component of the Euler angle vector,
	// depending on the order of rotation.
	//
	// See also: graphene_euler_get_x()
	@(link_name = "graphene_euler_get_alpha")
	euler_get_alpha :: proc(e: ^Euler) -> c.float ---
	// Retrieves the second component of the Euler angle vector,
	// depending on the order of rotation.
	//
	// See also: graphene_euler_get_y()
	@(link_name = "graphene_euler_get_beta")
	euler_get_beta :: proc(e: ^Euler) -> c.float ---
	// Retrieves the third component of the Euler angle vector,
	// depending on the order of rotation.
	//
	// See also: graphene_euler_get_z()
	@(link_name = "graphene_euler_get_gamma")
	euler_get_gamma :: proc(e: ^Euler) -> c.float ---
	// Retrieves the order used to apply the rotations described in the
	// #graphene_euler_t structure, when converting to and from other
	// structures, like #graphene_quaternion_t and #graphene_matrix_t.
	//
	// This function does not return the %GRAPHENE_EULER_ORDER_DEFAULT
	// enumeration value; it will return the effective order of rotation
	// instead.
	@(link_name = "graphene_euler_get_order")
	euler_get_order :: proc(e: ^Euler) -> EulerOrder ---
	// Retrieves the rotation angle on the X axis, in degrees.
	@(link_name = "graphene_euler_get_x")
	euler_get_x :: proc(e: ^Euler) -> c.float ---
	// Retrieves the rotation angle on the Y axis, in degrees.
	@(link_name = "graphene_euler_get_y")
	euler_get_y :: proc(e: ^Euler) -> c.float ---
	// Retrieves the rotation angle on the Z axis, in degrees.
	@(link_name = "graphene_euler_get_z")
	euler_get_z :: proc(e: ^Euler) -> c.float ---
	// Initializes a #graphene_euler_t using the given angles.
	//
	// The order of the rotations is %GRAPHENE_EULER_ORDER_DEFAULT.
	@(link_name = "graphene_euler_init")
	euler_init :: proc(e: ^Euler, x: c.float, y: c.float, z: c.float) -> ^Euler ---
	// Initializes a #graphene_euler_t using the angles and order of
	// another #graphene_euler_t.
	//
	// If the #graphene_euler_t @src is %NULL, this function is equivalent
	// to calling graphene_euler_init() with all angles set to 0.
	@(link_name = "graphene_euler_init_from_euler")
	euler_init_from_euler :: proc(e: ^Euler, src: ^Euler) -> ^Euler ---
	// Initializes a #graphene_euler_t using the given rotation matrix.
	//
	// If the #graphene_matrix_t @m is %NULL, the #graphene_euler_t will
	// be initialized with all angles set to 0.
	@(link_name = "graphene_euler_init_from_matrix")
	euler_init_from_matrix :: proc(e: ^Euler, m: ^Matrix, order: EulerOrder) -> ^Euler ---
	// Initializes a #graphene_euler_t using the given normalized quaternion.
	//
	// If the #graphene_quaternion_t @q is %NULL, the #graphene_euler_t will
	// be initialized with all angles set to 0.
	@(link_name = "graphene_euler_init_from_quaternion")
	euler_init_from_quaternion :: proc(e: ^Euler, q: ^Quaternion, order: EulerOrder) -> ^Euler ---
	// Initializes a #graphene_euler_t using the given angles
	// and order of rotation.
	@(link_name = "graphene_euler_init_from_radians")
	euler_init_from_radians :: proc(e: ^Euler, x: c.float, y: c.float, z: c.float, order: EulerOrder) -> ^Euler ---
	// Initializes a #graphene_euler_t using the angles contained in a
	// #graphene_vec3_t.
	//
	// If the #graphene_vec3_t @v is %NULL, the #graphene_euler_t will be
	// initialized with all angles set to 0.
	@(link_name = "graphene_euler_init_from_vec3")
	euler_init_from_vec3 :: proc(e: ^Euler, v: ^Vec3, order: EulerOrder) -> ^Euler ---
	// Initializes a #graphene_euler_t with the given angles and @order.
	@(link_name = "graphene_euler_init_with_order")
	euler_init_with_order :: proc(e: ^Euler, x: c.float, y: c.float, z: c.float, order: EulerOrder) -> ^Euler ---
	// Reorders a #graphene_euler_t using @order.
	//
	// This function is equivalent to creating a #graphene_quaternion_t from the
	// given #graphene_euler_t, and then converting the quaternion into another
	// #graphene_euler_t.
	@(link_name = "graphene_euler_reorder")
	euler_reorder_c :: proc(e: ^Euler, order: EulerOrder, res: ^Euler) ---
	// Converts a #graphene_euler_t into a transformation matrix expressing
	// the extrinsic composition of rotations described by the Euler angles.
	//
	// The rotations are applied over the reference frame axes in the order
	// associated with the #graphene_euler_t; for instance, if the order
	// used to initialize @e is %GRAPHENE_EULER_ORDER_XYZ:
	//
	//  * the first rotation moves the body around the X axis with
	//    an angle φ
	//  * the second rotation moves the body around the Y axis with
	//    an angle of ϑ
	//  * the third rotation moves the body around the Z axis with
	//    an angle of ψ
	//
	// The rotation sign convention is right-handed, to preserve compatibility
	// between Euler-based, quaternion-based, and angle-axis-based rotations.
	@(link_name = "graphene_euler_to_matrix")
	euler_to_matrix_c :: proc(e: ^Euler, res: ^Matrix) ---
	// Converts a #graphene_euler_t into a #graphene_quaternion_t.
	@(link_name = "graphene_euler_to_quaternion")
	euler_to_quaternion_c :: proc(e: ^Euler, res: ^Quaternion) ---
	// Retrieves the angles of a #graphene_euler_t and initializes a
	// #graphene_vec3_t with them.
	@(link_name = "graphene_euler_to_vec3")
	euler_to_vec3_c :: proc(e: ^Euler, res: ^Vec3) ---
	@(link_name = "graphene_frustum_get_type")
	frustum_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_frustum_t structure.
	//
	// The contents of the returned structure are undefined.
	// return transfer: full, nullable: false
	@(link_name = "graphene_frustum_alloc")
	frustum_alloc :: proc() -> ^Frustum ---
	// Checks whether a point is inside the volume defined by the given
	// #graphene_frustum_t.
	@(link_name = "graphene_frustum_contains_point")
	frustum_contains_point :: proc(f: ^Frustum, point: ^Point3D) -> b32 ---
	// Checks whether the two given #graphene_frustum_t are equal.
	@(link_name = "graphene_frustum_equal")
	frustum_equal :: proc(a: ^Frustum, b: ^Frustum) -> b32 ---
	// Frees the resources allocated by graphene_frustum_alloc().
	@(link_name = "graphene_frustum_free")
	frustum_free :: proc(f: ^Frustum) ---
	// Retrieves the planes that define the given #graphene_frustum_t.
	@(link_name = "graphene_frustum_get_planes")
	frustum_get_planes :: proc(f: ^Frustum, planes: ^[6]Plane) ---
	// Initializes the given #graphene_frustum_t using the provided
	// clipping planes.
	@(link_name = "graphene_frustum_init")
	frustum_init :: proc(f: ^Frustum, p0: ^Plane, p1: ^Plane, p2: ^Plane, p3: ^Plane, p4: ^Plane, p5: ^Plane) -> ^Frustum ---
	// Initializes the given #graphene_frustum_t using the clipping
	// planes of another #graphene_frustum_t.
	@(link_name = "graphene_frustum_init_from_frustum")
	frustum_init_from_frustum :: proc(f: ^Frustum, src: ^Frustum) -> ^Frustum ---
	// Initializes a #graphene_frustum_t using the given @matrix.
	@(link_name = "graphene_frustum_init_from_matrix")
	frustum_init_from_matrix :: proc(f: ^Frustum, matrix_: ^Matrix) -> ^Frustum ---
	// Checks whether the given @box intersects a plane of
	// a #graphene_frustum_t.
	@(link_name = "graphene_frustum_intersects_box")
	frustum_intersects_box :: proc(f: ^Frustum, box: ^Box) -> b32 ---
	// Checks whether the given @sphere intersects a plane of
	// a #graphene_frustum_t.
	@(link_name = "graphene_frustum_intersects_sphere")
	frustum_intersects_sphere :: proc(f: ^Frustum, sphere: ^Sphere) -> b32 ---
	@(link_name = "graphene_matrix_get_type")
	matrix_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_matrix_t.
	// return transfer: full, nullable: false
	@(link_name = "graphene_matrix_alloc")
	matrix_alloc :: proc() -> ^Matrix ---
	// Decomposes a transformation matrix into its component transformations.
	//
	// The algorithm for decomposing a matrix is taken from the
	// [CSS3 Transforms specification](http://dev.w3.org/csswg/css-transforms/);
	// specifically, the decomposition code is based on the equivalent code
	// published in "Graphics Gems II", edited by Jim Arvo, and
	// [available online](http://web.archive.org/web/20150512160205/http://tog.acm.org/resources/GraphicsGems/gemsii/unmatrix.c).
	@(link_name = "graphene_matrix_decompose")
	matrix_decompose_c :: proc(m: ^Matrix, translate: ^Vec3, scale: ^Vec3, rotate: ^Quaternion, shear: ^Vec3, perspective: ^Vec4) -> b32 ---
	// Computes the determinant of the given matrix.
	@(link_name = "graphene_matrix_determinant")
	matrix_determinant :: proc(m: ^Matrix) -> c.float ---
	// Checks whether the two given #graphene_matrix_t matrices are equal.
	@(link_name = "graphene_matrix_equal")
	matrix_equal :: proc(a: ^Matrix, b: ^Matrix) -> b32 ---
	// Checks whether the two given #graphene_matrix_t matrices are
	// byte-by-byte equal.
	//
	// While this function is faster than graphene_matrix_equal(), it
	// can also return false negatives, so it should be used in
	// conjuction with either graphene_matrix_equal() or
	// graphene_matrix_near(). For instance:
	//
	// |[<!-- language="C" -->
	//   if (graphene_matrix_equal_fast (a, b))
	//     {
	//       // matrices are definitely the same
	//     }
	//   else
	//     {
	//       if (graphene_matrix_equal (a, b))
	//         // matrices contain the same values within an epsilon of FLT_EPSILON
	//       else if (graphene_matrix_near (a, b, 0.0001))
	//         // matrices contain the same values within an epsilon of 0.0001
	//       else
	//         // matrices are not equal
	//     }
	// ]|
	@(link_name = "graphene_matrix_equal_fast")
	matrix_equal_fast :: proc(a: ^Matrix, b: ^Matrix) -> b32 ---
	// Frees the resources allocated by graphene_matrix_alloc().
	@(link_name = "graphene_matrix_free")
	matrix_free :: proc(m: ^Matrix) ---
	// Retrieves the given row vector at @index_ inside a matrix.
	@(link_name = "graphene_matrix_get_row")
	matrix_get_row_c :: proc(m: ^Matrix, index_: c.uint, res: ^Vec4) ---
	// Retrieves the value at the given @row and @col index.
	@(link_name = "graphene_matrix_get_value")
	matrix_get_value :: proc(m: ^Matrix, row: c.uint, col: c.uint) -> c.float ---
	// Retrieves the scaling factor on the X axis in @m.
	@(link_name = "graphene_matrix_get_x_scale")
	matrix_get_x_scale :: proc(m: ^Matrix) -> c.float ---
	// Retrieves the translation component on the X axis from @m.
	@(link_name = "graphene_matrix_get_x_translation")
	matrix_get_x_translation :: proc(m: ^Matrix) -> c.float ---
	// Retrieves the scaling factor on the Y axis in @m.
	@(link_name = "graphene_matrix_get_y_scale")
	matrix_get_y_scale :: proc(m: ^Matrix) -> c.float ---
	// Retrieves the translation component on the Y axis from @m.
	@(link_name = "graphene_matrix_get_y_translation")
	matrix_get_y_translation :: proc(m: ^Matrix) -> c.float ---
	// Retrieves the scaling factor on the Z axis in @m.
	@(link_name = "graphene_matrix_get_z_scale")
	matrix_get_z_scale :: proc(m: ^Matrix) -> c.float ---
	// Retrieves the translation component on the Z axis from @m.
	@(link_name = "graphene_matrix_get_z_translation")
	matrix_get_z_translation :: proc(m: ^Matrix) -> c.float ---
	// Initializes a #graphene_matrix_t from the values of an affine
	// transformation matrix.
	//
	// The arguments map to the following matrix layout:
	//
	// |[<!-- language="plain" -->
	//   ⎛ xx  yx ⎞   ⎛  a   b  0 ⎞
	//   ⎜ xy  yy ⎟ = ⎜  c   d  0 ⎟
	//   ⎝ x0  y0 ⎠   ⎝ tx  ty  1 ⎠
	// ]|
	//
	// This function can be used to convert between an affine matrix type
	// from other libraries and a #graphene_matrix_t.
	@(link_name = "graphene_matrix_init_from_2d")
	matrix_init_from_2d :: proc(m: ^Matrix, xx: c.double, yx: c.double, xy: c.double, yy: c.double, x_0: c.double, y_0: c.double) -> ^Matrix ---
	// Initializes a #graphene_matrix_t with the given array of floating
	// point values.
	@(link_name = "graphene_matrix_init_from_float")
	matrix_init_from_float :: proc(m: ^Matrix, v: ^[16]c.float) -> ^Matrix ---
	// Initializes a #graphene_matrix_t using the values of the
	// given matrix.
	@(link_name = "graphene_matrix_init_from_matrix")
	matrix_init_from_matrix :: proc(m: ^Matrix, src: ^Matrix) -> ^Matrix ---
	// Initializes a #graphene_matrix_t with the given four row
	// vectors.
	@(link_name = "graphene_matrix_init_from_vec4")
	matrix_init_from_vec4 :: proc(m: ^Matrix, v0: ^Vec4, v1: ^Vec4, v2: ^Vec4, v3: ^Vec4) -> ^Matrix ---
	// Initializes a #graphene_matrix_t compatible with #graphene_frustum_t.
	//
	// See also: graphene_frustum_init_from_matrix()
	@(link_name = "graphene_matrix_init_frustum")
	matrix_init_frustum :: proc(m: ^Matrix, left: c.float, right: c.float, bottom: c.float, top: c.float, z_near: c.float, z_far: c.float) -> ^Matrix ---
	// Initializes a #graphene_matrix_t with the identity matrix.
	@(link_name = "graphene_matrix_init_identity")
	matrix_init_identity :: proc(m: ^Matrix) -> ^Matrix ---
	// Initializes a #graphene_matrix_t so that it positions the "camera"
	// at the given @eye coordinates towards an object at the @center
	// coordinates. The top of the camera is aligned to the direction
	// of the @up vector.
	//
	// Before the transform, the camera is assumed to be placed at the
	// origin, looking towards the negative Z axis, with the top side of
	// the camera facing in the direction of the Y axis and the right
	// side in the direction of the X axis.
	//
	// In theory, one could use @m to transform a model of such a camera
	// into world-space. However, it is more common to use the inverse of
	// @m to transform another object from world coordinates to the view
	// coordinates of the camera. Typically you would then apply the
	// camera projection transform to get from view to screen
	// coordinates.
	@(link_name = "graphene_matrix_init_look_at")
	matrix_init_look_at :: proc(m: ^Matrix, eye: ^Vec3, center: ^Vec3, up: ^Vec3) -> ^Matrix ---
	// Initializes a #graphene_matrix_t with an orthographic projection.
	@(link_name = "graphene_matrix_init_ortho")
	matrix_init_ortho :: proc(m: ^Matrix, left: c.float, right: c.float, top: c.float, bottom: c.float, z_near: c.float, z_far: c.float) -> ^Matrix ---
	// Initializes a #graphene_matrix_t with a perspective projection.
	@(link_name = "graphene_matrix_init_perspective")
	matrix_init_perspective :: proc(m: ^Matrix, fovy: c.float, aspect: c.float, z_near: c.float, z_far: c.float) -> ^Matrix ---
	// Initializes @m to represent a rotation of @angle degrees on
	// the axis represented by the @axis vector.
	@(link_name = "graphene_matrix_init_rotate")
	matrix_init_rotate :: proc(m: ^Matrix, angle: c.float, axis: ^Vec3) -> ^Matrix ---
	// Initializes a #graphene_matrix_t with the given scaling factors.
	@(link_name = "graphene_matrix_init_scale")
	matrix_init_scale :: proc(m: ^Matrix, x: c.float, y: c.float, z: c.float) -> ^Matrix ---
	// Initializes a #graphene_matrix_t with a skew transformation
	// with the given factors.
	@(link_name = "graphene_matrix_init_skew")
	matrix_init_skew :: proc(m: ^Matrix, x_skew: c.float, y_skew: c.float) -> ^Matrix ---
	// Initializes a #graphene_matrix_t with a translation to the
	// given coordinates.
	@(link_name = "graphene_matrix_init_translate")
	matrix_init_translate :: proc(m: ^Matrix, p: ^Point3D) -> ^Matrix ---
	// Linearly interpolates the two given #graphene_matrix_t by
	// interpolating the decomposed transformations separately.
	//
	// If either matrix cannot be reduced to their transformations
	// then the interpolation cannot be performed, and this function
	// will return an identity matrix.
	@(link_name = "graphene_matrix_interpolate")
	matrix_interpolate_c :: proc(a: ^Matrix, b: ^Matrix, factor: c.double, res: ^Matrix) ---
	// Inverts the given matrix.
	@(link_name = "graphene_matrix_inverse")
	matrix_inverse_c :: proc(m: ^Matrix, res: ^Matrix) -> b32 ---
	// Checks whether the given #graphene_matrix_t is compatible with an
	// a 2D affine transformation matrix.
	@(link_name = "graphene_matrix_is_2d")
	matrix_is_2d :: proc(m: ^Matrix) -> b32 ---
	// Checks whether a #graphene_matrix_t has a visible back face.
	@(link_name = "graphene_matrix_is_backface_visible")
	matrix_is_backface_visible :: proc(m: ^Matrix) -> b32 ---
	// Checks whether the given #graphene_matrix_t is the identity matrix.
	@(link_name = "graphene_matrix_is_identity")
	matrix_is_identity :: proc(m: ^Matrix) -> b32 ---
	// Checks whether a matrix is singular.
	@(link_name = "graphene_matrix_is_singular")
	matrix_is_singular :: proc(m: ^Matrix) -> b32 ---
	// Multiplies two #graphene_matrix_t.
	//
	// Matrix multiplication is not commutative in general; the order of the factors matters.
	// The product of this multiplication is (@a × @b)
	@(link_name = "graphene_matrix_multiply")
	matrix_multiply_c :: proc(a: ^Matrix, b: ^Matrix, res: ^Matrix) ---
	// Compares the two given #graphene_matrix_t matrices and checks
	// whether their values are within the given @epsilon of each
	// other.
	@(link_name = "graphene_matrix_near")
	matrix_near :: proc(a: ^Matrix, b: ^Matrix, epsilon: c.float) -> b32 ---
	// Normalizes the given #graphene_matrix_t.
	@(link_name = "graphene_matrix_normalize")
	matrix_normalize_c :: proc(m: ^Matrix, res: ^Matrix) ---
	// Applies a perspective of @depth to the matrix.
	@(link_name = "graphene_matrix_perspective")
	matrix_perspective_c :: proc(m: ^Matrix, depth: c.float, res: ^Matrix) ---
	// Prints the contents of a matrix to the standard error stream.
	//
	// This function is only useful for debugging; there are no guarantees
	// made on the format of the output.
	@(link_name = "graphene_matrix_print")
	matrix_print :: proc(m: ^Matrix) ---
	// Projects a #graphene_point_t using the matrix @m.
	@(link_name = "graphene_matrix_project_point")
	matrix_project_point_c :: proc(m: ^Matrix, p: ^Point, res: ^Point) ---
	// Projects all corners of a #graphene_rect_t using the given matrix.
	//
	// See also: graphene_matrix_project_point()
	@(link_name = "graphene_matrix_project_rect")
	matrix_project_rect_c :: proc(m: ^Matrix, r: ^Rect, res: ^Quad) ---
	// Projects a #graphene_rect_t using the given matrix.
	//
	// The resulting rectangle is the axis aligned bounding rectangle capable
	// of fully containing the projected rectangle.
	@(link_name = "graphene_matrix_project_rect_bounds")
	matrix_project_rect_bounds_c :: proc(m: ^Matrix, r: ^Rect, res: ^Rect) ---
	// Adds a rotation transformation to @m, using the given @angle
	// and @axis vector.
	//
	// This is the equivalent of calling graphene_matrix_init_rotate() and
	// then multiplying the matrix @m with the rotation matrix.
	@(link_name = "graphene_matrix_rotate")
	matrix_rotate :: proc(m: ^Matrix, angle: c.float, axis: ^Vec3) ---
	// Adds a rotation transformation to @m, using the given
	// #graphene_euler_t.
	@(link_name = "graphene_matrix_rotate_euler")
	matrix_rotate_euler :: proc(m: ^Matrix, e: ^Euler) ---
	// Adds a rotation transformation to @m, using the given
	// #graphene_quaternion_t.
	//
	// This is the equivalent of calling graphene_quaternion_to_matrix() and
	// then multiplying @m with the rotation matrix.
	@(link_name = "graphene_matrix_rotate_quaternion")
	matrix_rotate_quaternion :: proc(m: ^Matrix, q: ^Quaternion) ---
	// Adds a rotation transformation around the X axis to @m, using
	// the given @angle.
	//
	// See also: graphene_matrix_rotate()
	@(link_name = "graphene_matrix_rotate_x")
	matrix_rotate_x :: proc(m: ^Matrix, angle: c.float) ---
	// Adds a rotation transformation around the Y axis to @m, using
	// the given @angle.
	//
	// See also: graphene_matrix_rotate()
	@(link_name = "graphene_matrix_rotate_y")
	matrix_rotate_y :: proc(m: ^Matrix, angle: c.float) ---
	// Adds a rotation transformation around the Z axis to @m, using
	// the given @angle.
	//
	// See also: graphene_matrix_rotate()
	@(link_name = "graphene_matrix_rotate_z")
	matrix_rotate_z :: proc(m: ^Matrix, angle: c.float) ---
	// Adds a scaling transformation to @m, using the three
	// given factors.
	//
	// This is the equivalent of calling graphene_matrix_init_scale() and then
	// multiplying the matrix @m with the scale matrix.
	@(link_name = "graphene_matrix_scale")
	matrix_scale :: proc(m: ^Matrix, factor_x: c.float, factor_y: c.float, factor_z: c.float) ---
	// Adds a skew of @factor on the X and Y axis to the given matrix.
	@(link_name = "graphene_matrix_skew_xy")
	matrix_skew_xy :: proc(m: ^Matrix, factor: c.float) ---
	// Adds a skew of @factor on the X and Z axis to the given matrix.
	@(link_name = "graphene_matrix_skew_xz")
	matrix_skew_xz :: proc(m: ^Matrix, factor: c.float) ---
	// Adds a skew of @factor on the Y and Z axis to the given matrix.
	@(link_name = "graphene_matrix_skew_yz")
	matrix_skew_yz :: proc(m: ^Matrix, factor: c.float) ---
	// Converts a #graphene_matrix_t to an affine transformation
	// matrix, if the given matrix is compatible.
	//
	// The returned values have the following layout:
	//
	// |[<!-- language="plain" -->
	//   ⎛ xx  yx ⎞   ⎛  a   b  0 ⎞
	//   ⎜ xy  yy ⎟ = ⎜  c   d  0 ⎟
	//   ⎝ x0  y0 ⎠   ⎝ tx  ty  1 ⎠
	// ]|
	//
	// This function can be used to convert between a #graphene_matrix_t
	// and an affine matrix type from other libraries.
	@(link_name = "graphene_matrix_to_2d")
	matrix_to_2d_c :: proc(m: ^Matrix, xx: ^c.double, yx: ^c.double, xy: ^c.double, yy: ^c.double, x_0: ^c.double, y_0: ^c.double) -> b32 ---
	// Converts a #graphene_matrix_t to an array of floating point
	// values.
	@(link_name = "graphene_matrix_to_float")
	matrix_to_float :: proc(m: ^Matrix, v: ^[16]c.float) ---
	// Transforms each corner of a #graphene_rect_t using the given matrix @m.
	//
	// The result is the axis aligned bounding rectangle containing the coplanar
	// quadrilateral.
	//
	// See also: graphene_matrix_transform_point()
	@(link_name = "graphene_matrix_transform_bounds")
	matrix_transform_bounds_c :: proc(m: ^Matrix, r: ^Rect, res: ^Rect) ---
	// Transforms the vertices of a #graphene_box_t using the given matrix @m.
	//
	// The result is the axis aligned bounding box containing the transformed
	// vertices.
	@(link_name = "graphene_matrix_transform_box")
	matrix_transform_box_c :: proc(m: ^Matrix, b: ^Box, res: ^Box) ---
	// Transforms the given #graphene_point_t using the matrix @m.
	//
	// Unlike graphene_matrix_transform_vec3(), this function will take into
	// account the fourth row vector of the #graphene_matrix_t when computing
	// the dot product of each row vector of the matrix.
	//
	// See also: graphene_simd4x4f_point3_mul()
	@(link_name = "graphene_matrix_transform_point")
	matrix_transform_point_c :: proc(m: ^Matrix, p: ^Point, res: ^Point) ---
	// Transforms the given #graphene_point3d_t using the matrix @m.
	//
	// Unlike graphene_matrix_transform_vec3(), this function will take into
	// account the fourth row vector of the #graphene_matrix_t when computing
	// the dot product of each row vector of the matrix.
	//
	// See also: graphene_simd4x4f_point3_mul()
	@(link_name = "graphene_matrix_transform_point3d")
	matrix_transform_point3d_c :: proc(m: ^Matrix, p: ^Point3D, res: ^Point3D) ---
	// Transform a #graphene_ray_t using the given matrix @m.
	@(link_name = "graphene_matrix_transform_ray")
	matrix_transform_ray_c :: proc(m: ^Matrix, r: ^Ray, res: ^Ray) ---
	// Transforms each corner of a #graphene_rect_t using the given matrix @m.
	//
	// The result is a coplanar quadrilateral.
	//
	// See also: graphene_matrix_transform_point()
	@(link_name = "graphene_matrix_transform_rect")
	matrix_transform_rect_c :: proc(m: ^Matrix, r: ^Rect, res: ^Quad) ---
	// Transforms a #graphene_sphere_t using the given matrix @m. The
	// result is the bounding sphere containing the transformed sphere.
	@(link_name = "graphene_matrix_transform_sphere")
	matrix_transform_sphere_c :: proc(m: ^Matrix, s: ^Sphere, res: ^Sphere) ---
	// Transforms the given #graphene_vec3_t using the matrix @m.
	//
	// This function will multiply the X, Y, and Z row vectors of the matrix @m
	// with the corresponding components of the vector @v. The W row vector will
	// be ignored.
	//
	// See also: graphene_simd4x4f_vec3_mul()
	@(link_name = "graphene_matrix_transform_vec3")
	matrix_transform_vec3_c :: proc(m: ^Matrix, v: ^Vec3, res: ^Vec3) ---
	// Transforms the given #graphene_vec4_t using the matrix @m.
	//
	// See also: graphene_simd4x4f_vec4_mul()
	@(link_name = "graphene_matrix_transform_vec4")
	matrix_transform_vec4_c :: proc(m: ^Matrix, v: ^Vec4, res: ^Vec4) ---
	// Adds a translation transformation to @m using the coordinates
	// of the given #graphene_point3d_t.
	//
	// This is the equivalent of calling graphene_matrix_init_translate() and
	// then multiplying @m with the translation matrix.
	@(link_name = "graphene_matrix_translate")
	matrix_translate :: proc(m: ^Matrix, pos: ^Point3D) ---
	// Transposes the given matrix.
	@(link_name = "graphene_matrix_transpose")
	matrix_transpose_c :: proc(m: ^Matrix, res: ^Matrix) ---
	// Unprojects the given @point using the @projection matrix and
	// a @modelview matrix.
	@(link_name = "graphene_matrix_unproject_point3d")
	matrix_unproject_point3d_c :: proc(projection: ^Matrix, modelview: ^Matrix, point: ^Point3D, res: ^Point3D) ---
	// Undoes the transformation on the corners of a #graphene_rect_t using the
	// given matrix, within the given axis aligned rectangular @bounds.
	@(link_name = "graphene_matrix_untransform_bounds")
	matrix_untransform_bounds_c :: proc(m: ^Matrix, r: ^Rect, bounds: ^Rect, res: ^Rect) ---
	// Undoes the transformation of a #graphene_point_t using the
	// given matrix, within the given axis aligned rectangular @bounds.
	@(link_name = "graphene_matrix_untransform_point")
	matrix_untransform_point_c :: proc(m: ^Matrix, p: ^Point, bounds: ^Rect, res: ^Point) -> b32 ---
	@(link_name = "graphene_plane_get_type")
	plane_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_plane_t structure.
	//
	// The contents of the returned structure are undefined.
	// return transfer: full, nullable: false
	@(link_name = "graphene_plane_alloc")
	plane_alloc :: proc() -> ^Plane ---
	// Computes the distance of @point from a #graphene_plane_t.
	@(link_name = "graphene_plane_distance")
	plane_distance :: proc(p: ^Plane, point: ^Point3D) -> c.float ---
	// Checks whether the two given #graphene_plane_t are equal.
	@(link_name = "graphene_plane_equal")
	plane_equal :: proc(a: ^Plane, b: ^Plane) -> b32 ---
	// Frees the resources allocated by graphene_plane_alloc().
	@(link_name = "graphene_plane_free")
	plane_free :: proc(p: ^Plane) ---
	// Retrieves the distance along the normal vector of the
	// given #graphene_plane_t from the origin.
	@(link_name = "graphene_plane_get_constant")
	plane_get_constant :: proc(p: ^Plane) -> c.float ---
	// Retrieves the normal vector pointing towards the origin of the
	// given #graphene_plane_t.
	@(link_name = "graphene_plane_get_normal")
	plane_get_normal_c :: proc(p: ^Plane, normal: ^Vec3) ---
	// Initializes the given #graphene_plane_t using the given @normal vector
	// and @constant values.
	@(link_name = "graphene_plane_init")
	plane_init :: proc(p: ^Plane, normal: ^Vec3, constant: c.float) -> ^Plane ---
	// Initializes the given #graphene_plane_t using the normal
	// vector and constant of another #graphene_plane_t.
	@(link_name = "graphene_plane_init_from_plane")
	plane_init_from_plane :: proc(p: ^Plane, src: ^Plane) -> ^Plane ---
	// Initializes the given #graphene_plane_t using the given normal vector
	// and an arbitrary co-planar point.
	@(link_name = "graphene_plane_init_from_point")
	plane_init_from_point :: proc(p: ^Plane, normal: ^Vec3, point: ^Point3D) -> ^Plane ---
	// Initializes the given #graphene_plane_t using the 3 provided co-planar
	// points.
	//
	// The winding order is counter-clockwise, and determines which direction
	// the normal vector will point.
	@(link_name = "graphene_plane_init_from_points")
	plane_init_from_points :: proc(p: ^Plane, a: ^Point3D, b: ^Point3D, c_: ^Point3D) -> ^Plane ---
	// Initializes the given #graphene_plane_t using the components of
	// the given #graphene_vec4_t vector.
	@(link_name = "graphene_plane_init_from_vec4")
	plane_init_from_vec4 :: proc(p: ^Plane, src: ^Vec4) -> ^Plane ---
	// Negates the normal vector and constant of a #graphene_plane_t, effectively
	// mirroring the plane across the origin.
	@(link_name = "graphene_plane_negate")
	plane_negate_c :: proc(p: ^Plane, res: ^Plane) ---
	// Normalizes the vector of the given #graphene_plane_t,
	// and adjusts the constant accordingly.
	@(link_name = "graphene_plane_normalize")
	plane_normalize_c :: proc(p: ^Plane, res: ^Plane) ---
	// Transforms a #graphene_plane_t @p using the given @matrix
	// and @normal_matrix.
	//
	// If @normal_matrix is %NULL, a transformation matrix for the plane
	// normal will be computed from @matrix. If you are transforming
	// multiple planes using the same @matrix it's recommended to compute
	// the normal matrix beforehand to avoid incurring in the cost of
	// recomputing it every time.
	@(link_name = "graphene_plane_transform")
	plane_transform_c :: proc(p: ^Plane, matrix_: ^Matrix, normal_matrix: ^Matrix, res: ^Plane) ---
	@(link_name = "graphene_point_get_type")
	point_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_point_t structure.
	//
	// The coordinates of the returned point are (0, 0).
	//
	// It's possible to chain this function with graphene_point_init()
	// or graphene_point_init_from_point(), e.g.:
	//
	// |[<!-- language="C" -->
	//   graphene_point_t *
	//   point_new (float x, float y)
	//   {
	//     return graphene_point_init (graphene_point_alloc (), x, y);
	//   }
	//
	//   graphene_point_t *
	//   point_copy (const graphene_point_t *p)
	//   {
	//     return graphene_point_init_from_point (graphene_point_alloc (), p);
	//   }
	// ]|
	// return transfer: full, nullable: false
	@(link_name = "graphene_point_alloc")
	point_alloc :: proc() -> ^Point ---
	// Computes the distance between @a and @b.
	@(link_name = "graphene_point_distance")
	point_distance_c :: proc(a: ^Point, b: ^Point, d_x: ^c.float, d_y: ^c.float) -> c.float ---
	// Checks if the two points @a and @b point to the same
	// coordinates.
	//
	// This function accounts for floating point fluctuations; if
	// you want to control the fuzziness of the match, you can use
	// graphene_point_near() instead.
	@(link_name = "graphene_point_equal")
	point_equal :: proc(a: ^Point, b: ^Point) -> b32 ---
	// Frees the resources allocated by graphene_point_alloc().
	@(link_name = "graphene_point_free")
	point_free :: proc(p: ^Point) ---
	// Initializes @p to the given @x and @y coordinates.
	//
	// It's safe to call this function multiple times.
	@(link_name = "graphene_point_init")
	point_init :: proc(p: ^Point, x: c.float, y: c.float) -> ^Point ---
	// Initializes @p with the same coordinates of @src.
	@(link_name = "graphene_point_init_from_point")
	point_init_from_point :: proc(p: ^Point, src: ^Point) -> ^Point ---
	// Initializes @p with the coordinates inside the given #graphene_vec2_t.
	@(link_name = "graphene_point_init_from_vec2")
	point_init_from_vec2 :: proc(p: ^Point, src: ^Vec2) -> ^Point ---
	// Linearly interpolates the coordinates of @a and @b using the
	// given @factor.
	@(link_name = "graphene_point_interpolate")
	point_interpolate_c :: proc(a: ^Point, b: ^Point, factor: c.double, res: ^Point) ---
	// Checks whether the two points @a and @b are within
	// the threshold of @epsilon.
	@(link_name = "graphene_point_near")
	point_near :: proc(a: ^Point, b: ^Point, epsilon: c.float) -> b32 ---
	// Stores the coordinates of the given #graphene_point_t into a
	// #graphene_vec2_t.
	@(link_name = "graphene_point_to_vec2")
	point_to_vec2_c :: proc(p: ^Point, v: ^Vec2) ---
	@(link_name = "graphene_point3d_get_type")
	point3d_get_type :: proc() -> c.size_t ---
	// Allocates a #graphene_point3d_t structure.
	// return transfer: full, nullable: false
	@(link_name = "graphene_point3d_alloc")
	point3d_alloc :: proc() -> ^Point3D ---
	// Computes the cross product of the two given #graphene_point3d_t.
	@(link_name = "graphene_point3d_cross")
	point3d_cross_c :: proc(a: ^Point3D, b: ^Point3D, res: ^Point3D) ---
	// Computes the distance between the two given #graphene_point3d_t.
	@(link_name = "graphene_point3d_distance")
	point3d_distance_c :: proc(a: ^Point3D, b: ^Point3D, delta: ^Vec3) -> c.float ---
	// Computes the dot product of the two given #graphene_point3d_t.
	@(link_name = "graphene_point3d_dot")
	point3d_dot :: proc(a: ^Point3D, b: ^Point3D) -> c.float ---
	// Checks whether two given points are equal.
	@(link_name = "graphene_point3d_equal")
	point3d_equal :: proc(a: ^Point3D, b: ^Point3D) -> b32 ---
	// Frees the resources allocated via graphene_point3d_alloc().
	@(link_name = "graphene_point3d_free")
	point3d_free :: proc(p: ^Point3D) ---
	// Initializes a #graphene_point3d_t with the given coordinates.
	@(link_name = "graphene_point3d_init")
	point3d_init :: proc(p: ^Point3D, x: c.float, y: c.float, z: c.float) -> ^Point3D ---
	// Initializes a #graphene_point3d_t using the coordinates of
	// another #graphene_point3d_t.
	@(link_name = "graphene_point3d_init_from_point")
	point3d_init_from_point :: proc(p: ^Point3D, src: ^Point3D) -> ^Point3D ---
	// Initializes a #graphene_point3d_t using the components
	// of a #graphene_vec3_t.
	@(link_name = "graphene_point3d_init_from_vec3")
	point3d_init_from_vec3 :: proc(p: ^Point3D, v: ^Vec3) -> ^Point3D ---
	// Linearly interpolates each component of @a and @b using the
	// provided @factor, and places the result in @res.
	@(link_name = "graphene_point3d_interpolate")
	point3d_interpolate_c :: proc(a: ^Point3D, b: ^Point3D, factor: c.double, res: ^Point3D) ---
	// Computes the length of the vector represented by the
	// coordinates of the given #graphene_point3d_t.
	@(link_name = "graphene_point3d_length")
	point3d_length :: proc(p: ^Point3D) -> c.float ---
	// Checks whether the two points are near each other, within
	// an @epsilon factor.
	@(link_name = "graphene_point3d_near")
	point3d_near :: proc(a: ^Point3D, b: ^Point3D, epsilon: c.float) -> b32 ---
	// Computes the normalization of the vector represented by the
	// coordinates of the given #graphene_point3d_t.
	@(link_name = "graphene_point3d_normalize")
	point3d_normalize_c :: proc(p: ^Point3D, res: ^Point3D) ---
	// Normalizes the coordinates of a #graphene_point3d_t using the
	// given viewport and clipping planes.
	//
	// The coordinates of the resulting #graphene_point3d_t will be
	// in the [ -1, 1 ] range.
	@(link_name = "graphene_point3d_normalize_viewport")
	point3d_normalize_viewport_c :: proc(p: ^Point3D, viewport: ^Rect, z_near: c.float, z_far: c.float, res: ^Point3D) ---
	// Scales the coordinates of the given #graphene_point3d_t by
	// the given @factor.
	@(link_name = "graphene_point3d_scale")
	point3d_scale_c :: proc(p: ^Point3D, factor: c.float, res: ^Point3D) ---
	// Stores the coordinates of a #graphene_point3d_t into a
	// #graphene_vec3_t.
	@(link_name = "graphene_point3d_to_vec3")
	point3d_to_vec3_c :: proc(p: ^Point3D, v: ^Vec3) ---
	@(link_name = "graphene_quad_get_type")
	quad_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_quad_t instance.
	//
	// The contents of the returned instance are undefined.
	// return transfer: full, nullable: false
	@(link_name = "graphene_quad_alloc")
	quad_alloc :: proc() -> ^Quad ---
	// Computes the bounding rectangle of @q and places it into @r.
	@(link_name = "graphene_quad_bounds")
	quad_bounds_c :: proc(q: ^Quad, r: ^Rect) ---
	// Checks if the given #graphene_quad_t contains the given #graphene_point_t.
	@(link_name = "graphene_quad_contains")
	quad_contains :: proc(q: ^Quad, p: ^Point) -> b32 ---
	// Frees the resources allocated by graphene_quad_alloc()
	@(link_name = "graphene_quad_free")
	quad_free :: proc(q: ^Quad) ---
	// Retrieves the point of a #graphene_quad_t at the given index.
	@(link_name = "graphene_quad_get_point")
	quad_get_point :: proc(q: ^Quad, index_: c.uint) -> ^Point ---
	// Initializes a #graphene_quad_t with the given points.
	@(link_name = "graphene_quad_init")
	quad_init :: proc(q: ^Quad, p1: ^Point, p2: ^Point, p3: ^Point, p4: ^Point) -> ^Quad ---
	// Initializes a #graphene_quad_t using an array of points.
	@(link_name = "graphene_quad_init_from_points")
	quad_init_from_points :: proc(q: ^Quad, points: ^[4]Point) -> ^Quad ---
	// Initializes a #graphene_quad_t using the four corners of the
	// given #graphene_rect_t.
	@(link_name = "graphene_quad_init_from_rect")
	quad_init_from_rect :: proc(q: ^Quad, r: ^Rect) -> ^Quad ---
	@(link_name = "graphene_quaternion_get_type")
	quaternion_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_quaternion_t.
	//
	// The contents of the returned value are undefined.
	// return transfer: full, nullable: false
	@(link_name = "graphene_quaternion_alloc")
	quaternion_alloc :: proc() -> ^Quaternion ---
	// Adds two #graphene_quaternion_t @a and @b.
	@(link_name = "graphene_quaternion_add")
	quaternion_add_c :: proc(a: ^Quaternion, b: ^Quaternion, res: ^Quaternion) ---
	// Computes the dot product of two #graphene_quaternion_t.
	@(link_name = "graphene_quaternion_dot")
	quaternion_dot :: proc(a: ^Quaternion, b: ^Quaternion) -> c.float ---
	// Checks whether the given quaternions are equal.
	@(link_name = "graphene_quaternion_equal")
	quaternion_equal :: proc(a: ^Quaternion, b: ^Quaternion) -> b32 ---
	// Releases the resources allocated by graphene_quaternion_alloc().
	@(link_name = "graphene_quaternion_free")
	quaternion_free :: proc(q: ^Quaternion) ---
	// Initializes a #graphene_quaternion_t using the given four values.
	@(link_name = "graphene_quaternion_init")
	quaternion_init :: proc(q: ^Quaternion, x: c.float, y: c.float, z: c.float, w: c.float) -> ^Quaternion ---
	// Initializes a #graphene_quaternion_t using an @angle on a
	// specific @axis.
	@(link_name = "graphene_quaternion_init_from_angle_vec3")
	quaternion_init_from_angle_vec3 :: proc(q: ^Quaternion, angle: c.float, axis: ^Vec3) -> ^Quaternion ---
	// Initializes a #graphene_quaternion_t using the values of
	// the [Euler angles](http://en.wikipedia.org/wiki/Euler_angles)
	// on each axis.
	//
	// See also: graphene_quaternion_init_from_euler()
	@(link_name = "graphene_quaternion_init_from_angles")
	quaternion_init_from_angles :: proc(q: ^Quaternion, deg_x: c.float, deg_y: c.float, deg_z: c.float) -> ^Quaternion ---
	// Initializes a #graphene_quaternion_t using the given #graphene_euler_t.
	@(link_name = "graphene_quaternion_init_from_euler")
	quaternion_init_from_euler :: proc(q: ^Quaternion, e: ^Euler) -> ^Quaternion ---
	// Initializes a #graphene_quaternion_t using the rotation components
	// of a transformation matrix.
	@(link_name = "graphene_quaternion_init_from_matrix")
	quaternion_init_from_matrix :: proc(q: ^Quaternion, m: ^Matrix) -> ^Quaternion ---
	// Initializes a #graphene_quaternion_t with the values from @src.
	@(link_name = "graphene_quaternion_init_from_quaternion")
	quaternion_init_from_quaternion :: proc(q: ^Quaternion, src: ^Quaternion) -> ^Quaternion ---
	// Initializes a #graphene_quaternion_t using the values of
	// the [Euler angles](http://en.wikipedia.org/wiki/Euler_angles)
	// on each axis.
	//
	// See also: graphene_quaternion_init_from_euler()
	@(link_name = "graphene_quaternion_init_from_radians")
	quaternion_init_from_radians :: proc(q: ^Quaternion, rad_x: c.float, rad_y: c.float, rad_z: c.float) -> ^Quaternion ---
	// Initializes a #graphene_quaternion_t with the values from @src.
	@(link_name = "graphene_quaternion_init_from_vec4")
	quaternion_init_from_vec4 :: proc(q: ^Quaternion, src: ^Vec4) -> ^Quaternion ---
	// Initializes a #graphene_quaternion_t using the identity
	// transformation.
	@(link_name = "graphene_quaternion_init_identity")
	quaternion_init_identity :: proc(q: ^Quaternion) -> ^Quaternion ---
	// Inverts a #graphene_quaternion_t, and returns the conjugate
	// quaternion of @q.
	@(link_name = "graphene_quaternion_invert")
	quaternion_invert_c :: proc(q: ^Quaternion, res: ^Quaternion) ---
	// Multiplies two #graphene_quaternion_t @a and @b.
	@(link_name = "graphene_quaternion_multiply")
	quaternion_multiply_c :: proc(a: ^Quaternion, b: ^Quaternion, res: ^Quaternion) ---
	// Normalizes a #graphene_quaternion_t.
	@(link_name = "graphene_quaternion_normalize")
	quaternion_normalize_c :: proc(q: ^Quaternion, res: ^Quaternion) ---
	// Scales all the elements of a #graphene_quaternion_t @q using
	// the given scalar factor.
	@(link_name = "graphene_quaternion_scale")
	quaternion_scale_c :: proc(q: ^Quaternion, factor: c.float, res: ^Quaternion) ---
	// Interpolates between the two given quaternions using a spherical
	// linear interpolation, or [SLERP](http://en.wikipedia.org/wiki/Slerp),
	// using the given interpolation @factor.
	@(link_name = "graphene_quaternion_slerp")
	quaternion_slerp_c :: proc(a: ^Quaternion, b: ^Quaternion, factor: c.float, res: ^Quaternion) ---
	// Converts a quaternion into an @angle, @axis pair.
	@(link_name = "graphene_quaternion_to_angle_vec3")
	quaternion_to_angle_vec3_c :: proc(q: ^Quaternion, angle: ^c.float, axis: ^Vec3) ---
	// Converts a #graphene_quaternion_t to its corresponding rotations
	// on the [Euler angles](http://en.wikipedia.org/wiki/Euler_angles)
	// on each axis.
	@(link_name = "graphene_quaternion_to_angles")
	quaternion_to_angles_c :: proc(q: ^Quaternion, deg_x: ^c.float, deg_y: ^c.float, deg_z: ^c.float) ---
	// Converts a quaternion into a transformation matrix expressing
	// the rotation defined by the #graphene_quaternion_t.
	@(link_name = "graphene_quaternion_to_matrix")
	quaternion_to_matrix_c :: proc(q: ^Quaternion, m: ^Matrix) ---
	// Converts a #graphene_quaternion_t to its corresponding rotations
	// on the [Euler angles](http://en.wikipedia.org/wiki/Euler_angles)
	// on each axis.
	@(link_name = "graphene_quaternion_to_radians")
	quaternion_to_radians_c :: proc(q: ^Quaternion, rad_x: ^c.float, rad_y: ^c.float, rad_z: ^c.float) ---
	// Copies the components of a #graphene_quaternion_t into a
	// #graphene_vec4_t.
	@(link_name = "graphene_quaternion_to_vec4")
	quaternion_to_vec4_c :: proc(q: ^Quaternion, res: ^Vec4) ---
	@(link_name = "graphene_ray_get_type")
	ray_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_ray_t structure.
	//
	// The contents of the returned structure are undefined.
	// return transfer: full, nullable: false
	@(link_name = "graphene_ray_alloc")
	ray_alloc :: proc() -> ^Ray ---
	// Checks whether the two given #graphene_ray_t are equal.
	@(link_name = "graphene_ray_equal")
	ray_equal :: proc(a: ^Ray, b: ^Ray) -> b32 ---
	// Frees the resources allocated by graphene_ray_alloc().
	@(link_name = "graphene_ray_free")
	ray_free :: proc(r: ^Ray) ---
	// Computes the point on the given #graphene_ray_t that is closest to the
	// given point @p.
	@(link_name = "graphene_ray_get_closest_point_to_point")
	ray_get_closest_point_to_point_c :: proc(r: ^Ray, p: ^Point3D, res: ^Point3D) ---
	// Retrieves the direction of the given #graphene_ray_t.
	@(link_name = "graphene_ray_get_direction")
	ray_get_direction_c :: proc(r: ^Ray, direction: ^Vec3) ---
	// Computes the distance of the origin of the given #graphene_ray_t from the
	// given plane.
	//
	// If the ray does not intersect the plane, this function returns `INFINITY`.
	@(link_name = "graphene_ray_get_distance_to_plane")
	ray_get_distance_to_plane :: proc(r: ^Ray, p: ^Plane) -> c.float ---
	// Computes the distance of the closest approach between the
	// given #graphene_ray_t @r and the point @p.
	//
	// The closest approach to a ray from a point is the distance
	// between the point and the projection of the point on the
	// ray itself.
	@(link_name = "graphene_ray_get_distance_to_point")
	ray_get_distance_to_point :: proc(r: ^Ray, p: ^Point3D) -> c.float ---
	// Retrieves the origin of the given #graphene_ray_t.
	@(link_name = "graphene_ray_get_origin")
	ray_get_origin_c :: proc(r: ^Ray, origin: ^Point3D) ---
	// Retrieves the coordinates of a point at the distance @t along the
	// given #graphene_ray_t.
	@(link_name = "graphene_ray_get_position_at")
	ray_get_position_at_c :: proc(r: ^Ray, t: c.float, position: ^Point3D) ---
	// Initializes the given #graphene_ray_t using the given @origin
	// and @direction values.
	@(link_name = "graphene_ray_init")
	ray_init :: proc(r: ^Ray, origin: ^Point3D, direction: ^Vec3) -> ^Ray ---
	// Initializes the given #graphene_ray_t using the origin and direction
	// values of another #graphene_ray_t.
	@(link_name = "graphene_ray_init_from_ray")
	ray_init_from_ray :: proc(r: ^Ray, src: ^Ray) -> ^Ray ---
	// Initializes the given #graphene_ray_t using the given vectors.
	@(link_name = "graphene_ray_init_from_vec3")
	ray_init_from_vec3 :: proc(r: ^Ray, origin: ^Vec3, direction: ^Vec3) -> ^Ray ---
	// Intersects the given #graphene_ray_t @r with the given
	// #graphene_box_t @b.
	@(link_name = "graphene_ray_intersect_box")
	ray_intersect_box_c :: proc(r: ^Ray, b: ^Box, t_out: ^c.float) -> RayIntersectionKind ---
	// Intersects the given #graphene_ray_t @r with the given
	// #graphene_sphere_t @s.
	@(link_name = "graphene_ray_intersect_sphere")
	ray_intersect_sphere_c :: proc(r: ^Ray, s: ^Sphere, t_out: ^c.float) -> RayIntersectionKind ---
	// Intersects the given #graphene_ray_t @r with the given
	// #graphene_triangle_t @t.
	@(link_name = "graphene_ray_intersect_triangle")
	ray_intersect_triangle_c :: proc(r: ^Ray, t: ^Triangle, t_out: ^c.float) -> RayIntersectionKind ---
	// Checks whether the given #graphene_ray_t @r intersects the
	// given #graphene_box_t @b.
	//
	// See also: graphene_ray_intersect_box()
	@(link_name = "graphene_ray_intersects_box")
	ray_intersects_box :: proc(r: ^Ray, b: ^Box) -> b32 ---
	// Checks if the given #graphene_ray_t @r intersects the
	// given #graphene_sphere_t @s.
	//
	// See also: graphene_ray_intersect_sphere()
	@(link_name = "graphene_ray_intersects_sphere")
	ray_intersects_sphere :: proc(r: ^Ray, s: ^Sphere) -> b32 ---
	// Checks whether the given #graphene_ray_t @r intersects the
	// given #graphene_triangle_t @b.
	//
	// See also: graphene_ray_intersect_triangle()
	@(link_name = "graphene_ray_intersects_triangle")
	ray_intersects_triangle :: proc(r: ^Ray, t: ^Triangle) -> b32 ---
	@(link_name = "graphene_rect_get_type")
	rect_get_type :: proc() -> c.size_t ---
	// Checks whether a #graphene_rect_t contains the given coordinates.
	@(link_name = "graphene_rect_contains_point")
	rect_contains_point :: proc(r: ^Rect, p: ^Point) -> b32 ---
	// Checks whether a #graphene_rect_t fully contains the given
	// rectangle.
	@(link_name = "graphene_rect_contains_rect")
	rect_contains_rect :: proc(a: ^Rect, b: ^Rect) -> b32 ---
	// Checks whether the two given rectangle are equal.
	@(link_name = "graphene_rect_equal")
	rect_equal :: proc(a: ^Rect, b: ^Rect) -> b32 ---
	// Expands a #graphene_rect_t to contain the given #graphene_point_t.
	@(link_name = "graphene_rect_expand")
	rect_expand_c :: proc(r: ^Rect, p: ^Point, res: ^Rect) ---
	// Frees the resources allocated by graphene_rect_alloc().
	@(link_name = "graphene_rect_free")
	rect_free :: proc(r: ^Rect) ---
	// Compute the area of given normalized rectangle.
	@(link_name = "graphene_rect_get_area")
	rect_get_area :: proc(r: ^Rect) -> c.float ---
	// Retrieves the coordinates of the bottom-left corner of the given rectangle.
	@(link_name = "graphene_rect_get_bottom_left")
	rect_get_bottom_left_c :: proc(r: ^Rect, p: ^Point) ---
	// Retrieves the coordinates of the bottom-right corner of the given rectangle.
	@(link_name = "graphene_rect_get_bottom_right")
	rect_get_bottom_right_c :: proc(r: ^Rect, p: ^Point) ---
	// Retrieves the coordinates of the center of the given rectangle.
	@(link_name = "graphene_rect_get_center")
	rect_get_center_c :: proc(r: ^Rect, p: ^Point) ---
	// Retrieves the normalized height of the given rectangle.
	@(link_name = "graphene_rect_get_height")
	rect_get_height :: proc(r: ^Rect) -> c.float ---
	// Retrieves the coordinates of the top-left corner of the given rectangle.
	@(link_name = "graphene_rect_get_top_left")
	rect_get_top_left_c :: proc(r: ^Rect, p: ^Point) ---
	// Retrieves the coordinates of the top-right corner of the given rectangle.
	@(link_name = "graphene_rect_get_top_right")
	rect_get_top_right_c :: proc(r: ^Rect, p: ^Point) ---
	// Computes the four vertices of a #graphene_rect_t.
	@(link_name = "graphene_rect_get_vertices")
	rect_get_vertices :: proc(r: ^Rect, vertices: ^[4]Vec2) ---
	// Retrieves the normalized width of the given rectangle.
	@(link_name = "graphene_rect_get_width")
	rect_get_width :: proc(r: ^Rect) -> c.float ---
	// Retrieves the normalized X coordinate of the origin of the given
	// rectangle.
	@(link_name = "graphene_rect_get_x")
	rect_get_x :: proc(r: ^Rect) -> c.float ---
	// Retrieves the normalized Y coordinate of the origin of the given
	// rectangle.
	@(link_name = "graphene_rect_get_y")
	rect_get_y :: proc(r: ^Rect) -> c.float ---
	// Initializes the given #graphene_rect_t with the given values.
	//
	// This function will implicitly normalize the #graphene_rect_t
	// before returning.
	@(link_name = "graphene_rect_init")
	rect_init :: proc(r: ^Rect, x: c.float, y: c.float, width: c.float, height: c.float) -> ^Rect ---
	// Initializes @r using the given @src rectangle.
	//
	// This function will implicitly normalize the #graphene_rect_t
	// before returning.
	@(link_name = "graphene_rect_init_from_rect")
	rect_init_from_rect :: proc(r: ^Rect, src: ^Rect) -> ^Rect ---
	// Changes the given rectangle to be smaller, or larger depending on the
	// given inset parameters.
	//
	// To create an inset rectangle, use positive @d_x or @d_y values; to
	// create a larger, encompassing rectangle, use negative @d_x or @d_y
	// values.
	//
	// The origin of the rectangle is offset by @d_x and @d_y, while the size
	// is adjusted by `(2 * @d_x, 2 * @d_y)`. If @d_x and @d_y are positive
	// values, the size of the rectangle is decreased; if @d_x and @d_y are
	// negative values, the size of the rectangle is increased.
	//
	// If the size of the resulting inset rectangle has a negative width or
	// height then the size will be set to zero.
	@(link_name = "graphene_rect_inset")
	rect_inset :: proc(r: ^Rect, d_x: c.float, d_y: c.float) -> ^Rect ---
	// Changes the given rectangle to be smaller, or larger depending on the
	// given inset parameters.
	//
	// To create an inset rectangle, use positive @d_x or @d_y values; to
	// create a larger, encompassing rectangle, use negative @d_x or @d_y
	// values.
	//
	// The origin of the rectangle is offset by @d_x and @d_y, while the size
	// is adjusted by `(2 * @d_x, 2 * @d_y)`. If @d_x and @d_y are positive
	// values, the size of the rectangle is decreased; if @d_x and @d_y are
	// negative values, the size of the rectangle is increased.
	//
	// If the size of the resulting inset rectangle has a negative width or
	// height then the size will be set to zero.
	@(link_name = "graphene_rect_inset_r")
	rect_inset_r_c :: proc(r: ^Rect, d_x: c.float, d_y: c.float, res: ^Rect) ---
	// Linearly interpolates the origin and size of the two given
	// rectangles.
	@(link_name = "graphene_rect_interpolate")
	rect_interpolate_c :: proc(a: ^Rect, b: ^Rect, factor: c.double, res: ^Rect) ---
	// Computes the intersection of the two given rectangles.
	//
	// ![](rectangle-intersection.png)
	//
	// The intersection in the image above is the blue outline.
	//
	// If the two rectangles do not intersect, @res will contain
	// a degenerate rectangle with origin in (0, 0) and a size of 0.
	@(link_name = "graphene_rect_intersection")
	rect_intersection_c :: proc(a: ^Rect, b: ^Rect, res: ^Rect) -> b32 ---
	// Normalizes the passed rectangle.
	//
	// This function ensures that the size of the rectangle is made of
	// positive values, and that the origin is the top-left corner of
	// the rectangle.
	@(link_name = "graphene_rect_normalize")
	rect_normalize :: proc(r: ^Rect) -> ^Rect ---
	// Normalizes the passed rectangle.
	//
	// This function ensures that the size of the rectangle is made of
	// positive values, and that the origin is in the top-left corner
	// of the rectangle.
	@(link_name = "graphene_rect_normalize_r")
	rect_normalize_r_c :: proc(r: ^Rect, res: ^Rect) ---
	// Offsets the origin by @d_x and @d_y.
	//
	// The size of the rectangle is unchanged.
	@(link_name = "graphene_rect_offset")
	rect_offset :: proc(r: ^Rect, d_x: c.float, d_y: c.float) -> ^Rect ---
	// Offsets the origin of the given rectangle by @d_x and @d_y.
	//
	// The size of the rectangle is left unchanged.
	@(link_name = "graphene_rect_offset_r")
	rect_offset_r_c :: proc(r: ^Rect, d_x: c.float, d_y: c.float, res: ^Rect) ---
	// Rounds the origin and size of the given rectangle to
	// their nearest integer values; the rounding is guaranteed
	// to be large enough to have an area bigger or equal to the
	// original rectangle, but might not fully contain its extents.
	// Use graphene_rect_round_extents() in case you need to round
	// to a rectangle that covers fully the original one.
	//
	// This function is the equivalent of calling `floor` on
	// the coordinates of the origin, and `ceil` on the size.
	@(link_name = "graphene_rect_round")
	rect_round_c :: proc(r: ^Rect, res: ^Rect) ---
	// Rounds the origin of the given rectangle to its nearest
	// integer value and and recompute the size so that the
	// rectangle is large enough to contain all the conrners
	// of the original rectangle.
	//
	// This function is the equivalent of calling `floor` on
	// the coordinates of the origin, and recomputing the size
	// calling `ceil` on the bottom-right coordinates.
	//
	// If you want to be sure that the rounded rectangle
	// completely covers the area that was covered by the
	// original rectangle — i.e. you want to cover the area
	// including all its corners — this function will make sure
	// that the size is recomputed taking into account the ceiling
	// of the coordinates of the bottom-right corner.
	// If the difference between the original coordinates and the
	// coordinates of the rounded rectangle is greater than the
	// difference between the original size and and the rounded
	// size, then the move of the origin would not be compensated
	// by a move in the anti-origin, leaving the corners of the
	// original rectangle outside the rounded one.
	@(link_name = "graphene_rect_round_extents")
	rect_round_extents_c :: proc(r: ^Rect, res: ^Rect) ---
	// Rounds the origin and the size of the given rectangle to
	// their nearest integer values; the rounding is guaranteed
	// to be large enough to contain the original rectangle.
	@(link_name = "graphene_rect_round_to_pixel")
	rect_round_to_pixel :: proc(r: ^Rect) -> ^Rect ---
	// Scales the size and origin of a rectangle horizontaly by @s_h,
	// and vertically by @s_v. The result @res is normalized.
	@(link_name = "graphene_rect_scale")
	rect_scale_c :: proc(r: ^Rect, s_h: c.float, s_v: c.float, res: ^Rect) ---
	// Computes the union of the two given rectangles.
	//
	// ![](rectangle-union.png)
	//
	// The union in the image above is the blue outline.
	@(link_name = "graphene_rect_union")
	rect_union_c :: proc(a: ^Rect, b: ^Rect, res: ^Rect) ---
	@(link_name = "graphene_size_get_type")
	size_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_size_t.
	//
	// The contents of the returned value are undefined.
	// return transfer: full, nullable: false
	@(link_name = "graphene_size_alloc")
	size_alloc :: proc() -> ^Size ---
	// Checks whether the two give #graphene_size_t are equal.
	@(link_name = "graphene_size_equal")
	size_equal :: proc(a: ^Size, b: ^Size) -> b32 ---
	// Frees the resources allocated by graphene_size_alloc().
	@(link_name = "graphene_size_free")
	size_free :: proc(s: ^Size) ---
	// Initializes a #graphene_size_t using the given @width and @height.
	@(link_name = "graphene_size_init")
	size_init :: proc(s: ^Size, width: c.float, height: c.float) -> ^Size ---
	// Initializes a #graphene_size_t using the width and height of
	// the given @src.
	@(link_name = "graphene_size_init_from_size")
	size_init_from_size :: proc(s: ^Size, src: ^Size) -> ^Size ---
	// Linearly interpolates the two given #graphene_size_t using the given
	// interpolation @factor.
	@(link_name = "graphene_size_interpolate")
	size_interpolate_c :: proc(a: ^Size, b: ^Size, factor: c.double, res: ^Size) ---
	// Scales the components of a #graphene_size_t using the given @factor.
	@(link_name = "graphene_size_scale")
	size_scale_c :: proc(s: ^Size, factor: c.float, res: ^Size) ---
	@(link_name = "graphene_sphere_get_type")
	sphere_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_sphere_t.
	//
	// The contents of the newly allocated structure are undefined.
	// return transfer: full, nullable: false
	@(link_name = "graphene_sphere_alloc")
	sphere_alloc :: proc() -> ^Sphere ---
	// Checks whether the given @point is contained in the volume
	// of a #graphene_sphere_t.
	@(link_name = "graphene_sphere_contains_point")
	sphere_contains_point :: proc(s: ^Sphere, point: ^Point3D) -> b32 ---
	// Computes the distance of the given @point from the surface of
	// a #graphene_sphere_t.
	@(link_name = "graphene_sphere_distance")
	sphere_distance :: proc(s: ^Sphere, point: ^Point3D) -> c.float ---
	// Checks whether two #graphene_sphere_t are equal.
	@(link_name = "graphene_sphere_equal")
	sphere_equal :: proc(a: ^Sphere, b: ^Sphere) -> b32 ---
	// Frees the resources allocated by graphene_sphere_alloc().
	@(link_name = "graphene_sphere_free")
	sphere_free :: proc(s: ^Sphere) ---
	// Computes the bounding box capable of containing the
	// given #graphene_sphere_t.
	@(link_name = "graphene_sphere_get_bounding_box")
	sphere_get_bounding_box_c :: proc(s: ^Sphere, box: ^Box) ---
	// Retrieves the coordinates of the center of a #graphene_sphere_t.
	@(link_name = "graphene_sphere_get_center")
	sphere_get_center_c :: proc(s: ^Sphere, center: ^Point3D) ---
	// Retrieves the radius of a #graphene_sphere_t.
	@(link_name = "graphene_sphere_get_radius")
	sphere_get_radius :: proc(s: ^Sphere) -> c.float ---
	// Initializes the given #graphene_sphere_t with the given @center and @radius.
	@(link_name = "graphene_sphere_init")
	sphere_init :: proc(s: ^Sphere, center: ^Point3D, radius: c.float) -> ^Sphere ---
	// Initializes the given #graphene_sphere_t using the given array
	// of 3D coordinates so that the sphere includes them.
	//
	// The center of the sphere can either be specified, or will be center
	// of the 3D volume that encompasses all @points.
	@(link_name = "graphene_sphere_init_from_points")
	sphere_init_from_points_c :: proc(s: ^Sphere, n_points: c.uint, points: [^]Point3D, center: ^Point3D) -> ^Sphere ---
	// Initializes the given #graphene_sphere_t using the given array
	// of 3D coordinates so that the sphere includes them.
	//
	// The center of the sphere can either be specified, or will be center
	// of the 3D volume that encompasses all @vectors.
	@(link_name = "graphene_sphere_init_from_vectors")
	sphere_init_from_vectors_c :: proc(s: ^Sphere, n_vectors: c.uint, vectors: [^]Vec3, center: ^Point3D) -> ^Sphere ---
	// Checks whether the sphere has a zero radius.
	@(link_name = "graphene_sphere_is_empty")
	sphere_is_empty :: proc(s: ^Sphere) -> b32 ---
	// Translates the center of the given #graphene_sphere_t using the @point
	// coordinates as the delta of the translation.
	@(link_name = "graphene_sphere_translate")
	sphere_translate_c :: proc(s: ^Sphere, point: ^Point3D, res: ^Sphere) ---
	@(link_name = "graphene_triangle_get_type")
	triangle_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_triangle_t.
	//
	// The contents of the returned structure are undefined.
	// return transfer: full, nullable: false
	@(link_name = "graphene_triangle_alloc")
	triangle_alloc :: proc() -> ^Triangle ---
	// Checks whether the given triangle @t contains the point @p.
	@(link_name = "graphene_triangle_contains_point")
	triangle_contains_point :: proc(t: ^Triangle, p: ^Point3D) -> b32 ---
	// Checks whether the two given #graphene_triangle_t are equal.
	@(link_name = "graphene_triangle_equal")
	triangle_equal :: proc(a: ^Triangle, b: ^Triangle) -> b32 ---
	// Frees the resources allocated by graphene_triangle_alloc().
	@(link_name = "graphene_triangle_free")
	triangle_free :: proc(t: ^Triangle) ---
	// Computes the area of the given #graphene_triangle_t.
	@(link_name = "graphene_triangle_get_area")
	triangle_get_area :: proc(t: ^Triangle) -> c.float ---
	// Computes the [barycentric coordinates](http://en.wikipedia.org/wiki/Barycentric_coordinate_system)
	// of the given point @p.
	//
	// The point @p must lie on the same plane as the triangle @t; if the
	// point is not coplanar, the result of this function is undefined.
	//
	// If we place the origin in the coordinates of the triangle's A point,
	// the barycentric coordinates are `u`, which is on the AC vector; and `v`
	// which is on the AB vector:
	//
	// ![](triangle-barycentric.png)
	//
	// The returned #graphene_vec2_t contains the following values, in order:
	//
	//  - `res.x = u`
	//  - `res.y = v`
	@(link_name = "graphene_triangle_get_barycoords")
	triangle_get_barycoords_c :: proc(t: ^Triangle, p: ^Point3D, res: ^Vec2) -> b32 ---
	// Computes the bounding box of the given #graphene_triangle_t.
	@(link_name = "graphene_triangle_get_bounding_box")
	triangle_get_bounding_box_c :: proc(t: ^Triangle, res: ^Box) ---
	// Computes the coordinates of the midpoint of the given #graphene_triangle_t.
	//
	// The midpoint G is the [centroid](https://en.wikipedia.org/wiki/Centroid#Triangle_centroid)
	// of the triangle, i.e. the intersection of its medians.
	@(link_name = "graphene_triangle_get_midpoint")
	triangle_get_midpoint_c :: proc(t: ^Triangle, res: ^Point3D) ---
	// Computes the normal vector of the given #graphene_triangle_t.
	@(link_name = "graphene_triangle_get_normal")
	triangle_get_normal_c :: proc(t: ^Triangle, res: ^Vec3) ---
	// Computes the plane based on the vertices of the given #graphene_triangle_t.
	@(link_name = "graphene_triangle_get_plane")
	triangle_get_plane_c :: proc(t: ^Triangle, res: ^Plane) ---
	// Retrieves the three vertices of the given #graphene_triangle_t and returns
	// their coordinates as #graphene_point3d_t.
	@(link_name = "graphene_triangle_get_points")
	triangle_get_points_c :: proc(t: ^Triangle, a: ^Point3D, b: ^Point3D, c_: ^Point3D) ---
	// Computes the UV coordinates of the given point @p.
	//
	// The point @p must lie on the same plane as the triangle @t; if the point
	// is not coplanar, the result of this function is undefined. If @p is %NULL,
	// the point will be set in (0, 0, 0).
	//
	// The UV coordinates will be placed in the @res vector:
	//
	//  - `res.x = u`
	//  - `res.y = v`
	//
	// See also: graphene_triangle_get_barycoords()
	@(link_name = "graphene_triangle_get_uv")
	triangle_get_uv_c :: proc(t: ^Triangle, p: ^Point3D, uv_a: ^Vec2, uv_b: ^Vec2, uv_c: ^Vec2, res: ^Vec2) -> b32 ---
	// Retrieves the three vertices of the given #graphene_triangle_t.
	@(link_name = "graphene_triangle_get_vertices")
	triangle_get_vertices_c :: proc(t: ^Triangle, a: ^Vec3, b: ^Vec3, c_: ^Vec3) ---
	// Initializes a #graphene_triangle_t using the three given arrays
	// of floating point values, each representing the coordinates of
	// a point in 3D space.
	@(link_name = "graphene_triangle_init_from_float")
	triangle_init_from_float :: proc(t: ^Triangle, a: ^[3]c.float, b: ^[3]c.float, c_: ^[3]c.float) -> ^Triangle ---
	// Initializes a #graphene_triangle_t using the three given 3D points.
	@(link_name = "graphene_triangle_init_from_point3d")
	triangle_init_from_point3d :: proc(t: ^Triangle, a: ^Point3D, b: ^Point3D, c_: ^Point3D) -> ^Triangle ---
	// Initializes a #graphene_triangle_t using the three given vectors.
	@(link_name = "graphene_triangle_init_from_vec3")
	triangle_init_from_vec3 :: proc(t: ^Triangle, a: ^Vec3, b: ^Vec3, c_: ^Vec3) -> ^Triangle ---
	@(link_name = "graphene_vec2_get_type")
	vec2_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_vec2_t structure.
	//
	// The contents of the returned structure are undefined.
	//
	// Use graphene_vec2_init() to initialize the vector.
	// return transfer: full, nullable: false
	@(link_name = "graphene_vec2_alloc")
	vec2_alloc :: proc() -> ^Vec2 ---
	// Adds each component of the two passed vectors and places
	// each result into the components of @res.
	@(link_name = "graphene_vec2_add")
	vec2_add_c :: proc(a: ^Vec2, b: ^Vec2, res: ^Vec2) ---
	// Divides each component of the first operand @a by the corresponding
	// component of the second operand @b, and places the results into the
	// vector @res.
	@(link_name = "graphene_vec2_divide")
	vec2_divide_c :: proc(a: ^Vec2, b: ^Vec2, res: ^Vec2) ---
	// Computes the dot product of the two given vectors.
	@(link_name = "graphene_vec2_dot")
	vec2_dot :: proc(a: ^Vec2, b: ^Vec2) -> c.float ---
	// Checks whether the two given #graphene_vec2_t are equal.
	@(link_name = "graphene_vec2_equal")
	vec2_equal :: proc(v1: ^Vec2, v2: ^Vec2) -> b32 ---
	// Frees the resources allocated by @v
	@(link_name = "graphene_vec2_free")
	vec2_free :: proc(v: ^Vec2) ---
	// Retrieves the X component of the #graphene_vec2_t.
	@(link_name = "graphene_vec2_get_x")
	vec2_get_x :: proc(v: ^Vec2) -> c.float ---
	// Retrieves the Y component of the #graphene_vec2_t.
	@(link_name = "graphene_vec2_get_y")
	vec2_get_y :: proc(v: ^Vec2) -> c.float ---
	// Initializes a #graphene_vec2_t using the given values.
	//
	// This function can be called multiple times.
	@(link_name = "graphene_vec2_init")
	vec2_init :: proc(v: ^Vec2, x: c.float, y: c.float) -> ^Vec2 ---
	// Initializes @v with the contents of the given array.
	@(link_name = "graphene_vec2_init_from_float")
	vec2_init_from_float :: proc(v: ^Vec2, src: ^[2]c.float) -> ^Vec2 ---
	// Copies the contents of @src into @v.
	@(link_name = "graphene_vec2_init_from_vec2")
	vec2_init_from_vec2 :: proc(v: ^Vec2, src: ^Vec2) -> ^Vec2 ---
	// Linearly interpolates @v1 and @v2 using the given @factor.
	@(link_name = "graphene_vec2_interpolate")
	vec2_interpolate_c :: proc(v1: ^Vec2, v2: ^Vec2, factor: c.double, res: ^Vec2) ---
	// Computes the length of the given vector.
	@(link_name = "graphene_vec2_length")
	vec2_length :: proc(v: ^Vec2) -> c.float ---
	// Compares the two given vectors and places the maximum
	// values of each component into @res.
	@(link_name = "graphene_vec2_max")
	vec2_max_c :: proc(a: ^Vec2, b: ^Vec2, res: ^Vec2) ---
	// Compares the two given vectors and places the minimum
	// values of each component into @res.
	@(link_name = "graphene_vec2_min")
	vec2_min_c :: proc(a: ^Vec2, b: ^Vec2, res: ^Vec2) ---
	// Multiplies each component of the two passed vectors and places
	// each result into the components of @res.
	@(link_name = "graphene_vec2_multiply")
	vec2_multiply_c :: proc(a: ^Vec2, b: ^Vec2, res: ^Vec2) ---
	// Compares the two given #graphene_vec2_t vectors and checks
	// whether their values are within the given @epsilon.
	@(link_name = "graphene_vec2_near")
	vec2_near :: proc(v1: ^Vec2, v2: ^Vec2, epsilon: c.float) -> b32 ---
	// Negates the given #graphene_vec2_t.
	@(link_name = "graphene_vec2_negate")
	vec2_negate_c :: proc(v: ^Vec2, res: ^Vec2) ---
	// Computes the normalized vector for the given vector @v.
	@(link_name = "graphene_vec2_normalize")
	vec2_normalize_c :: proc(v: ^Vec2, res: ^Vec2) ---
	// Multiplies all components of the given vector with the given scalar @factor.
	@(link_name = "graphene_vec2_scale")
	vec2_scale_c :: proc(v: ^Vec2, factor: c.float, res: ^Vec2) ---
	// Subtracts from each component of the first operand @a the
	// corresponding component of the second operand @b and places
	// each result into the components of @res.
	@(link_name = "graphene_vec2_subtract")
	vec2_subtract_c :: proc(a: ^Vec2, b: ^Vec2, res: ^Vec2) ---
	// Stores the components of @v into an array.
	@(link_name = "graphene_vec2_to_float")
	vec2_to_float :: proc(v: ^Vec2, dest: ^[2]c.float) ---
	@(link_name = "graphene_vec3_get_type")
	vec3_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_vec3_t structure.
	//
	// The contents of the returned structure are undefined.
	//
	// Use graphene_vec3_init() to initialize the vector.
	// return transfer: full, nullable: false
	@(link_name = "graphene_vec3_alloc")
	vec3_alloc :: proc() -> ^Vec3 ---
	// Adds each component of the two given vectors.
	@(link_name = "graphene_vec3_add")
	vec3_add_c :: proc(a: ^Vec3, b: ^Vec3, res: ^Vec3) ---
	// Computes the cross product of the two given vectors.
	@(link_name = "graphene_vec3_cross")
	vec3_cross_c :: proc(a: ^Vec3, b: ^Vec3, res: ^Vec3) ---
	// Divides each component of the first operand @a by the corresponding
	// component of the second operand @b, and places the results into the
	// vector @res.
	@(link_name = "graphene_vec3_divide")
	vec3_divide_c :: proc(a: ^Vec3, b: ^Vec3, res: ^Vec3) ---
	// Computes the dot product of the two given vectors.
	@(link_name = "graphene_vec3_dot")
	vec3_dot :: proc(a: ^Vec3, b: ^Vec3) -> c.float ---
	// Checks whether the two given #graphene_vec3_t are equal.
	@(link_name = "graphene_vec3_equal")
	vec3_equal :: proc(v1: ^Vec3, v2: ^Vec3) -> b32 ---
	// Frees the resources allocated by @v
	@(link_name = "graphene_vec3_free")
	vec3_free :: proc(v: ^Vec3) ---
	// Retrieves the first component of the given vector @v.
	@(link_name = "graphene_vec3_get_x")
	vec3_get_x :: proc(v: ^Vec3) -> c.float ---
	// Creates a #graphene_vec2_t that contains the first and second
	// components of the given #graphene_vec3_t.
	@(link_name = "graphene_vec3_get_xy")
	vec3_get_xy_c :: proc(v: ^Vec3, res: ^Vec2) ---
	// Creates a #graphene_vec3_t that contains the first two components of
	// the given #graphene_vec3_t, and the third component set to 0.
	@(link_name = "graphene_vec3_get_xy0")
	vec3_get_xy0_c :: proc(v: ^Vec3, res: ^Vec3) ---
	// Converts a #graphene_vec3_t in a #graphene_vec4_t using 0.0
	// as the value for the fourth component of the resulting vector.
	@(link_name = "graphene_vec3_get_xyz0")
	vec3_get_xyz0_c :: proc(v: ^Vec3, res: ^Vec4) ---
	// Converts a #graphene_vec3_t in a #graphene_vec4_t using 1.0
	// as the value for the fourth component of the resulting vector.
	@(link_name = "graphene_vec3_get_xyz1")
	vec3_get_xyz1_c :: proc(v: ^Vec3, res: ^Vec4) ---
	// Converts a #graphene_vec3_t in a #graphene_vec4_t using @w as
	// the value of the fourth component of the resulting vector.
	@(link_name = "graphene_vec3_get_xyzw")
	vec3_get_xyzw_c :: proc(v: ^Vec3, w: c.float, res: ^Vec4) ---
	// Retrieves the second component of the given vector @v.
	@(link_name = "graphene_vec3_get_y")
	vec3_get_y :: proc(v: ^Vec3) -> c.float ---
	// Retrieves the third component of the given vector @v.
	@(link_name = "graphene_vec3_get_z")
	vec3_get_z :: proc(v: ^Vec3) -> c.float ---
	// Initializes a #graphene_vec3_t using the given values.
	//
	// This function can be called multiple times.
	@(link_name = "graphene_vec3_init")
	vec3_init :: proc(v: ^Vec3, x: c.float, y: c.float, z: c.float) -> ^Vec3 ---
	// Initializes a #graphene_vec3_t with the values from an array.
	@(link_name = "graphene_vec3_init_from_float")
	vec3_init_from_float :: proc(v: ^Vec3, src: ^[3]c.float) -> ^Vec3 ---
	// Initializes a #graphene_vec3_t with the values of another
	// #graphene_vec3_t.
	@(link_name = "graphene_vec3_init_from_vec3")
	vec3_init_from_vec3 :: proc(v: ^Vec3, src: ^Vec3) -> ^Vec3 ---
	// Linearly interpolates @v1 and @v2 using the given @factor.
	@(link_name = "graphene_vec3_interpolate")
	vec3_interpolate_c :: proc(v1: ^Vec3, v2: ^Vec3, factor: c.double, res: ^Vec3) ---
	// Retrieves the length of the given vector @v.
	@(link_name = "graphene_vec3_length")
	vec3_length :: proc(v: ^Vec3) -> c.float ---
	// Compares each component of the two given vectors and creates a
	// vector that contains the maximum values.
	@(link_name = "graphene_vec3_max")
	vec3_max_c :: proc(a: ^Vec3, b: ^Vec3, res: ^Vec3) ---
	// Compares each component of the two given vectors and creates a
	// vector that contains the minimum values.
	@(link_name = "graphene_vec3_min")
	vec3_min_c :: proc(a: ^Vec3, b: ^Vec3, res: ^Vec3) ---
	// Multiplies each component of the two given vectors.
	@(link_name = "graphene_vec3_multiply")
	vec3_multiply_c :: proc(a: ^Vec3, b: ^Vec3, res: ^Vec3) ---
	// Compares the two given #graphene_vec3_t vectors and checks
	// whether their values are within the given @epsilon.
	@(link_name = "graphene_vec3_near")
	vec3_near :: proc(v1: ^Vec3, v2: ^Vec3, epsilon: c.float) -> b32 ---
	// Negates the given #graphene_vec3_t.
	@(link_name = "graphene_vec3_negate")
	vec3_negate_c :: proc(v: ^Vec3, res: ^Vec3) ---
	// Normalizes the given #graphene_vec3_t.
	@(link_name = "graphene_vec3_normalize")
	vec3_normalize_c :: proc(v: ^Vec3, res: ^Vec3) ---
	// Multiplies all components of the given vector with the given scalar @factor.
	@(link_name = "graphene_vec3_scale")
	vec3_scale_c :: proc(v: ^Vec3, factor: c.float, res: ^Vec3) ---
	// Subtracts from each component of the first operand @a the
	// corresponding component of the second operand @b and places
	// each result into the components of @res.
	@(link_name = "graphene_vec3_subtract")
	vec3_subtract_c :: proc(a: ^Vec3, b: ^Vec3, res: ^Vec3) ---
	// Copies the components of a #graphene_vec3_t into the given array.
	@(link_name = "graphene_vec3_to_float")
	vec3_to_float :: proc(v: ^Vec3, dest: ^[3]c.float) ---
	@(link_name = "graphene_vec4_get_type")
	vec4_get_type :: proc() -> c.size_t ---
	// Allocates a new #graphene_vec4_t structure.
	//
	// The contents of the returned structure are undefined.
	//
	// Use graphene_vec4_init() to initialize the vector.
	// return transfer: full, nullable: false
	@(link_name = "graphene_vec4_alloc")
	vec4_alloc :: proc() -> ^Vec4 ---
	// Adds each component of the two given vectors.
	@(link_name = "graphene_vec4_add")
	vec4_add_c :: proc(a: ^Vec4, b: ^Vec4, res: ^Vec4) ---
	// Divides each component of the first operand @a by the corresponding
	// component of the second operand @b, and places the results into the
	// vector @res.
	@(link_name = "graphene_vec4_divide")
	vec4_divide_c :: proc(a: ^Vec4, b: ^Vec4, res: ^Vec4) ---
	// Computes the dot product of the two given vectors.
	@(link_name = "graphene_vec4_dot")
	vec4_dot :: proc(a: ^Vec4, b: ^Vec4) -> c.float ---
	// Checks whether the two given #graphene_vec4_t are equal.
	@(link_name = "graphene_vec4_equal")
	vec4_equal :: proc(v1: ^Vec4, v2: ^Vec4) -> b32 ---
	// Frees the resources allocated by @v
	@(link_name = "graphene_vec4_free")
	vec4_free :: proc(v: ^Vec4) ---
	// Retrieves the value of the fourth component of the given #graphene_vec4_t.
	@(link_name = "graphene_vec4_get_w")
	vec4_get_w :: proc(v: ^Vec4) -> c.float ---
	// Retrieves the value of the first component of the given #graphene_vec4_t.
	@(link_name = "graphene_vec4_get_x")
	vec4_get_x :: proc(v: ^Vec4) -> c.float ---
	// Creates a #graphene_vec2_t that contains the first two components
	// of the given #graphene_vec4_t.
	@(link_name = "graphene_vec4_get_xy")
	vec4_get_xy_c :: proc(v: ^Vec4, res: ^Vec2) ---
	// Creates a #graphene_vec3_t that contains the first three components
	// of the given #graphene_vec4_t.
	@(link_name = "graphene_vec4_get_xyz")
	vec4_get_xyz_c :: proc(v: ^Vec4, res: ^Vec3) ---
	// Retrieves the value of the second component of the given #graphene_vec4_t.
	@(link_name = "graphene_vec4_get_y")
	vec4_get_y :: proc(v: ^Vec4) -> c.float ---
	// Retrieves the value of the third component of the given #graphene_vec4_t.
	@(link_name = "graphene_vec4_get_z")
	vec4_get_z :: proc(v: ^Vec4) -> c.float ---
	// Initializes a #graphene_vec4_t using the given values.
	//
	// This function can be called multiple times.
	@(link_name = "graphene_vec4_init")
	vec4_init :: proc(v: ^Vec4, x: c.float, y: c.float, z: c.float, w: c.float) -> ^Vec4 ---
	// Initializes a #graphene_vec4_t with the values inside the given array.
	@(link_name = "graphene_vec4_init_from_float")
	vec4_init_from_float :: proc(v: ^Vec4, src: ^[4]c.float) -> ^Vec4 ---
	// Initializes a #graphene_vec4_t using the components of a
	// #graphene_vec2_t and the values of @z and @w.
	@(link_name = "graphene_vec4_init_from_vec2")
	vec4_init_from_vec2 :: proc(v: ^Vec4, src: ^Vec2, z: c.float, w: c.float) -> ^Vec4 ---
	// Initializes a #graphene_vec4_t using the components of a
	// #graphene_vec3_t and the value of @w.
	@(link_name = "graphene_vec4_init_from_vec3")
	vec4_init_from_vec3 :: proc(v: ^Vec4, src: ^Vec3, w: c.float) -> ^Vec4 ---
	// Initializes a #graphene_vec4_t using the components of
	// another #graphene_vec4_t.
	@(link_name = "graphene_vec4_init_from_vec4")
	vec4_init_from_vec4 :: proc(v: ^Vec4, src: ^Vec4) -> ^Vec4 ---
	// Linearly interpolates @v1 and @v2 using the given @factor.
	@(link_name = "graphene_vec4_interpolate")
	vec4_interpolate_c :: proc(v1: ^Vec4, v2: ^Vec4, factor: c.double, res: ^Vec4) ---
	// Computes the length of the given #graphene_vec4_t.
	@(link_name = "graphene_vec4_length")
	vec4_length :: proc(v: ^Vec4) -> c.float ---
	// Compares each component of the two given vectors and creates a
	// vector that contains the maximum values.
	@(link_name = "graphene_vec4_max")
	vec4_max_c :: proc(a: ^Vec4, b: ^Vec4, res: ^Vec4) ---
	// Compares each component of the two given vectors and creates a
	// vector that contains the minimum values.
	@(link_name = "graphene_vec4_min")
	vec4_min_c :: proc(a: ^Vec4, b: ^Vec4, res: ^Vec4) ---
	// Multiplies each component of the two given vectors.
	@(link_name = "graphene_vec4_multiply")
	vec4_multiply_c :: proc(a: ^Vec4, b: ^Vec4, res: ^Vec4) ---
	// Compares the two given #graphene_vec4_t vectors and checks
	// whether their values are within the given @epsilon.
	@(link_name = "graphene_vec4_near")
	vec4_near :: proc(v1: ^Vec4, v2: ^Vec4, epsilon: c.float) -> b32 ---
	// Negates the given #graphene_vec4_t.
	@(link_name = "graphene_vec4_negate")
	vec4_negate_c :: proc(v: ^Vec4, res: ^Vec4) ---
	// Normalizes the given #graphene_vec4_t.
	@(link_name = "graphene_vec4_normalize")
	vec4_normalize_c :: proc(v: ^Vec4, res: ^Vec4) ---
	// Multiplies all components of the given vector with the given scalar @factor.
	@(link_name = "graphene_vec4_scale")
	vec4_scale_c :: proc(v: ^Vec4, factor: c.float, res: ^Vec4) ---
	// Subtracts from each component of the first operand @a the
	// corresponding component of the second operand @b and places
	// each result into the components of @res.
	@(link_name = "graphene_vec4_subtract")
	vec4_subtract_c :: proc(a: ^Vec4, b: ^Vec4, res: ^Vec4) ---
	// Stores the components of the given #graphene_vec4_t into an array
	// of floating point values.
	@(link_name = "graphene_vec4_to_float")
	vec4_to_float :: proc(v: ^Vec4, dest: ^[4]c.float) ---
}

box_expand_vals :: proc(box: ^Box, point: ^Point3D) -> Box {
	out_res: Box
	box_expand_c(box, point, &out_res)
	return out_res
}
box_expand :: proc {
	box_expand_c,
	box_expand_vals,
}
box_expand_scalar_vals :: proc(box: ^Box, scalar: c.float) -> Box {
	out_res: Box
	box_expand_scalar_c(box, scalar, &out_res)
	return out_res
}
box_expand_scalar :: proc {
	box_expand_scalar_c,
	box_expand_scalar_vals,
}
box_expand_vec3_vals :: proc(box: ^Box, vec: ^Vec3) -> Box {
	out_res: Box
	box_expand_vec3_c(box, vec, &out_res)
	return out_res
}
box_expand_vec3 :: proc {
	box_expand_vec3_c,
	box_expand_vec3_vals,
}
box_get_bounding_sphere_vals :: proc(box: ^Box) -> Sphere {
	out_sphere: Sphere
	box_get_bounding_sphere_c(box, &out_sphere)
	return out_sphere
}
box_get_bounding_sphere :: proc {
	box_get_bounding_sphere_c,
	box_get_bounding_sphere_vals,
}
box_get_center_vals :: proc(box: ^Box) -> Point3D {
	out_center: Point3D
	box_get_center_c(box, &out_center)
	return out_center
}
box_get_center :: proc {
	box_get_center_c,
	box_get_center_vals,
}
box_get_max_vals :: proc(box: ^Box) -> Point3D {
	out_max_: Point3D
	box_get_max_c(box, &out_max_)
	return out_max_
}
box_get_max :: proc {
	box_get_max_c,
	box_get_max_vals,
}
box_get_min_vals :: proc(box: ^Box) -> Point3D {
	out_min_: Point3D
	box_get_min_c(box, &out_min_)
	return out_min_
}
box_get_min :: proc {
	box_get_min_c,
	box_get_min_vals,
}
box_get_size_vals :: proc(box: ^Box) -> Vec3 {
	out_size: Vec3
	box_get_size_c(box, &out_size)
	return out_size
}
box_get_size :: proc {
	box_get_size_c,
	box_get_size_vals,
}
box_init_from_points_slice :: proc(box: ^Box, points: []Point3D) -> ^Box {
	return box_init_from_points_c(box, c.uint(len(points)), raw_data(points))
}
box_init_from_points :: proc {
	box_init_from_points_c,
	box_init_from_points_slice,
}
box_init_from_vectors_slice :: proc(box: ^Box, vectors: []Vec3) -> ^Box {
	return box_init_from_vectors_c(box, c.uint(len(vectors)), raw_data(vectors))
}
box_init_from_vectors :: proc {
	box_init_from_vectors_c,
	box_init_from_vectors_slice,
}
box_intersection_vals :: proc(a: ^Box, b: ^Box) -> (Box, bool) {
	out_res: Box
	res := box_intersection_c(a, b, &out_res)
	return out_res, bool(res)
}
box_intersection :: proc {
	box_intersection_c,
	box_intersection_vals,
}
box_union_vals :: proc(a: ^Box, b: ^Box) -> Box {
	out_res: Box
	box_union_c(a, b, &out_res)
	return out_res
}
box_union :: proc {
	box_union_c,
	box_union_vals,
}
euler_reorder_vals :: proc(e: ^Euler, order: EulerOrder) -> Euler {
	out_res: Euler
	euler_reorder_c(e, order, &out_res)
	return out_res
}
euler_reorder :: proc {
	euler_reorder_c,
	euler_reorder_vals,
}
euler_to_matrix_vals :: proc(e: ^Euler) -> Matrix {
	out_res: Matrix
	euler_to_matrix_c(e, &out_res)
	return out_res
}
euler_to_matrix :: proc {
	euler_to_matrix_c,
	euler_to_matrix_vals,
}
euler_to_quaternion_vals :: proc(e: ^Euler) -> Quaternion {
	out_res: Quaternion
	euler_to_quaternion_c(e, &out_res)
	return out_res
}
euler_to_quaternion :: proc {
	euler_to_quaternion_c,
	euler_to_quaternion_vals,
}
euler_to_vec3_vals :: proc(e: ^Euler) -> Vec3 {
	out_res: Vec3
	euler_to_vec3_c(e, &out_res)
	return out_res
}
euler_to_vec3 :: proc {
	euler_to_vec3_c,
	euler_to_vec3_vals,
}
matrix_decompose_vals :: proc(m: ^Matrix) -> (Vec3, Vec3, Quaternion, Vec3, Vec4, bool) {
	out_translate: Vec3
	out_scale: Vec3
	out_rotate: Quaternion
	out_shear: Vec3
	out_perspective: Vec4
	res := matrix_decompose_c(
		m,
		&out_translate,
		&out_scale,
		&out_rotate,
		&out_shear,
		&out_perspective,
	)
	return out_translate, out_scale, out_rotate, out_shear, out_perspective, bool(res)
}
matrix_decompose :: proc {
	matrix_decompose_c,
	matrix_decompose_vals,
}
matrix_get_row_vals :: proc(m: ^Matrix, index_: c.uint) -> Vec4 {
	out_res: Vec4
	matrix_get_row_c(m, index_, &out_res)
	return out_res
}
matrix_get_row :: proc {
	matrix_get_row_c,
	matrix_get_row_vals,
}
matrix_interpolate_vals :: proc(a: ^Matrix, b: ^Matrix, factor: c.double) -> Matrix {
	out_res: Matrix
	matrix_interpolate_c(a, b, factor, &out_res)
	return out_res
}
matrix_interpolate :: proc {
	matrix_interpolate_c,
	matrix_interpolate_vals,
}
matrix_inverse_vals :: proc(m: ^Matrix) -> (Matrix, bool) {
	out_res: Matrix
	res := matrix_inverse_c(m, &out_res)
	return out_res, bool(res)
}
matrix_inverse :: proc {
	matrix_inverse_c,
	matrix_inverse_vals,
}
matrix_multiply_vals :: proc(a: ^Matrix, b: ^Matrix) -> Matrix {
	out_res: Matrix
	matrix_multiply_c(a, b, &out_res)
	return out_res
}
matrix_multiply :: proc {
	matrix_multiply_c,
	matrix_multiply_vals,
}
matrix_normalize_vals :: proc(m: ^Matrix) -> Matrix {
	out_res: Matrix
	matrix_normalize_c(m, &out_res)
	return out_res
}
matrix_normalize :: proc {
	matrix_normalize_c,
	matrix_normalize_vals,
}
matrix_perspective_vals :: proc(m: ^Matrix, depth: c.float) -> Matrix {
	out_res: Matrix
	matrix_perspective_c(m, depth, &out_res)
	return out_res
}
matrix_perspective :: proc {
	matrix_perspective_c,
	matrix_perspective_vals,
}
matrix_project_point_vals :: proc(m: ^Matrix, p: ^Point) -> Point {
	out_res: Point
	matrix_project_point_c(m, p, &out_res)
	return out_res
}
matrix_project_point :: proc {
	matrix_project_point_c,
	matrix_project_point_vals,
}
matrix_project_rect_vals :: proc(m: ^Matrix, r: ^Rect) -> Quad {
	out_res: Quad
	matrix_project_rect_c(m, r, &out_res)
	return out_res
}
matrix_project_rect :: proc {
	matrix_project_rect_c,
	matrix_project_rect_vals,
}
matrix_project_rect_bounds_vals :: proc(m: ^Matrix, r: ^Rect) -> Rect {
	out_res: Rect
	matrix_project_rect_bounds_c(m, r, &out_res)
	return out_res
}
matrix_project_rect_bounds :: proc {
	matrix_project_rect_bounds_c,
	matrix_project_rect_bounds_vals,
}
matrix_to_2d_vals :: proc(
	m: ^Matrix,
) -> (
	c.double,
	c.double,
	c.double,
	c.double,
	c.double,
	c.double,
	bool,
) {
	out_xx: c.double
	out_yx: c.double
	out_xy: c.double
	out_yy: c.double
	out_x_0: c.double
	out_y_0: c.double
	res := matrix_to_2d_c(m, &out_xx, &out_yx, &out_xy, &out_yy, &out_x_0, &out_y_0)
	return out_xx, out_yx, out_xy, out_yy, out_x_0, out_y_0, bool(res)
}
matrix_to_2d :: proc {
	matrix_to_2d_c,
	matrix_to_2d_vals,
}
matrix_transform_bounds_vals :: proc(m: ^Matrix, r: ^Rect) -> Rect {
	out_res: Rect
	matrix_transform_bounds_c(m, r, &out_res)
	return out_res
}
matrix_transform_bounds :: proc {
	matrix_transform_bounds_c,
	matrix_transform_bounds_vals,
}
matrix_transform_box_vals :: proc(m: ^Matrix, b: ^Box) -> Box {
	out_res: Box
	matrix_transform_box_c(m, b, &out_res)
	return out_res
}
matrix_transform_box :: proc {
	matrix_transform_box_c,
	matrix_transform_box_vals,
}
matrix_transform_point_vals :: proc(m: ^Matrix, p: ^Point) -> Point {
	out_res: Point
	matrix_transform_point_c(m, p, &out_res)
	return out_res
}
matrix_transform_point :: proc {
	matrix_transform_point_c,
	matrix_transform_point_vals,
}
matrix_transform_point3d_vals :: proc(m: ^Matrix, p: ^Point3D) -> Point3D {
	out_res: Point3D
	matrix_transform_point3d_c(m, p, &out_res)
	return out_res
}
matrix_transform_point3d :: proc {
	matrix_transform_point3d_c,
	matrix_transform_point3d_vals,
}
matrix_transform_ray_vals :: proc(m: ^Matrix, r: ^Ray) -> Ray {
	out_res: Ray
	matrix_transform_ray_c(m, r, &out_res)
	return out_res
}
matrix_transform_ray :: proc {
	matrix_transform_ray_c,
	matrix_transform_ray_vals,
}
matrix_transform_rect_vals :: proc(m: ^Matrix, r: ^Rect) -> Quad {
	out_res: Quad
	matrix_transform_rect_c(m, r, &out_res)
	return out_res
}
matrix_transform_rect :: proc {
	matrix_transform_rect_c,
	matrix_transform_rect_vals,
}
matrix_transform_sphere_vals :: proc(m: ^Matrix, s: ^Sphere) -> Sphere {
	out_res: Sphere
	matrix_transform_sphere_c(m, s, &out_res)
	return out_res
}
matrix_transform_sphere :: proc {
	matrix_transform_sphere_c,
	matrix_transform_sphere_vals,
}
matrix_transform_vec3_vals :: proc(m: ^Matrix, v: ^Vec3) -> Vec3 {
	out_res: Vec3
	matrix_transform_vec3_c(m, v, &out_res)
	return out_res
}
matrix_transform_vec3 :: proc {
	matrix_transform_vec3_c,
	matrix_transform_vec3_vals,
}
matrix_transform_vec4_vals :: proc(m: ^Matrix, v: ^Vec4) -> Vec4 {
	out_res: Vec4
	matrix_transform_vec4_c(m, v, &out_res)
	return out_res
}
matrix_transform_vec4 :: proc {
	matrix_transform_vec4_c,
	matrix_transform_vec4_vals,
}
matrix_transpose_vals :: proc(m: ^Matrix) -> Matrix {
	out_res: Matrix
	matrix_transpose_c(m, &out_res)
	return out_res
}
matrix_transpose :: proc {
	matrix_transpose_c,
	matrix_transpose_vals,
}
matrix_unproject_point3d_vals :: proc(
	projection: ^Matrix,
	modelview: ^Matrix,
	point: ^Point3D,
) -> Point3D {
	out_res: Point3D
	matrix_unproject_point3d_c(projection, modelview, point, &out_res)
	return out_res
}
matrix_unproject_point3d :: proc {
	matrix_unproject_point3d_c,
	matrix_unproject_point3d_vals,
}
matrix_untransform_bounds_vals :: proc(m: ^Matrix, r: ^Rect, bounds: ^Rect) -> Rect {
	out_res: Rect
	matrix_untransform_bounds_c(m, r, bounds, &out_res)
	return out_res
}
matrix_untransform_bounds :: proc {
	matrix_untransform_bounds_c,
	matrix_untransform_bounds_vals,
}
matrix_untransform_point_vals :: proc(m: ^Matrix, p: ^Point, bounds: ^Rect) -> (Point, bool) {
	out_res: Point
	res := matrix_untransform_point_c(m, p, bounds, &out_res)
	return out_res, bool(res)
}
matrix_untransform_point :: proc {
	matrix_untransform_point_c,
	matrix_untransform_point_vals,
}
plane_get_normal_vals :: proc(p: ^Plane) -> Vec3 {
	out_normal: Vec3
	plane_get_normal_c(p, &out_normal)
	return out_normal
}
plane_get_normal :: proc {
	plane_get_normal_c,
	plane_get_normal_vals,
}
plane_negate_vals :: proc(p: ^Plane) -> Plane {
	out_res: Plane
	plane_negate_c(p, &out_res)
	return out_res
}
plane_negate :: proc {
	plane_negate_c,
	plane_negate_vals,
}
plane_normalize_vals :: proc(p: ^Plane) -> Plane {
	out_res: Plane
	plane_normalize_c(p, &out_res)
	return out_res
}
plane_normalize :: proc {
	plane_normalize_c,
	plane_normalize_vals,
}
plane_transform_vals :: proc(p: ^Plane, matrix_: ^Matrix, normal_matrix: ^Matrix) -> Plane {
	out_res: Plane
	plane_transform_c(p, matrix_, normal_matrix, &out_res)
	return out_res
}
plane_transform :: proc {
	plane_transform_c,
	plane_transform_vals,
}
point_distance_vals :: proc(a: ^Point, b: ^Point) -> (c.float, c.float, c.float) {
	out_d_x: c.float
	out_d_y: c.float
	res := point_distance_c(a, b, &out_d_x, &out_d_y)
	return res, out_d_x, out_d_y
}
point_distance :: proc {
	point_distance_c,
	point_distance_vals,
}
point_interpolate_vals :: proc(a: ^Point, b: ^Point, factor: c.double) -> Point {
	out_res: Point
	point_interpolate_c(a, b, factor, &out_res)
	return out_res
}
point_interpolate :: proc {
	point_interpolate_c,
	point_interpolate_vals,
}
point_to_vec2_vals :: proc(p: ^Point) -> Vec2 {
	out_v: Vec2
	point_to_vec2_c(p, &out_v)
	return out_v
}
point_to_vec2 :: proc {
	point_to_vec2_c,
	point_to_vec2_vals,
}
point3d_cross_vals :: proc(a: ^Point3D, b: ^Point3D) -> Point3D {
	out_res: Point3D
	point3d_cross_c(a, b, &out_res)
	return out_res
}
point3d_cross :: proc {
	point3d_cross_c,
	point3d_cross_vals,
}
point3d_distance_vals :: proc(a: ^Point3D, b: ^Point3D) -> (c.float, Vec3) {
	out_delta: Vec3
	res := point3d_distance_c(a, b, &out_delta)
	return res, out_delta
}
point3d_distance :: proc {
	point3d_distance_c,
	point3d_distance_vals,
}
point3d_interpolate_vals :: proc(a: ^Point3D, b: ^Point3D, factor: c.double) -> Point3D {
	out_res: Point3D
	point3d_interpolate_c(a, b, factor, &out_res)
	return out_res
}
point3d_interpolate :: proc {
	point3d_interpolate_c,
	point3d_interpolate_vals,
}
point3d_normalize_vals :: proc(p: ^Point3D) -> Point3D {
	out_res: Point3D
	point3d_normalize_c(p, &out_res)
	return out_res
}
point3d_normalize :: proc {
	point3d_normalize_c,
	point3d_normalize_vals,
}
point3d_normalize_viewport_vals :: proc(
	p: ^Point3D,
	viewport: ^Rect,
	z_near: c.float,
	z_far: c.float,
) -> Point3D {
	out_res: Point3D
	point3d_normalize_viewport_c(p, viewport, z_near, z_far, &out_res)
	return out_res
}
point3d_normalize_viewport :: proc {
	point3d_normalize_viewport_c,
	point3d_normalize_viewport_vals,
}
point3d_scale_vals :: proc(p: ^Point3D, factor: c.float) -> Point3D {
	out_res: Point3D
	point3d_scale_c(p, factor, &out_res)
	return out_res
}
point3d_scale :: proc {
	point3d_scale_c,
	point3d_scale_vals,
}
point3d_to_vec3_vals :: proc(p: ^Point3D) -> Vec3 {
	out_v: Vec3
	point3d_to_vec3_c(p, &out_v)
	return out_v
}
point3d_to_vec3 :: proc {
	point3d_to_vec3_c,
	point3d_to_vec3_vals,
}
quad_bounds_vals :: proc(q: ^Quad) -> Rect {
	out_r: Rect
	quad_bounds_c(q, &out_r)
	return out_r
}
quad_bounds :: proc {
	quad_bounds_c,
	quad_bounds_vals,
}
quaternion_add_vals :: proc(a: ^Quaternion, b: ^Quaternion) -> Quaternion {
	out_res: Quaternion
	quaternion_add_c(a, b, &out_res)
	return out_res
}
quaternion_add :: proc {
	quaternion_add_c,
	quaternion_add_vals,
}
quaternion_invert_vals :: proc(q: ^Quaternion) -> Quaternion {
	out_res: Quaternion
	quaternion_invert_c(q, &out_res)
	return out_res
}
quaternion_invert :: proc {
	quaternion_invert_c,
	quaternion_invert_vals,
}
quaternion_multiply_vals :: proc(a: ^Quaternion, b: ^Quaternion) -> Quaternion {
	out_res: Quaternion
	quaternion_multiply_c(a, b, &out_res)
	return out_res
}
quaternion_multiply :: proc {
	quaternion_multiply_c,
	quaternion_multiply_vals,
}
quaternion_normalize_vals :: proc(q: ^Quaternion) -> Quaternion {
	out_res: Quaternion
	quaternion_normalize_c(q, &out_res)
	return out_res
}
quaternion_normalize :: proc {
	quaternion_normalize_c,
	quaternion_normalize_vals,
}
quaternion_scale_vals :: proc(q: ^Quaternion, factor: c.float) -> Quaternion {
	out_res: Quaternion
	quaternion_scale_c(q, factor, &out_res)
	return out_res
}
quaternion_scale :: proc {
	quaternion_scale_c,
	quaternion_scale_vals,
}
quaternion_slerp_vals :: proc(a: ^Quaternion, b: ^Quaternion, factor: c.float) -> Quaternion {
	out_res: Quaternion
	quaternion_slerp_c(a, b, factor, &out_res)
	return out_res
}
quaternion_slerp :: proc {
	quaternion_slerp_c,
	quaternion_slerp_vals,
}
quaternion_to_angle_vec3_vals :: proc(q: ^Quaternion) -> (c.float, Vec3) {
	out_angle: c.float
	out_axis: Vec3
	quaternion_to_angle_vec3_c(q, &out_angle, &out_axis)
	return out_angle, out_axis
}
quaternion_to_angle_vec3 :: proc {
	quaternion_to_angle_vec3_c,
	quaternion_to_angle_vec3_vals,
}
quaternion_to_angles_vals :: proc(q: ^Quaternion) -> (c.float, c.float, c.float) {
	out_deg_x: c.float
	out_deg_y: c.float
	out_deg_z: c.float
	quaternion_to_angles_c(q, &out_deg_x, &out_deg_y, &out_deg_z)
	return out_deg_x, out_deg_y, out_deg_z
}
quaternion_to_angles :: proc {
	quaternion_to_angles_c,
	quaternion_to_angles_vals,
}
quaternion_to_matrix_vals :: proc(q: ^Quaternion) -> Matrix {
	out_m: Matrix
	quaternion_to_matrix_c(q, &out_m)
	return out_m
}
quaternion_to_matrix :: proc {
	quaternion_to_matrix_c,
	quaternion_to_matrix_vals,
}
quaternion_to_radians_vals :: proc(q: ^Quaternion) -> (c.float, c.float, c.float) {
	out_rad_x: c.float
	out_rad_y: c.float
	out_rad_z: c.float
	quaternion_to_radians_c(q, &out_rad_x, &out_rad_y, &out_rad_z)
	return out_rad_x, out_rad_y, out_rad_z
}
quaternion_to_radians :: proc {
	quaternion_to_radians_c,
	quaternion_to_radians_vals,
}
quaternion_to_vec4_vals :: proc(q: ^Quaternion) -> Vec4 {
	out_res: Vec4
	quaternion_to_vec4_c(q, &out_res)
	return out_res
}
quaternion_to_vec4 :: proc {
	quaternion_to_vec4_c,
	quaternion_to_vec4_vals,
}
ray_get_closest_point_to_point_vals :: proc(r: ^Ray, p: ^Point3D) -> Point3D {
	out_res: Point3D
	ray_get_closest_point_to_point_c(r, p, &out_res)
	return out_res
}
ray_get_closest_point_to_point :: proc {
	ray_get_closest_point_to_point_c,
	ray_get_closest_point_to_point_vals,
}
ray_get_direction_vals :: proc(r: ^Ray) -> Vec3 {
	out_direction: Vec3
	ray_get_direction_c(r, &out_direction)
	return out_direction
}
ray_get_direction :: proc {
	ray_get_direction_c,
	ray_get_direction_vals,
}
ray_get_origin_vals :: proc(r: ^Ray) -> Point3D {
	out_origin: Point3D
	ray_get_origin_c(r, &out_origin)
	return out_origin
}
ray_get_origin :: proc {
	ray_get_origin_c,
	ray_get_origin_vals,
}
ray_get_position_at_vals :: proc(r: ^Ray, t: c.float) -> Point3D {
	out_position: Point3D
	ray_get_position_at_c(r, t, &out_position)
	return out_position
}
ray_get_position_at :: proc {
	ray_get_position_at_c,
	ray_get_position_at_vals,
}
ray_intersect_box_vals :: proc(r: ^Ray, b: ^Box) -> (RayIntersectionKind, c.float) {
	out_t_out: c.float
	res := ray_intersect_box_c(r, b, &out_t_out)
	return res, out_t_out
}
ray_intersect_box :: proc {
	ray_intersect_box_c,
	ray_intersect_box_vals,
}
ray_intersect_sphere_vals :: proc(r: ^Ray, s: ^Sphere) -> (RayIntersectionKind, c.float) {
	out_t_out: c.float
	res := ray_intersect_sphere_c(r, s, &out_t_out)
	return res, out_t_out
}
ray_intersect_sphere :: proc {
	ray_intersect_sphere_c,
	ray_intersect_sphere_vals,
}
ray_intersect_triangle_vals :: proc(r: ^Ray, t: ^Triangle) -> (RayIntersectionKind, c.float) {
	out_t_out: c.float
	res := ray_intersect_triangle_c(r, t, &out_t_out)
	return res, out_t_out
}
ray_intersect_triangle :: proc {
	ray_intersect_triangle_c,
	ray_intersect_triangle_vals,
}
rect_expand_vals :: proc(r: ^Rect, p: ^Point) -> Rect {
	out_res: Rect
	rect_expand_c(r, p, &out_res)
	return out_res
}
rect_expand :: proc {
	rect_expand_c,
	rect_expand_vals,
}
rect_get_bottom_left_vals :: proc(r: ^Rect) -> Point {
	out_p: Point
	rect_get_bottom_left_c(r, &out_p)
	return out_p
}
rect_get_bottom_left :: proc {
	rect_get_bottom_left_c,
	rect_get_bottom_left_vals,
}
rect_get_bottom_right_vals :: proc(r: ^Rect) -> Point {
	out_p: Point
	rect_get_bottom_right_c(r, &out_p)
	return out_p
}
rect_get_bottom_right :: proc {
	rect_get_bottom_right_c,
	rect_get_bottom_right_vals,
}
rect_get_center_vals :: proc(r: ^Rect) -> Point {
	out_p: Point
	rect_get_center_c(r, &out_p)
	return out_p
}
rect_get_center :: proc {
	rect_get_center_c,
	rect_get_center_vals,
}
rect_get_top_left_vals :: proc(r: ^Rect) -> Point {
	out_p: Point
	rect_get_top_left_c(r, &out_p)
	return out_p
}
rect_get_top_left :: proc {
	rect_get_top_left_c,
	rect_get_top_left_vals,
}
rect_get_top_right_vals :: proc(r: ^Rect) -> Point {
	out_p: Point
	rect_get_top_right_c(r, &out_p)
	return out_p
}
rect_get_top_right :: proc {
	rect_get_top_right_c,
	rect_get_top_right_vals,
}
rect_inset_r_vals :: proc(r: ^Rect, d_x: c.float, d_y: c.float) -> Rect {
	out_res: Rect
	rect_inset_r_c(r, d_x, d_y, &out_res)
	return out_res
}
rect_inset_r :: proc {
	rect_inset_r_c,
	rect_inset_r_vals,
}
rect_interpolate_vals :: proc(a: ^Rect, b: ^Rect, factor: c.double) -> Rect {
	out_res: Rect
	rect_interpolate_c(a, b, factor, &out_res)
	return out_res
}
rect_interpolate :: proc {
	rect_interpolate_c,
	rect_interpolate_vals,
}
rect_intersection_vals :: proc(a: ^Rect, b: ^Rect) -> (Rect, bool) {
	out_res: Rect
	res := rect_intersection_c(a, b, &out_res)
	return out_res, bool(res)
}
rect_intersection :: proc {
	rect_intersection_c,
	rect_intersection_vals,
}
rect_normalize_r_vals :: proc(r: ^Rect) -> Rect {
	out_res: Rect
	rect_normalize_r_c(r, &out_res)
	return out_res
}
rect_normalize_r :: proc {
	rect_normalize_r_c,
	rect_normalize_r_vals,
}
rect_offset_r_vals :: proc(r: ^Rect, d_x: c.float, d_y: c.float) -> Rect {
	out_res: Rect
	rect_offset_r_c(r, d_x, d_y, &out_res)
	return out_res
}
rect_offset_r :: proc {
	rect_offset_r_c,
	rect_offset_r_vals,
}
rect_round_vals :: proc(r: ^Rect) -> Rect {
	out_res: Rect
	rect_round_c(r, &out_res)
	return out_res
}
rect_round :: proc {
	rect_round_c,
	rect_round_vals,
}
rect_round_extents_vals :: proc(r: ^Rect) -> Rect {
	out_res: Rect
	rect_round_extents_c(r, &out_res)
	return out_res
}
rect_round_extents :: proc {
	rect_round_extents_c,
	rect_round_extents_vals,
}
rect_scale_vals :: proc(r: ^Rect, s_h: c.float, s_v: c.float) -> Rect {
	out_res: Rect
	rect_scale_c(r, s_h, s_v, &out_res)
	return out_res
}
rect_scale :: proc {
	rect_scale_c,
	rect_scale_vals,
}
rect_union_vals :: proc(a: ^Rect, b: ^Rect) -> Rect {
	out_res: Rect
	rect_union_c(a, b, &out_res)
	return out_res
}
rect_union :: proc {
	rect_union_c,
	rect_union_vals,
}
size_interpolate_vals :: proc(a: ^Size, b: ^Size, factor: c.double) -> Size {
	out_res: Size
	size_interpolate_c(a, b, factor, &out_res)
	return out_res
}
size_interpolate :: proc {
	size_interpolate_c,
	size_interpolate_vals,
}
size_scale_vals :: proc(s: ^Size, factor: c.float) -> Size {
	out_res: Size
	size_scale_c(s, factor, &out_res)
	return out_res
}
size_scale :: proc {
	size_scale_c,
	size_scale_vals,
}
sphere_get_bounding_box_vals :: proc(s: ^Sphere) -> Box {
	out_box: Box
	sphere_get_bounding_box_c(s, &out_box)
	return out_box
}
sphere_get_bounding_box :: proc {
	sphere_get_bounding_box_c,
	sphere_get_bounding_box_vals,
}
sphere_get_center_vals :: proc(s: ^Sphere) -> Point3D {
	out_center: Point3D
	sphere_get_center_c(s, &out_center)
	return out_center
}
sphere_get_center :: proc {
	sphere_get_center_c,
	sphere_get_center_vals,
}
sphere_init_from_points_slice :: proc(s: ^Sphere, points: []Point3D, center: ^Point3D) -> ^Sphere {
	return sphere_init_from_points_c(s, c.uint(len(points)), raw_data(points), center)
}
sphere_init_from_points :: proc {
	sphere_init_from_points_c,
	sphere_init_from_points_slice,
}
sphere_init_from_vectors_slice :: proc(s: ^Sphere, vectors: []Vec3, center: ^Point3D) -> ^Sphere {
	return sphere_init_from_vectors_c(s, c.uint(len(vectors)), raw_data(vectors), center)
}
sphere_init_from_vectors :: proc {
	sphere_init_from_vectors_c,
	sphere_init_from_vectors_slice,
}
sphere_translate_vals :: proc(s: ^Sphere, point: ^Point3D) -> Sphere {
	out_res: Sphere
	sphere_translate_c(s, point, &out_res)
	return out_res
}
sphere_translate :: proc {
	sphere_translate_c,
	sphere_translate_vals,
}
triangle_get_barycoords_vals :: proc(t: ^Triangle, p: ^Point3D) -> (Vec2, bool) {
	out_res: Vec2
	res := triangle_get_barycoords_c(t, p, &out_res)
	return out_res, bool(res)
}
triangle_get_barycoords :: proc {
	triangle_get_barycoords_c,
	triangle_get_barycoords_vals,
}
triangle_get_bounding_box_vals :: proc(t: ^Triangle) -> Box {
	out_res: Box
	triangle_get_bounding_box_c(t, &out_res)
	return out_res
}
triangle_get_bounding_box :: proc {
	triangle_get_bounding_box_c,
	triangle_get_bounding_box_vals,
}
triangle_get_midpoint_vals :: proc(t: ^Triangle) -> Point3D {
	out_res: Point3D
	triangle_get_midpoint_c(t, &out_res)
	return out_res
}
triangle_get_midpoint :: proc {
	triangle_get_midpoint_c,
	triangle_get_midpoint_vals,
}
triangle_get_normal_vals :: proc(t: ^Triangle) -> Vec3 {
	out_res: Vec3
	triangle_get_normal_c(t, &out_res)
	return out_res
}
triangle_get_normal :: proc {
	triangle_get_normal_c,
	triangle_get_normal_vals,
}
triangle_get_plane_vals :: proc(t: ^Triangle) -> Plane {
	out_res: Plane
	triangle_get_plane_c(t, &out_res)
	return out_res
}
triangle_get_plane :: proc {
	triangle_get_plane_c,
	triangle_get_plane_vals,
}
triangle_get_points_vals :: proc(t: ^Triangle) -> (Point3D, Point3D, Point3D) {
	out_a: Point3D
	out_b: Point3D
	out_c_: Point3D
	triangle_get_points_c(t, &out_a, &out_b, &out_c_)
	return out_a, out_b, out_c_
}
triangle_get_points :: proc {
	triangle_get_points_c,
	triangle_get_points_vals,
}
triangle_get_uv_vals :: proc(
	t: ^Triangle,
	p: ^Point3D,
	uv_a: ^Vec2,
	uv_b: ^Vec2,
	uv_c: ^Vec2,
) -> (
	Vec2,
	bool,
) {
	out_res: Vec2
	res := triangle_get_uv_c(t, p, uv_a, uv_b, uv_c, &out_res)
	return out_res, bool(res)
}
triangle_get_uv :: proc {
	triangle_get_uv_c,
	triangle_get_uv_vals,
}
triangle_get_vertices_vals :: proc(t: ^Triangle) -> (Vec3, Vec3, Vec3) {
	out_a: Vec3
	out_b: Vec3
	out_c_: Vec3
	triangle_get_vertices_c(t, &out_a, &out_b, &out_c_)
	return out_a, out_b, out_c_
}
triangle_get_vertices :: proc {
	triangle_get_vertices_c,
	triangle_get_vertices_vals,
}
vec2_add_vals :: proc(a: ^Vec2, b: ^Vec2) -> Vec2 {
	out_res: Vec2
	vec2_add_c(a, b, &out_res)
	return out_res
}
vec2_add :: proc {
	vec2_add_c,
	vec2_add_vals,
}
vec2_divide_vals :: proc(a: ^Vec2, b: ^Vec2) -> Vec2 {
	out_res: Vec2
	vec2_divide_c(a, b, &out_res)
	return out_res
}
vec2_divide :: proc {
	vec2_divide_c,
	vec2_divide_vals,
}
vec2_interpolate_vals :: proc(v1: ^Vec2, v2: ^Vec2, factor: c.double) -> Vec2 {
	out_res: Vec2
	vec2_interpolate_c(v1, v2, factor, &out_res)
	return out_res
}
vec2_interpolate :: proc {
	vec2_interpolate_c,
	vec2_interpolate_vals,
}
vec2_max_vals :: proc(a: ^Vec2, b: ^Vec2) -> Vec2 {
	out_res: Vec2
	vec2_max_c(a, b, &out_res)
	return out_res
}
vec2_max :: proc {
	vec2_max_c,
	vec2_max_vals,
}
vec2_min_vals :: proc(a: ^Vec2, b: ^Vec2) -> Vec2 {
	out_res: Vec2
	vec2_min_c(a, b, &out_res)
	return out_res
}
vec2_min :: proc {
	vec2_min_c,
	vec2_min_vals,
}
vec2_multiply_vals :: proc(a: ^Vec2, b: ^Vec2) -> Vec2 {
	out_res: Vec2
	vec2_multiply_c(a, b, &out_res)
	return out_res
}
vec2_multiply :: proc {
	vec2_multiply_c,
	vec2_multiply_vals,
}
vec2_negate_vals :: proc(v: ^Vec2) -> Vec2 {
	out_res: Vec2
	vec2_negate_c(v, &out_res)
	return out_res
}
vec2_negate :: proc {
	vec2_negate_c,
	vec2_negate_vals,
}
vec2_normalize_vals :: proc(v: ^Vec2) -> Vec2 {
	out_res: Vec2
	vec2_normalize_c(v, &out_res)
	return out_res
}
vec2_normalize :: proc {
	vec2_normalize_c,
	vec2_normalize_vals,
}
vec2_scale_vals :: proc(v: ^Vec2, factor: c.float) -> Vec2 {
	out_res: Vec2
	vec2_scale_c(v, factor, &out_res)
	return out_res
}
vec2_scale :: proc {
	vec2_scale_c,
	vec2_scale_vals,
}
vec2_subtract_vals :: proc(a: ^Vec2, b: ^Vec2) -> Vec2 {
	out_res: Vec2
	vec2_subtract_c(a, b, &out_res)
	return out_res
}
vec2_subtract :: proc {
	vec2_subtract_c,
	vec2_subtract_vals,
}
vec3_add_vals :: proc(a: ^Vec3, b: ^Vec3) -> Vec3 {
	out_res: Vec3
	vec3_add_c(a, b, &out_res)
	return out_res
}
vec3_add :: proc {
	vec3_add_c,
	vec3_add_vals,
}
vec3_cross_vals :: proc(a: ^Vec3, b: ^Vec3) -> Vec3 {
	out_res: Vec3
	vec3_cross_c(a, b, &out_res)
	return out_res
}
vec3_cross :: proc {
	vec3_cross_c,
	vec3_cross_vals,
}
vec3_divide_vals :: proc(a: ^Vec3, b: ^Vec3) -> Vec3 {
	out_res: Vec3
	vec3_divide_c(a, b, &out_res)
	return out_res
}
vec3_divide :: proc {
	vec3_divide_c,
	vec3_divide_vals,
}
vec3_get_xy_vals :: proc(v: ^Vec3) -> Vec2 {
	out_res: Vec2
	vec3_get_xy_c(v, &out_res)
	return out_res
}
vec3_get_xy :: proc {
	vec3_get_xy_c,
	vec3_get_xy_vals,
}
vec3_get_xy0_vals :: proc(v: ^Vec3) -> Vec3 {
	out_res: Vec3
	vec3_get_xy0_c(v, &out_res)
	return out_res
}
vec3_get_xy0 :: proc {
	vec3_get_xy0_c,
	vec3_get_xy0_vals,
}
vec3_get_xyz0_vals :: proc(v: ^Vec3) -> Vec4 {
	out_res: Vec4
	vec3_get_xyz0_c(v, &out_res)
	return out_res
}
vec3_get_xyz0 :: proc {
	vec3_get_xyz0_c,
	vec3_get_xyz0_vals,
}
vec3_get_xyz1_vals :: proc(v: ^Vec3) -> Vec4 {
	out_res: Vec4
	vec3_get_xyz1_c(v, &out_res)
	return out_res
}
vec3_get_xyz1 :: proc {
	vec3_get_xyz1_c,
	vec3_get_xyz1_vals,
}
vec3_get_xyzw_vals :: proc(v: ^Vec3, w: c.float) -> Vec4 {
	out_res: Vec4
	vec3_get_xyzw_c(v, w, &out_res)
	return out_res
}
vec3_get_xyzw :: proc {
	vec3_get_xyzw_c,
	vec3_get_xyzw_vals,
}
vec3_interpolate_vals :: proc(v1: ^Vec3, v2: ^Vec3, factor: c.double) -> Vec3 {
	out_res: Vec3
	vec3_interpolate_c(v1, v2, factor, &out_res)
	return out_res
}
vec3_interpolate :: proc {
	vec3_interpolate_c,
	vec3_interpolate_vals,
}
vec3_max_vals :: proc(a: ^Vec3, b: ^Vec3) -> Vec3 {
	out_res: Vec3
	vec3_max_c(a, b, &out_res)
	return out_res
}
vec3_max :: proc {
	vec3_max_c,
	vec3_max_vals,
}
vec3_min_vals :: proc(a: ^Vec3, b: ^Vec3) -> Vec3 {
	out_res: Vec3
	vec3_min_c(a, b, &out_res)
	return out_res
}
vec3_min :: proc {
	vec3_min_c,
	vec3_min_vals,
}
vec3_multiply_vals :: proc(a: ^Vec3, b: ^Vec3) -> Vec3 {
	out_res: Vec3
	vec3_multiply_c(a, b, &out_res)
	return out_res
}
vec3_multiply :: proc {
	vec3_multiply_c,
	vec3_multiply_vals,
}
vec3_negate_vals :: proc(v: ^Vec3) -> Vec3 {
	out_res: Vec3
	vec3_negate_c(v, &out_res)
	return out_res
}
vec3_negate :: proc {
	vec3_negate_c,
	vec3_negate_vals,
}
vec3_normalize_vals :: proc(v: ^Vec3) -> Vec3 {
	out_res: Vec3
	vec3_normalize_c(v, &out_res)
	return out_res
}
vec3_normalize :: proc {
	vec3_normalize_c,
	vec3_normalize_vals,
}
vec3_scale_vals :: proc(v: ^Vec3, factor: c.float) -> Vec3 {
	out_res: Vec3
	vec3_scale_c(v, factor, &out_res)
	return out_res
}
vec3_scale :: proc {
	vec3_scale_c,
	vec3_scale_vals,
}
vec3_subtract_vals :: proc(a: ^Vec3, b: ^Vec3) -> Vec3 {
	out_res: Vec3
	vec3_subtract_c(a, b, &out_res)
	return out_res
}
vec3_subtract :: proc {
	vec3_subtract_c,
	vec3_subtract_vals,
}
vec4_add_vals :: proc(a: ^Vec4, b: ^Vec4) -> Vec4 {
	out_res: Vec4
	vec4_add_c(a, b, &out_res)
	return out_res
}
vec4_add :: proc {
	vec4_add_c,
	vec4_add_vals,
}
vec4_divide_vals :: proc(a: ^Vec4, b: ^Vec4) -> Vec4 {
	out_res: Vec4
	vec4_divide_c(a, b, &out_res)
	return out_res
}
vec4_divide :: proc {
	vec4_divide_c,
	vec4_divide_vals,
}
vec4_get_xy_vals :: proc(v: ^Vec4) -> Vec2 {
	out_res: Vec2
	vec4_get_xy_c(v, &out_res)
	return out_res
}
vec4_get_xy :: proc {
	vec4_get_xy_c,
	vec4_get_xy_vals,
}
vec4_get_xyz_vals :: proc(v: ^Vec4) -> Vec3 {
	out_res: Vec3
	vec4_get_xyz_c(v, &out_res)
	return out_res
}
vec4_get_xyz :: proc {
	vec4_get_xyz_c,
	vec4_get_xyz_vals,
}
vec4_interpolate_vals :: proc(v1: ^Vec4, v2: ^Vec4, factor: c.double) -> Vec4 {
	out_res: Vec4
	vec4_interpolate_c(v1, v2, factor, &out_res)
	return out_res
}
vec4_interpolate :: proc {
	vec4_interpolate_c,
	vec4_interpolate_vals,
}
vec4_max_vals :: proc(a: ^Vec4, b: ^Vec4) -> Vec4 {
	out_res: Vec4
	vec4_max_c(a, b, &out_res)
	return out_res
}
vec4_max :: proc {
	vec4_max_c,
	vec4_max_vals,
}
vec4_min_vals :: proc(a: ^Vec4, b: ^Vec4) -> Vec4 {
	out_res: Vec4
	vec4_min_c(a, b, &out_res)
	return out_res
}
vec4_min :: proc {
	vec4_min_c,
	vec4_min_vals,
}
vec4_multiply_vals :: proc(a: ^Vec4, b: ^Vec4) -> Vec4 {
	out_res: Vec4
	vec4_multiply_c(a, b, &out_res)
	return out_res
}
vec4_multiply :: proc {
	vec4_multiply_c,
	vec4_multiply_vals,
}
vec4_negate_vals :: proc(v: ^Vec4) -> Vec4 {
	out_res: Vec4
	vec4_negate_c(v, &out_res)
	return out_res
}
vec4_negate :: proc {
	vec4_negate_c,
	vec4_negate_vals,
}
vec4_normalize_vals :: proc(v: ^Vec4) -> Vec4 {
	out_res: Vec4
	vec4_normalize_c(v, &out_res)
	return out_res
}
vec4_normalize :: proc {
	vec4_normalize_c,
	vec4_normalize_vals,
}
vec4_scale_vals :: proc(v: ^Vec4, factor: c.float) -> Vec4 {
	out_res: Vec4
	vec4_scale_c(v, factor, &out_res)
	return out_res
}
vec4_scale :: proc {
	vec4_scale_c,
	vec4_scale_vals,
}
vec4_subtract_vals :: proc(a: ^Vec4, b: ^Vec4) -> Vec4 {
	out_res: Vec4
	vec4_subtract_c(a, b, &out_res)
	return out_res
}
vec4_subtract :: proc {
	vec4_subtract_c,
	vec4_subtract_vals,
}
