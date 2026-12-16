package gdkpixbuf

import gio "../gio"
import glib "../glib"
import gmodule "../gmodule"
import gobject "../gobject"
import "core:c"

// This enumeration defines the color spaces that are supported by
// the gdk-pixbuf library.
//
// Currently only RGB is supported.
Colorspace :: enum c.int {
	// Indicates a red/green/blue additive color space.
	RGB = 0,
}

// Interpolation modes for scaling functions.
//
// The `GDK_INTERP_NEAREST` mode is the fastest scaling method, but has
// horrible quality when scaling down; `GDK_INTERP_BILINEAR` is the best
// choice if you aren't sure what to choose, it has a good speed/quality
// balance.
//
// **Note**: Cubic filtering is missing from the list; hyperbolic
// interpolation is just as fast and results in higher quality.
InterpType :: enum c.int {
	// Nearest neighbor sampling; this is the fastest
	//  and lowest quality mode. Quality is normally unacceptable when scaling
	//  down, but may be OK when scaling up.
	NEAREST  = 0,
	// This is an accurate simulation of the PostScript
	//  image operator without any interpolation enabled.  Each pixel is
	//  rendered as a tiny parallelogram of solid color, the edges of which
	//  are implemented with antialiasing.  It resembles nearest neighbor for
	//  enlargement, and bilinear for reduction.
	TILES    = 1,
	// Best quality/speed balance; use this mode by
	//  default. Bilinear interpolation.  For enlargement, it is
	//  equivalent to point-sampling the ideal bilinear-interpolated image.
	//  For reduction, it is equivalent to laying down small tiles and
	//  integrating over the coverage area.
	BILINEAR = 2,
	// This is the slowest and highest quality
	//  reconstruction function. It is derived from the hyperbolic filters in
	//  Wolberg's "Digital Image Warping", and is formally defined as the
	//  hyperbolic-filter sampling the ideal hyperbolic-filter interpolated
	//  image (the filter is designed to be idempotent for 1:1 pixel mapping).
	//  **Deprecated**: this interpolation filter is deprecated, as in reality
	//  it has a lower quality than the @GDK_INTERP_BILINEAR filter
	//  (Since: 2.38)
	HYPER    = 3,
}

// Control the alpha channel for drawables.
//
// These values can be passed to gdk_pixbuf_xlib_render_to_drawable_alpha()
// in gdk-pixbuf-xlib to control how the alpha channel of an image should
// be handled.
//
// This function can create a bilevel clipping mask (black and white) and use
// it while painting the image.
//
// In the future, when the X Window System gets an alpha channel extension,
// it will be possible to do full alpha compositing onto arbitrary drawables.
// For now both cases fall back to a bilevel clipping mask.
PixbufAlphaMode :: enum c.int {
	// A bilevel clipping mask (black and white)
	//  will be created and used to draw the image.  Pixels below 0.5 opacity
	//  will be considered fully transparent, and all others will be
	//  considered fully opaque.
	BILEVEL = 0,
	// For now falls back to #GDK_PIXBUF_ALPHA_BILEVEL.
	//  In the future it will do full alpha compositing.
	FULL    = 1,
}

// An error code in the `GDK_PIXBUF_ERROR` domain.
//
// Many gdk-pixbuf operations can cause errors in this domain, or in
// the `G_FILE_ERROR` domain.
PixbufError :: enum c.int {
	// An image file was broken somehow.
	CORRUPT_IMAGE         = 0,
	// Not enough memory.
	INSUFFICIENT_MEMORY   = 1,
	// A bad option was passed to a pixbuf save module.
	BAD_OPTION            = 2,
	// Unknown image type.
	UNKNOWN_TYPE          = 3,
	// Don't know how to perform the
	//  given operation on the type of image at hand.
	UNSUPPORTED_OPERATION = 4,
	// Generic failure code, something went wrong.
	FAILED                = 5,
	// Only part of the animation was loaded.
	INCOMPLETE_ANIMATION  = 6,
}

// The possible rotations which can be passed to gdk_pixbuf_rotate_simple().
//
// To make them easier to use, their numerical values are the actual degrees.
PixbufRotation :: enum c.int {
	// No rotation.
	NONE             = 0,
	// Rotate by 90 degrees.
	COUNTERCLOCKWISE = 90,
	// Rotate by 180 degrees.
	UPSIDEDOWN       = 180,
	// Rotate by 270 degrees.
	CLOCKWISE        = 270,
}

// Flags which allow a module to specify further details about the supported
// operations.
PixbufFormatFlags_Flag :: enum c.int {
	// the module can write out images in the format.
	WRITABLE   = 0,
	// the image format is scalable
	SCALABLE   = 1,
	// the module is threadsafe. gdk-pixbuf
	//     ignores modules that are not marked as threadsafe. (Since 2.28).
	THREADSAFE = 2,
}
PixbufFormatFlags :: bit_set[PixbufFormatFlags_Flag;c.uint]

// A function of this type is responsible for freeing the pixel array
// of a pixbuf.
//
// The gdk_pixbuf_new_from_data() function lets you pass in a pre-allocated
// pixel array so that a pixbuf can be created from it; in this case you
// will need to pass in a function of type `GdkPixbufDestroyNotify` so that
// the pixel data can be freed when the pixbuf is finalized.
PixbufDestroyNotify :: #type proc "c" (pixels: [^]u8, data: rawptr)

// Sets up the image loading state.
//
// The image loader is responsible for storing the given function pointers
// and user data, and call them when needed.
//
// The image loader should set up an internal state object, and return it
// from this function; the state object will then be updated from the
// [callback@GdkPixbuf.PixbufModuleIncrementLoadFunc] callback, and will be freed
// by [callback@GdkPixbuf.PixbufModuleStopLoadFunc] callback.
PixbufModuleBeginLoadFunc :: #type proc "c" (
	size_func: PixbufModuleSizeFunc,
	prepared_func: PixbufModulePreparedFunc,
	updated_func: PixbufModuleUpdatedFunc,
	user_data: rawptr,
	error_: ^^glib.Error,
) -> rawptr

// Defines the type of the function used to fill a
// #GdkPixbufFormat structure with information about a module.
PixbufModuleFillInfoFunc :: #type proc "c" (info: ^PixbufFormat)

// Defines the type of the function used to set the vtable of a
// #GdkPixbufModule when it is loaded.
PixbufModuleFillVtableFunc :: #type proc "c" (module: ^PixbufModule)

// Incrementally loads a buffer into the image data.
PixbufModuleIncrementLoadFunc :: #type proc "c" (
	context_: rawptr,
	buf: [^]u8,
	size: c.uint,
	error_: ^^glib.Error,
) -> b32

// Loads a file from a standard C file stream into a new `GdkPixbufAnimation`.
//
// In case of error, this function should return `NULL` and set the `error` argument.
PixbufModuleLoadAnimationFunc :: #type proc "c" (
	f: ^rawptr,
	error_: ^^glib.Error,
) -> ^PixbufAnimation

// Loads a file from a standard C file stream into a new `GdkPixbuf`.
//
// In case of error, this function should return `NULL` and set the `error` argument.
PixbufModuleLoadFunc :: #type proc "c" (f: ^rawptr, error_: ^^glib.Error) -> ^Pixbuf

// Loads XPM data into a new `GdkPixbuf`.
PixbufModuleLoadXpmDataFunc :: #type proc "c" (data: [^]cstring) -> ^Pixbuf

// Defines the type of the function that gets called once the initial
// setup of @pixbuf is done.
//
// #GdkPixbufLoader uses a function of this type to emit the
// "<link linkend="GdkPixbufLoader-area-prepared">area_prepared</link>"
// signal.
PixbufModulePreparedFunc :: #type proc "c" (
	pixbuf: ^Pixbuf,
	anim: ^PixbufAnimation,
	user_data: rawptr,
)

// Saves a `GdkPixbuf` by calling the provided function.
//
// The optional `option_keys` and `option_values` arrays contain the keys and
// values (in the same order) for attributes to be saved alongside the image
// data.
PixbufModuleSaveCallbackFunc :: #type proc "c" (
	save_func: PixbufSaveFunc,
	user_data: rawptr,
	pixbuf: ^Pixbuf,
	option_keys: [^]cstring,
	option_values: [^]cstring,
	error_: ^^glib.Error,
) -> b32

// Saves a `GdkPixbuf` into a standard C file stream.
//
// The optional `param_keys` and `param_values` arrays contain the keys and
// values (in the same order) for attributes to be saved alongside the image
// data.
PixbufModuleSaveFunc :: #type proc "c" (
	f: ^rawptr,
	pixbuf: ^Pixbuf,
	param_keys: [^]cstring,
	param_values: [^]cstring,
	error_: ^^glib.Error,
) -> b32

// Checks whether the given `option_key` is supported when saving.
PixbufModuleSaveOptionSupportedFunc :: #type proc "c" (option_key: cstring) -> b32

// Defines the type of the function that gets called once the size
// of the loaded image is known.
//
// The function is expected to set @width and @height to the desired
// size to which the image should be scaled. If a module has no efficient
// way to achieve the desired scaling during the loading of the image, it may
// either ignore the size request, or only approximate it - gdk-pixbuf will
// then perform the required scaling on the completely loaded image.
//
// If the function sets @width or @height to zero, the module should interpret
// this as a hint that it will be closed soon and shouldn't allocate further
// resources. This convention is used to implement gdk_pixbuf_get_file_info()
// efficiently.
PixbufModuleSizeFunc :: #type proc "c" (width: ^c.int, height: ^c.int, user_data: rawptr)

// Finalizes the image loading state.
//
// This function is called on success and error states.
PixbufModuleStopLoadFunc :: #type proc "c" (context_: rawptr, error_: ^^glib.Error) -> b32

// Defines the type of the function that gets called every time a region
// of @pixbuf is updated.
//
// #GdkPixbufLoader uses a function of this type to emit the
// "<link linkend="GdkPixbufLoader-area-updated">area_updated</link>"
// signal.
PixbufModuleUpdatedFunc :: #type proc "c" (
	pixbuf: ^Pixbuf,
	x: c.int,
	y: c.int,
	width: c.int,
	height: c.int,
	user_data: rawptr,
)

// Save functions used by [method@GdkPixbuf.Pixbuf.save_to_callback].
//
// This function is called once for each block of bytes that is "written"
// by `gdk_pixbuf_save_to_callback()`.
//
// If successful it should return `TRUE`; if an error occurs it should set
// `error` and return `FALSE`, in which case `gdk_pixbuf_save_to_callback()`
// will fail with the same error.
PixbufSaveFunc :: #type proc "c" (
	buf: [^]u8,
	count: c.size_t,
	error_: ^^glib.Error,
	data: rawptr,
) -> b32

// Modules supporting animations must derive a type from
// #GdkPixbufAnimation, providing suitable implementations of the
// virtual functions.
PixbufAnimationClass :: struct {
	// the parent class
	parent_class:     gobject.ObjectClass,
	// returns whether the given animation is just a static image.
	is_static_image:  #type proc "c" (animation: ^PixbufAnimation) -> b32,
	// returns a static image representing the given animation.
	get_static_image: #type proc "c" (animation: ^PixbufAnimation) -> ^Pixbuf,
	// fills @width and @height with the frame size of the animation.
	get_size:         #type proc "c" (animation: ^PixbufAnimation, width: ^c.int, height: ^c.int),
	// returns an iterator for the given animation.
	get_iter:         #type proc "c" (
		animation: ^PixbufAnimation,
		start_time: ^glib.TimeVal,
	) -> ^PixbufAnimationIter,
}

// Modules supporting animations must derive a type from
// #GdkPixbufAnimationIter, providing suitable implementations of the
// virtual functions.
PixbufAnimationIterClass :: struct {
	// the parent class
	parent_class:               gobject.ObjectClass,
	// returns the time in milliseconds that the current frame
	//  should be shown.
	get_delay_time:             #type proc "c" (iter: ^PixbufAnimationIter) -> c.int,
	// returns the current frame.
	get_pixbuf:                 #type proc "c" (iter: ^PixbufAnimationIter) -> ^Pixbuf,
	// returns whether the current frame of @iter is
	//  being loaded.
	on_currently_loading_frame: #type proc "c" (iter: ^PixbufAnimationIter) -> b32,
	// advances the iterator to @current_time, possibly changing the
	//  current frame.
	advance:                    #type proc "c" (
		iter: ^PixbufAnimationIter,
		current_time: ^glib.TimeVal,
	) -> b32,
}

// A `GdkPixbufFormat` contains information about the image format accepted
// by a module.
//
// Only modules should access the fields directly, applications should
// use the `gdk_pixbuf_format_*` family of functions.
PixbufFormat :: struct {
	// the name of the image format
	name:        cstring,
	// the signature of the module
	signature:   ^PixbufModulePattern,
	// the message domain for the `description`
	domain:      cstring,
	// a description of the image format
	description: cstring,
	// the MIME types for the image format
	mime_types:  [^]cstring,
	// typical filename extensions for the
	//   image format
	extensions:  [^]cstring,
	// a combination of `GdkPixbufFormatFlags`
	flags:       u32,
	// a boolean determining whether the loader is disabled`
	disabled:    b32,
	// a string containing license information, typically set to
	//   shorthands like "GPL", "LGPL", etc.
	license:     cstring,
}

PixbufLoaderClass :: struct {
	parent_class:  gobject.ObjectClass,
	size_prepared: #type proc "c" (loader: ^PixbufLoader, width: c.int, height: c.int),
	area_prepared: #type proc "c" (loader: ^PixbufLoader),
	area_updated:  #type proc "c" (
		loader: ^PixbufLoader,
		x: c.int,
		y: c.int,
		width: c.int,
		height: c.int,
	),
	closed:        #type proc "c" (loader: ^PixbufLoader),
}

// A `GdkPixbufModule` contains the necessary functions to load and save
// images in a certain file format.
//
// If `GdkPixbuf` has been compiled with `GModule` support, it can be extended
// by modules which can load (and perhaps also save) new image and animation
// formats.
//
// ## Implementing modules
//
// The `GdkPixbuf` interfaces needed for implementing modules are contained in
// `gdk-pixbuf-io.h` (and `gdk-pixbuf-animation.h` if the module supports
// animations). They are not covered by the same stability guarantees as the
// regular GdkPixbuf API. To underline this fact, they are protected by the
// `GDK_PIXBUF_ENABLE_BACKEND` pre-processor symbol.
//
// Each loadable module must contain a `GdkPixbufModuleFillVtableFunc` function
// named `fill_vtable`, which will get called when the module
// is loaded and must set the function pointers of the `GdkPixbufModule`.
//
// In order to make format-checking work before actually loading the modules
// (which may require calling `dlopen` to load image libraries), modules export
// their signatures (and other information) via the `fill_info` function. An
// external utility, `gdk-pixbuf-query-loaders`, uses this to create a text
// file containing a list of all available loaders and  their signatures.
// This file is then read at runtime by `GdkPixbuf` to obtain the list of
// available loaders and their signatures.
//
// Modules may only implement a subset of the functionality available via
// `GdkPixbufModule`. If a particular functionality is not implemented, the
// `fill_vtable` function will simply not set the corresponding
// function pointers of the `GdkPixbufModule` structure. If a module supports
// incremental loading (i.e. provides `begin_load`, `stop_load` and
// `load_increment`), it doesn't have to implement `load`, since `GdkPixbuf`
// can supply a generic `load` implementation wrapping the incremental loading.
//
// ## Installing modules
//
// Installing a module is a two-step process:
//
//  - copy the module file(s) to the loader directory (normally
//    `$libdir/gdk-pixbuf-2.0/$version/loaders`, unless overridden by the
//    environment variable `GDK_PIXBUF_MODULEDIR`)
//  - call `gdk-pixbuf-query-loaders` to update the module file (normally
//    `$libdir/gdk-pixbuf-2.0/$version/loaders.cache`, unless overridden
//    by the environment variable `GDK_PIXBUF_MODULE_FILE`)
PixbufModule :: struct {
	// the name of the module, usually the same as the
	//  usual file extension for images of this type, eg. "xpm", "jpeg" or "png".
	module_name:              cstring,
	// the path from which the module is loaded.
	module_path:              cstring,
	// the loaded `GModule`.
	module:                   ^gmodule.Module,
	// a `GdkPixbufFormat` holding information about the module.
	info:                     ^PixbufFormat,
	// loads an image from a file.
	load:                     PixbufModuleLoadFunc,
	// loads an image from data in memory.
	load_xpm_data:            PixbufModuleLoadXpmDataFunc,
	// begins an incremental load.
	begin_load:               PixbufModuleBeginLoadFunc,
	// stops an incremental load.
	stop_load:                PixbufModuleStopLoadFunc,
	// continues an incremental load.
	load_increment:           PixbufModuleIncrementLoadFunc,
	// loads an animation from a file.
	load_animation:           PixbufModuleLoadAnimationFunc,
	// saves a `GdkPixbuf` to a file.
	save:                     PixbufModuleSaveFunc,
	// saves a `GdkPixbuf` by calling the given `GdkPixbufSaveFunc`.
	save_to_callback:         PixbufModuleSaveCallbackFunc,
	// returns whether a save option key is supported by the module
	is_save_option_supported: PixbufModuleSaveOptionSupportedFunc,
	_reserved1:               #type proc "c" (),
	_reserved2:               #type proc "c" (),
	_reserved3:               #type proc "c" (),
	_reserved4:               #type proc "c" (),
}

// The signature prefix for a module.
//
// The signature of a module is a set of prefixes. Prefixes are encoded as
// pairs of ordinary strings, where the second string, called the mask, if
// not `NULL`, must be of the same length as the first one and may contain
// ' ', '!', 'x', 'z', and 'n' to indicate bytes that must be matched,
// not matched, "don't-care"-bytes, zeros and non-zeros, respectively.
//
// Each prefix has an associated integer that describes the relevance of
// the prefix, with 0 meaning a mismatch and 100 a "perfect match".
//
// Starting with gdk-pixbuf 2.8, the first byte of the mask may be '*',
// indicating an unanchored pattern that matches not only at the beginning,
// but also in the middle. Versions prior to 2.8 will interpret the '*'
// like an 'x'.
//
// The signature of a module is stored as an array of
// `GdkPixbufModulePatterns`. The array is terminated by a pattern
// where the `prefix` is `NULL`.
//
// ```c
// GdkPixbufModulePattern *signature[] = {
//   { "abcdx", " !x z", 100 },
//   { "bla", NULL,  90 },
//   { NULL, NULL, 0 }
// };
// ```
//
// In the example above, the signature matches e.g. "auud\0" with
// relevance 100, and "blau" with relevance 90.
PixbufModulePattern :: struct {
	// the prefix for this pattern
	prefix:    cstring,
	// mask containing bytes which modify how the prefix is matched against
	//  test data
	mask:      cstring,
	// relevance of this pattern
	relevance: c.int,
}

PixbufSimpleAnimClass :: struct {}

// A pixel buffer.
//
// `GdkPixbuf` contains information about an image's pixel data,
// its color space, bits per sample, width and height, and the
// rowstride (the number of bytes between the start of one row
// and the start of the next).
//
// ## Creating new `GdkPixbuf`
//
// The most basic way to create a pixbuf is to wrap an existing pixel
// buffer with a [class@GdkPixbuf.Pixbuf] instance. You can use the
// [`ctor@GdkPixbuf.Pixbuf.new_from_data`] function to do this.
//
// Every time you create a new `GdkPixbuf` instance for some data, you
// will need to specify the destroy notification function that will be
// called when the data buffer needs to be freed; this will happen when
// a `GdkPixbuf` is finalized by the reference counting functions. If
// you have a chunk of static data compiled into your application, you
// can pass in `NULL` as the destroy notification function so that the
// data will not be freed.
//
// The [`ctor@GdkPixbuf.Pixbuf.new`] constructor function can be used
// as a convenience to create a pixbuf with an empty buffer; this is
// equivalent to allocating a data buffer using `malloc()` and then
// wrapping it with `gdk_pixbuf_new_from_data()`. The `gdk_pixbuf_new()`
// function will compute an optimal rowstride so that rendering can be
// performed with an efficient algorithm.
//
// You can also copy an existing pixbuf with the [method@Pixbuf.copy]
// function. This is not the same as just acquiring a reference to
// the old pixbuf instance: the copy function will actually duplicate
// the pixel data in memory and create a new [class@Pixbuf] instance
// for it.
//
// ## Reference counting
//
// `GdkPixbuf` structures are reference counted. This means that an
// application can share a single pixbuf among many parts of the
// code. When a piece of the program needs to use a pixbuf, it should
// acquire a reference to it by calling `g_object_ref()`; when it no
// longer needs the pixbuf, it should release the reference it acquired
// by calling `g_object_unref()`. The resources associated with a
// `GdkPixbuf` will be freed when its reference count drops to zero.
// Newly-created `GdkPixbuf` instances start with a reference count
// of one.
//
// ## Image Data
//
// Image data in a pixbuf is stored in memory in an uncompressed,
// packed format. Rows in the image are stored top to bottom, and
// in each row pixels are stored from left to right.
//
// There may be padding at the end of a row.
//
// The "rowstride" value of a pixbuf, as returned by [`method@GdkPixbuf.Pixbuf.get_rowstride`],
// indicates the number of bytes between rows.
//
// **NOTE**: If you are copying raw pixbuf data with `memcpy()` note that the
// last row in the pixbuf may not be as wide as the full rowstride, but rather
// just as wide as the pixel data needs to be; that is: it is unsafe to do
// `memcpy (dest, pixels, rowstride * height)` to copy a whole pixbuf. Use
// [method@GdkPixbuf.Pixbuf.copy] instead, or compute the width in bytes of the
// last row as:
//
// ```c
// last_row = width * ((n_channels * bits_per_sample + 7) / 8);
// ```
//
// The same rule applies when iterating over each row of a `GdkPixbuf` pixels
// array.
//
// The following code illustrates a simple `put_pixel()`
// function for RGB pixbufs with 8 bits per channel with an alpha
// channel.
//
// ```c
// static void
// put_pixel (GdkPixbuf *pixbuf,
//            int x,
// 	   int y,
// 	   guchar red,
// 	   guchar green,
// 	   guchar blue,
// 	   guchar alpha)
// {
//   int n_channels = gdk_pixbuf_get_n_channels (pixbuf);
//
//   // Ensure that the pixbuf is valid
//   g_assert (gdk_pixbuf_get_colorspace (pixbuf) == GDK_COLORSPACE_RGB);
//   g_assert (gdk_pixbuf_get_bits_per_sample (pixbuf) == 8);
//   g_assert (gdk_pixbuf_get_has_alpha (pixbuf));
//   g_assert (n_channels == 4);
//
//   int width = gdk_pixbuf_get_width (pixbuf);
//   int height = gdk_pixbuf_get_height (pixbuf);
//
//   // Ensure that the coordinates are in a valid range
//   g_assert (x >= 0 && x < width);
//   g_assert (y >= 0 && y < height);
//
//   int rowstride = gdk_pixbuf_get_rowstride (pixbuf);
//
//   // The pixel buffer in the GdkPixbuf instance
//   guchar *pixels = gdk_pixbuf_get_pixels (pixbuf);
//
//   // The pixel we wish to modify
//   guchar *p = pixels + y * rowstride + x * n_channels;
//   p[0] = red;
//   p[1] = green;
//   p[2] = blue;
//   p[3] = alpha;
// }
// ```
//
// ## Loading images
//
// The `GdkPixBuf` class provides a simple mechanism for loading
// an image from a file in synchronous and asynchronous fashion.
//
// For GUI applications, it is recommended to use the asynchronous
// stream API to avoid blocking the control flow of the application.
//
// Additionally, `GdkPixbuf` provides the [class@GdkPixbuf.PixbufLoader`]
// API for progressive image loading.
//
// ## Saving images
//
// The `GdkPixbuf` class provides methods for saving image data in
// a number of file formats. The formatted data can be written to a
// file or to a memory buffer. `GdkPixbuf` can also call a user-defined
// callback on the data, which allows to e.g. write the image
// to a socket or store it in a database.
// parent: GObject.Object
Pixbuf :: struct {
	using _: gobject.Object,
}

// An opaque object representing an animation.
//
// The GdkPixBuf library provides a simple mechanism to load and
// represent animations. An animation is conceptually a series of
// frames to be displayed over time.
//
// The animation may not be represented as a series of frames
// internally; for example, it may be stored as a sprite and
// instructions for moving the sprite around a background.
//
// To display an animation you don't need to understand its
// representation, however; you just ask `GdkPixbuf` what should
// be displayed at a given point in time.
// parent: GObject.Object
PixbufAnimation :: struct {
	using _: gobject.Object,
}

// An opaque object representing an iterator which points to a
// certain position in an animation.
// parent: GObject.Object
PixbufAnimationIter :: struct {
	using _: gobject.Object,
}

// Incremental image loader.
//
// `GdkPixbufLoader` provides a way for applications to drive the
// process of loading an image, by letting them send the image data
// directly to the loader instead of having the loader read the data
// from a file. Applications can use this functionality instead of
// `gdk_pixbuf_new_from_file()` or `gdk_pixbuf_animation_new_from_file()`
// when they need to parse image data in small chunks. For example,
// it should be used when reading an image from a (potentially) slow
// network connection, or when loading an extremely large file.
//
// To use `GdkPixbufLoader` to load an image, create a new instance,
// and call [method@GdkPixbuf.PixbufLoader.write] to send the data
// to it. When done, [method@GdkPixbuf.PixbufLoader.close] should be
// called to end the stream and finalize everything.
//
// The loader will emit three important signals throughout the process:
//
//  - [signal@GdkPixbuf.PixbufLoader::size-prepared] will be emitted as
//    soon as the image has enough information to determine the size of
//    the image to be used. If you want to scale the image while loading
//    it, you can call [method@GdkPixbuf.PixbufLoader.set_size] in
//    response to this signal.
//  - [signal@GdkPixbuf.PixbufLoader::area-prepared] will be emitted as
//    soon as the pixbuf of the desired has been allocated. You can obtain
//    the `GdkPixbuf` instance by calling [method@GdkPixbuf.PixbufLoader.get_pixbuf].
//    If you want to use it, simply acquire a reference to it. You can
//    also call `gdk_pixbuf_loader_get_pixbuf()` later to get the same
//    pixbuf.
//  - [signal@GdkPixbuf.PixbufLoader::area-updated] will be emitted every
//    time a region is updated. This way you can update a partially
//    completed image. Note that you do not know anything about the
//    completeness of an image from the updated area. For example, in an
//    interlaced image you will need to make several passes before the
//    image is done loading.
//
// ## Loading an animation
//
// Loading an animation is almost as easy as loading an image. Once the
// first [signal@GdkPixbuf.PixbufLoader::area-prepared] signal has been
// emitted, you can call [method@GdkPixbuf.PixbufLoader.get_animation] to
// get the [class@GdkPixbuf.PixbufAnimation] instance, and then call
// and [method@GdkPixbuf.PixbufAnimation.get_iter] to get a
// [class@GdkPixbuf.PixbufAnimationIter] to retrieve the pixbuf for the
// desired time stamp.
// parent: GObject.Object
PixbufLoader :: struct {
	using _: gobject.Object,
	priv:    rawptr,
}

// parent: PixbufAnimation
PixbufNonAnim :: struct {
	using _: PixbufAnimation,
}

// An opaque struct representing a simple animation.
// parent: PixbufAnimation
PixbufSimpleAnim :: struct {
	using _: PixbufAnimation,
}

// parent: PixbufAnimationIter
PixbufSimpleAnimIter :: struct {
	using _: PixbufAnimationIter,
}

// Major version of gdk-pixbuf library, that is the "0" in
// "0.8.2" for example.
PIXBUF_MAJOR :: 2
// Micro version of gdk-pixbuf library, that is the "2" in
// "0.8.2" for example.
PIXBUF_MICRO :: 8
// Minor version of gdk-pixbuf library, that is the "8" in
// "0.8.2" for example.
PIXBUF_MINOR :: 44
// Contains the full version of GdkPixbuf as a string.
//
// This is the version being compiled against; contrast with
// `gdk_pixbuf_version`.
PIXBUF_VERSION :: "2.44.8"

foreign import lib "system:gdk_pixbuf-2.0"

foreign lib {
	@(link_name = "gdk_pixbuf_error_quark")
	pixbuf_error_quark :: proc() -> glib.Quark ---
	@(link_name = "gdk_colorspace_get_type")
	colorspace_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_interp_type_get_type")
	interp_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_pixbuf_alpha_mode_get_type")
	pixbuf_alpha_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_pixbuf_error_get_type")
	pixbuf_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_pixbuf_rotation_get_type")
	pixbuf_rotation_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_pixbuf_format_get_type")
	pixbuf_format_get_type :: proc() -> c.size_t ---
	// Creates a copy of `format`.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_format_copy")
	pixbuf_format_copy :: proc(format: ^PixbufFormat) -> ^PixbufFormat ---
	// Frees the resources allocated when copying a `GdkPixbufFormat`
	// using gdk_pixbuf_format_copy()
	@(link_name = "gdk_pixbuf_format_free")
	pixbuf_format_free :: proc(format: ^PixbufFormat) ---
	// Returns a description of the format.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_format_get_description")
	pixbuf_format_get_description :: proc(format: ^PixbufFormat) -> cstring ---
	// Returns the filename extensions typically used for files in the
	// given format.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_format_get_extensions")
	pixbuf_format_get_extensions :: proc(format: ^PixbufFormat) -> [^]cstring ---
	// Returns information about the license of the image loader for the format.
	//
	// The returned string should be a shorthand for a well known license, e.g.
	// "LGPL", "GPL", "QPL", "GPL/QPL", or "other" to indicate some other license.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_format_get_license")
	pixbuf_format_get_license :: proc(format: ^PixbufFormat) -> cstring ---
	// Returns the mime types supported by the format.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_format_get_mime_types")
	pixbuf_format_get_mime_types :: proc(format: ^PixbufFormat) -> [^]cstring ---
	// Returns the name of the format.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_format_get_name")
	pixbuf_format_get_name :: proc(format: ^PixbufFormat) -> cstring ---
	// Returns whether this image format is disabled.
	//
	// See gdk_pixbuf_format_set_disabled().
	@(link_name = "gdk_pixbuf_format_is_disabled")
	pixbuf_format_is_disabled :: proc(format: ^PixbufFormat) -> b32 ---
	// Returns `TRUE` if the save option specified by @option_key is supported when
	// saving a pixbuf using the module implementing @format.
	//
	// See gdk_pixbuf_save() for more information about option keys.
	@(link_name = "gdk_pixbuf_format_is_save_option_supported")
	pixbuf_format_is_save_option_supported :: proc(format: ^PixbufFormat, option_key: cstring) -> b32 ---
	// Returns whether this image format is scalable.
	//
	// If a file is in a scalable format, it is preferable to load it at
	// the desired size, rather than loading it at the default size and
	// scaling the resulting pixbuf to the desired size.
	@(link_name = "gdk_pixbuf_format_is_scalable")
	pixbuf_format_is_scalable :: proc(format: ^PixbufFormat) -> b32 ---
	// Returns whether pixbufs can be saved in the given format.
	@(link_name = "gdk_pixbuf_format_is_writable")
	pixbuf_format_is_writable :: proc(format: ^PixbufFormat) -> b32 ---
	// Disables or enables an image format.
	//
	// If a format is disabled, GdkPixbuf won't use the image loader for
	// this format to load images.
	//
	// Applications can use this to avoid using image loaders with an
	// inappropriate license, see gdk_pixbuf_format_get_license().
	@(link_name = "gdk_pixbuf_format_set_disabled")
	pixbuf_format_set_disabled :: proc(format: ^PixbufFormat, disabled: b32) ---
	@(link_name = "gdk_pixbuf_get_type")
	pixbuf_get_type :: proc() -> c.size_t ---
	// Creates a new `GdkPixbuf` structure and allocates a buffer for it.
	//
	// If the allocation of the buffer failed, this function will return `NULL`.
	//
	// The buffer has an optimal rowstride. Note that the buffer is not cleared;
	// you will have to fill it completely yourself.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_new")
	pixbuf_new :: proc(colorspace: Colorspace, has_alpha: b32, bits_per_sample: c.int, width: c.int, height: c.int) -> ^Pixbuf ---
	// Creates a new #GdkPixbuf out of in-memory readonly image data.
	//
	// Currently only RGB images with 8 bits per sample are supported.
	//
	// This is the `GBytes` variant of gdk_pixbuf_new_from_data(), useful
	// for language bindings.
	// return transfer: full, nullable: false
	@(link_name = "gdk_pixbuf_new_from_bytes")
	pixbuf_new_from_bytes :: proc(data: ^glib.Bytes, colorspace: Colorspace, has_alpha: b32, bits_per_sample: c.int, width: c.int, height: c.int, rowstride: c.int) -> ^Pixbuf ---
	// Creates a new #GdkPixbuf out of in-memory image data.
	//
	// Currently only RGB images with 8 bits per sample are supported.
	//
	// Since you are providing a pre-allocated pixel buffer, you must also
	// specify a way to free that data.  This is done with a function of
	// type `GdkPixbufDestroyNotify`.  When a pixbuf created with is
	// finalized, your destroy notification function will be called, and
	// it is its responsibility to free the pixel array.
	//
	// See also: [ctor@GdkPixbuf.Pixbuf.new_from_bytes]
	// return transfer: full, nullable: false
	@(link_name = "gdk_pixbuf_new_from_data")
	pixbuf_new_from_data :: proc(data: [^]u8, colorspace: Colorspace, has_alpha: b32, bits_per_sample: c.int, width: c.int, height: c.int, rowstride: c.int, destroy_fn: PixbufDestroyNotify, destroy_fn_data: rawptr) -> ^Pixbuf ---
	// Creates a new pixbuf by loading an image from a file.
	//
	// The file format is detected automatically.
	//
	// If `NULL` is returned, then @error will be set. Possible errors are:
	//
	//  - the file could not be opened
	//  - there is no loader for the file's format
	//  - there is not enough memory to allocate the image buffer
	//  - the image buffer contains invalid data
	//
	// The error domains are `GDK_PIXBUF_ERROR` and `G_FILE_ERROR`.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_new_from_file")
	pixbuf_new_from_file_c :: proc(filename: cstring, error_: ^^glib.Error) -> ^Pixbuf ---
	// Creates a new pixbuf by loading an image from a file.
	//
	// The file format is detected automatically.
	//
	// If `NULL` is returned, then @error will be set. Possible errors are:
	//
	//  - the file could not be opened
	//  - there is no loader for the file's format
	//  - there is not enough memory to allocate the image buffer
	//  - the image buffer contains invalid data
	//
	// The error domains are `GDK_PIXBUF_ERROR` and `G_FILE_ERROR`.
	//
	// The image will be scaled to fit in the requested size, optionally preserving
	// the image's aspect ratio.
	//
	// When preserving the aspect ratio, a `width` of -1 will cause the image
	// to be scaled to the exact given height, and a `height` of -1 will cause
	// the image to be scaled to the exact given width. When not preserving
	// aspect ratio, a `width` or `height` of -1 means to not scale the image
	// at all in that dimension. Negative values for `width` and `height` are
	// allowed since 2.8.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_new_from_file_at_scale")
	pixbuf_new_from_file_at_scale_c :: proc(filename: cstring, width: c.int, height: c.int, preserve_aspect_ratio: b32, error_: ^^glib.Error) -> ^Pixbuf ---
	// Creates a new pixbuf by loading an image from a file.
	//
	// The file format is detected automatically.
	//
	// If `NULL` is returned, then @error will be set. Possible errors are:
	//
	//  - the file could not be opened
	//  - there is no loader for the file's format
	//  - there is not enough memory to allocate the image buffer
	//  - the image buffer contains invalid data
	//
	// The error domains are `GDK_PIXBUF_ERROR` and `G_FILE_ERROR`.
	//
	// The image will be scaled to fit in the requested size, preserving
	// the image's aspect ratio. Note that the returned pixbuf may be smaller
	// than `width` x `height`, if the aspect ratio requires it. To load
	// and image at the requested size, regardless of aspect ratio, use
	// [ctor@GdkPixbuf.Pixbuf.new_from_file_at_scale].
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_new_from_file_at_size")
	pixbuf_new_from_file_at_size_c :: proc(filename: cstring, width: c.int, height: c.int, error_: ^^glib.Error) -> ^Pixbuf ---
	// Creates a `GdkPixbuf` from a flat representation that is suitable for
	// storing as inline data in a program.
	//
	// This is useful if you want to ship a program with images, but don't want
	// to depend on any external files.
	//
	// GdkPixbuf ships with a program called `gdk-pixbuf-csource`, which allows
	// for conversion of `GdkPixbuf`s into such a inline representation.
	//
	// In almost all cases, you should pass the `--raw` option to
	// `gdk-pixbuf-csource`. A sample invocation would be:
	//
	// ```
	// gdk-pixbuf-csource --raw --name=myimage_inline myimage.png
	// ```
	//
	// For the typical case where the inline pixbuf is read-only static data,
	// you don't need to copy the pixel data unless you intend to write to
	// it, so you can pass `FALSE` for `copy_pixels`. If you pass `--rle` to
	// `gdk-pixbuf-csource`, a copy will be made even if `copy_pixels` is `FALSE`,
	// so using this option is generally a bad idea.
	//
	// If you create a pixbuf from const inline data compiled into your
	// program, it's probably safe to ignore errors and disable length checks,
	// since things will always succeed:
	//
	// ```c
	// pixbuf = gdk_pixbuf_new_from_inline (-1, myimage_inline, FALSE, NULL);
	// ```
	//
	// For non-const inline data, you could get out of memory. For untrusted
	// inline data located at runtime, you could have corrupt inline data in
	// addition.
	// return transfer: full, nullable: false
	@(link_name = "gdk_pixbuf_new_from_inline")
	pixbuf_new_from_inline_c :: proc(data_length: c.int, data: [^]u8, copy_pixels: b32, error_: ^^glib.Error) -> ^Pixbuf ---
	// Creates a new pixbuf by loading an image from an resource.
	//
	// The file format is detected automatically. If `NULL` is returned, then
	// @error will be set.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_new_from_resource")
	pixbuf_new_from_resource_c :: proc(resource_path: cstring, error_: ^^glib.Error) -> ^Pixbuf ---
	// Creates a new pixbuf by loading an image from an resource.
	//
	// The file format is detected automatically. If `NULL` is returned, then
	// @error will be set.
	//
	// The image will be scaled to fit in the requested size, optionally
	// preserving the image's aspect ratio. When preserving the aspect ratio,
	// a @width of -1 will cause the image to be scaled to the exact given
	// height, and a @height of -1 will cause the image to be scaled to the
	// exact given width. When not preserving aspect ratio, a @width or
	// @height of -1 means to not scale the image at all in that dimension.
	//
	// The stream is not closed.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_new_from_resource_at_scale")
	pixbuf_new_from_resource_at_scale_c :: proc(resource_path: cstring, width: c.int, height: c.int, preserve_aspect_ratio: b32, error_: ^^glib.Error) -> ^Pixbuf ---
	// Creates a new pixbuf by loading an image from an input stream.
	//
	// The file format is detected automatically.
	//
	// If `NULL` is returned, then `error` will be set.
	//
	// The `cancellable` can be used to abort the operation from another thread.
	// If the operation was cancelled, the error `G_IO_ERROR_CANCELLED` will be
	// returned. Other possible errors are in the `GDK_PIXBUF_ERROR` and
	// `G_IO_ERROR` domains.
	//
	// The stream is not closed.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_new_from_stream")
	pixbuf_new_from_stream_c :: proc(stream: ^gio.InputStream, cancellable: ^gio.Cancellable, error_: ^^glib.Error) -> ^Pixbuf ---
	// Creates a new pixbuf by loading an image from an input stream.
	//
	// The file format is detected automatically. If `NULL` is returned, then
	// @error will be set. The @cancellable can be used to abort the operation
	// from another thread. If the operation was cancelled, the error
	// `G_IO_ERROR_CANCELLED` will be returned. Other possible errors are in
	// the `GDK_PIXBUF_ERROR` and `G_IO_ERROR` domains.
	//
	// The image will be scaled to fit in the requested size, optionally
	// preserving the image's aspect ratio.
	//
	// When preserving the aspect ratio, a `width` of -1 will cause the image to be
	// scaled to the exact given height, and a `height` of -1 will cause the image
	// to be scaled to the exact given width. If both `width` and `height` are
	// given, this function will behave as if the smaller of the two values
	// is passed as -1.
	//
	// When not preserving aspect ratio, a `width` or `height` of -1 means to not
	// scale the image at all in that dimension.
	//
	// The stream is not closed.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_new_from_stream_at_scale")
	pixbuf_new_from_stream_at_scale_c :: proc(stream: ^gio.InputStream, width: c.int, height: c.int, preserve_aspect_ratio: b32, cancellable: ^gio.Cancellable, error_: ^^glib.Error) -> ^Pixbuf ---
	// Finishes an asynchronous pixbuf creation operation started with
	// gdk_pixbuf_new_from_stream_async().
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_new_from_stream_finish")
	pixbuf_new_from_stream_finish_c :: proc(async_result: ^gio.AsyncResult, error_: ^^glib.Error) -> ^Pixbuf ---
	// Creates a new pixbuf by parsing XPM data in memory.
	//
	// This data is commonly the result of including an XPM file into a
	// program's C source.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_new_from_xpm_data")
	pixbuf_new_from_xpm_data_c :: proc(data: [^]cstring) -> ^Pixbuf ---
	// Takes an existing pixbuf and adds an alpha channel to it.
	//
	// If the existing pixbuf already had an alpha channel, the channel
	// values are copied from the original; otherwise, the alpha channel
	// is initialized to 255 (full opacity).
	//
	// If `substitute_color` is `TRUE`, then the color specified by the
	// (`r`, `g`, `b`) arguments will be assigned zero opacity. That is,
	// if you pass `(255, 255, 255)` for the substitute color, all white
	// pixels will become fully transparent.
	//
	// If `substitute_color` is `FALSE`, then the (`r`, `g`, `b`) arguments
	// will be ignored.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_add_alpha")
	pixbuf_add_alpha :: proc(pixbuf: ^Pixbuf, substitute_color: b32, r: u8, g: u8, b: u8) -> ^Pixbuf ---
	// Takes an existing pixbuf and checks for the presence of an
	// associated "orientation" option.
	//
	// The orientation option may be provided by the JPEG loader (which
	// reads the exif orientation tag) or the TIFF loader (which reads
	// the TIFF orientation tag, and compensates it for the partial
	// transforms performed by libtiff).
	//
	// If an orientation option/tag is present, the appropriate transform
	// will be performed so that the pixbuf is oriented correctly.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_apply_embedded_orientation")
	pixbuf_apply_embedded_orientation :: proc(src: ^Pixbuf) -> ^Pixbuf ---
	// Creates a transformation of the source image @src by scaling by
	// @scale_x and @scale_y then translating by @offset_x and @offset_y.
	//
	// This gives an image in the coordinates of the destination pixbuf.
	// The rectangle (@dest_x, @dest_y, @dest_width, @dest_height)
	// is then alpha blended onto the corresponding rectangle of the
	// original destination image.
	//
	// When the destination rectangle contains parts not in the source
	// image, the data at the edges of the source image is replicated
	// to infinity.
	//
	// ![](composite.png)
	@(link_name = "gdk_pixbuf_composite")
	pixbuf_composite :: proc(src: ^Pixbuf, dest: ^Pixbuf, dest_x: c.int, dest_y: c.int, dest_width: c.int, dest_height: c.int, offset_x: c.double, offset_y: c.double, scale_x: c.double, scale_y: c.double, interp_type: InterpType, overall_alpha: c.int) ---
	// Creates a transformation of the source image @src by scaling by
	// @scale_x and @scale_y then translating by @offset_x and @offset_y,
	// then alpha blends the rectangle (@dest_x ,@dest_y, @dest_width,
	// @dest_height) of the resulting image with a checkboard of the
	// colors @color1 and @color2 and renders it onto the destination
	// image.
	//
	// If the source image has no alpha channel, and @overall_alpha is 255, a fast
	// path is used which omits the alpha blending and just performs the scaling.
	//
	// See gdk_pixbuf_composite_color_simple() for a simpler variant of this
	// function suitable for many tasks.
	@(link_name = "gdk_pixbuf_composite_color")
	pixbuf_composite_color :: proc(src: ^Pixbuf, dest: ^Pixbuf, dest_x: c.int, dest_y: c.int, dest_width: c.int, dest_height: c.int, offset_x: c.double, offset_y: c.double, scale_x: c.double, scale_y: c.double, interp_type: InterpType, overall_alpha: c.int, check_x: c.int, check_y: c.int, check_size: c.int, color1: u32, color2: u32) ---
	// Creates a new pixbuf by scaling `src` to `dest_width` x `dest_height`
	// and alpha blending the result with a checkboard of colors `color1`
	// and `color2`.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_composite_color_simple")
	pixbuf_composite_color_simple :: proc(src: ^Pixbuf, dest_width: c.int, dest_height: c.int, interp_type: InterpType, overall_alpha: c.int, check_size: c.int, color1: u32, color2: u32) -> ^Pixbuf ---
	// Creates a new `GdkPixbuf` with a copy of the information in the specified
	// `pixbuf`.
	//
	// Note that this does not copy the options set on the original `GdkPixbuf`,
	// use gdk_pixbuf_copy_options() for this.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_copy")
	pixbuf_copy :: proc(pixbuf: ^Pixbuf) -> ^Pixbuf ---
	// Copies a rectangular area from `src_pixbuf` to `dest_pixbuf`.
	//
	// Conversion of pixbuf formats is done automatically.
	//
	// If the source rectangle overlaps the destination rectangle on the
	// same pixbuf, it will be overwritten during the copy operation.
	// Therefore, you can not use this function to scroll a pixbuf.
	@(link_name = "gdk_pixbuf_copy_area")
	pixbuf_copy_area :: proc(src_pixbuf: ^Pixbuf, src_x: c.int, src_y: c.int, width: c.int, height: c.int, dest_pixbuf: ^Pixbuf, dest_x: c.int, dest_y: c.int) ---
	// Copies the key/value pair options attached to a `GdkPixbuf` to another
	// `GdkPixbuf`.
	//
	// This is useful to keep original metadata after having manipulated
	// a file. However be careful to remove metadata which you've already
	// applied, such as the "orientation" option after rotating the image.
	@(link_name = "gdk_pixbuf_copy_options")
	pixbuf_copy_options :: proc(src_pixbuf: ^Pixbuf, dest_pixbuf: ^Pixbuf) -> b32 ---
	// Clears a pixbuf to the given RGBA value, converting the RGBA value into
	// the pixbuf's pixel format.
	//
	// The alpha component will be ignored if the pixbuf doesn't have an alpha
	// channel.
	@(link_name = "gdk_pixbuf_fill")
	pixbuf_fill :: proc(pixbuf: ^Pixbuf, pixel: u32) ---
	// Flips a pixbuf horizontally or vertically and returns the
	// result in a new pixbuf.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_flip")
	pixbuf_flip :: proc(src: ^Pixbuf, horizontal: b32) -> ^Pixbuf ---
	// Queries the number of bits per color sample in a pixbuf.
	@(link_name = "gdk_pixbuf_get_bits_per_sample")
	pixbuf_get_bits_per_sample :: proc(pixbuf: ^Pixbuf) -> c.int ---
	// Returns the length of the pixel data, in bytes.
	@(link_name = "gdk_pixbuf_get_byte_length")
	pixbuf_get_byte_length :: proc(pixbuf: ^Pixbuf) -> c.size_t ---
	// Queries the color space of a pixbuf.
	@(link_name = "gdk_pixbuf_get_colorspace")
	pixbuf_get_colorspace :: proc(pixbuf: ^Pixbuf) -> Colorspace ---
	// Queries whether a pixbuf has an alpha channel (opacity information).
	@(link_name = "gdk_pixbuf_get_has_alpha")
	pixbuf_get_has_alpha :: proc(pixbuf: ^Pixbuf) -> b32 ---
	// Queries the height of a pixbuf.
	@(link_name = "gdk_pixbuf_get_height")
	pixbuf_get_height :: proc(pixbuf: ^Pixbuf) -> c.int ---
	// Queries the number of channels of a pixbuf.
	@(link_name = "gdk_pixbuf_get_n_channels")
	pixbuf_get_n_channels :: proc(pixbuf: ^Pixbuf) -> c.int ---
	// Looks up @key in the list of options that may have been attached to the
	// @pixbuf when it was loaded, or that may have been attached by another
	// function using gdk_pixbuf_set_option().
	//
	// For instance, the ANI loader provides "Title" and "Artist" options.
	// The ICO, XBM, and XPM loaders provide "x_hot" and "y_hot" hot-spot
	// options for cursor definitions. The PNG loader provides the tEXt ancillary
	// chunk key/value pairs as options. Since 2.12, the TIFF and JPEG loaders
	// return an "orientation" option string that corresponds to the embedded
	// TIFF/Exif orientation tag (if present). Since 2.32, the TIFF loader sets
	// the "multipage" option string to "yes" when a multi-page TIFF is loaded.
	// Since 2.32 the JPEG and PNG loaders set "x-dpi" and "y-dpi" if the file
	// contains image density information in dots per inch.
	// Since 2.36.6, the JPEG loader sets the "comment" option with the comment
	// EXIF tag.
	// return transfer: none, nullable: true
	@(link_name = "gdk_pixbuf_get_option")
	pixbuf_get_option :: proc(pixbuf: ^Pixbuf, key: cstring) -> cstring ---
	// Returns a `GHashTable` with a list of all the options that may have been
	// attached to the `pixbuf` when it was loaded, or that may have been
	// attached by another function using [method@GdkPixbuf.Pixbuf.set_option].
	// return transfer: container, nullable: false
	@(link_name = "gdk_pixbuf_get_options")
	pixbuf_get_options :: proc(pixbuf: ^Pixbuf) -> ^glib.HashTable ---
	// Queries a pointer to the pixel data of a pixbuf.
	//
	// This function will cause an implicit copy of the pixbuf data if the
	// pixbuf was created from read-only data.
	//
	// Please see the section on [image data](class.Pixbuf.html#image-data) for information
	// about how the pixel data is stored in memory.
	@(link_name = "gdk_pixbuf_get_pixels")
	pixbuf_get_pixels :: proc(pixbuf: ^Pixbuf) -> [^]u8 ---
	// Queries a pointer to the pixel data of a pixbuf.
	//
	// This function will cause an implicit copy of the pixbuf data if the
	// pixbuf was created from read-only data.
	//
	// Please see the section on [image data](class.Pixbuf.html#image-data) for information
	// about how the pixel data is stored in memory.
	@(link_name = "gdk_pixbuf_get_pixels_with_length")
	pixbuf_get_pixels_with_length_c :: proc(pixbuf: ^Pixbuf, length: ^c.uint) -> [^]u8 ---
	// Queries the rowstride of a pixbuf, which is the number of bytes between
	// the start of a row and the start of the next row.
	@(link_name = "gdk_pixbuf_get_rowstride")
	pixbuf_get_rowstride :: proc(pixbuf: ^Pixbuf) -> c.int ---
	// Queries the width of a pixbuf.
	@(link_name = "gdk_pixbuf_get_width")
	pixbuf_get_width :: proc(pixbuf: ^Pixbuf) -> c.int ---
	// Creates a new pixbuf which represents a sub-region of `src_pixbuf`.
	//
	// The new pixbuf shares its pixels with the original pixbuf, so
	// writing to one affects both.  The new pixbuf holds a reference to
	// `src_pixbuf`, so `src_pixbuf` will not be finalized until the new
	// pixbuf is finalized.
	//
	// Note that if `src_pixbuf` is read-only, this function will force it
	// to be mutable.
	// return transfer: full, nullable: false
	@(link_name = "gdk_pixbuf_new_subpixbuf")
	pixbuf_new_subpixbuf :: proc(src_pixbuf: ^Pixbuf, src_x: c.int, src_y: c.int, width: c.int, height: c.int) -> ^Pixbuf ---
	// Provides a #GBytes buffer containing the raw pixel data; the data
	// must not be modified.
	//
	// This function allows skipping the implicit copy that must be made
	// if gdk_pixbuf_get_pixels() is called on a read-only pixbuf.
	// return transfer: full, nullable: false
	@(link_name = "gdk_pixbuf_read_pixel_bytes")
	pixbuf_read_pixel_bytes :: proc(pixbuf: ^Pixbuf) -> ^glib.Bytes ---
	// Provides a read-only pointer to the raw pixel data.
	//
	// This function allows skipping the implicit copy that must be made
	// if gdk_pixbuf_get_pixels() is called on a read-only pixbuf.
	@(link_name = "gdk_pixbuf_read_pixels")
	pixbuf_read_pixels :: proc(pixbuf: ^Pixbuf) -> ^u8 ---
	// Removes the key/value pair option attached to a `GdkPixbuf`.
	@(link_name = "gdk_pixbuf_remove_option")
	pixbuf_remove_option :: proc(pixbuf: ^Pixbuf, key: cstring) -> b32 ---
	// Rotates a pixbuf by a multiple of 90 degrees, and returns the
	// result in a new pixbuf.
	//
	// If `angle` is 0, this function will return a copy of `src`.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_rotate_simple")
	pixbuf_rotate_simple :: proc(src: ^Pixbuf, angle: PixbufRotation) -> ^Pixbuf ---
	// Modifies saturation and optionally pixelates `src`, placing the result in
	// `dest`.
	//
	// The `src` and `dest` pixbufs must have the same image format, size, and
	// rowstride.
	//
	// The `src` and `dest` arguments may be the same pixbuf with no ill effects.
	//
	// If `saturation` is 1.0 then saturation is not changed. If it's less than 1.0,
	// saturation is reduced (the image turns toward grayscale); if greater than
	// 1.0, saturation is increased (the image gets more vivid colors).
	//
	// If `pixelate` is `TRUE`, then pixels are faded in a checkerboard pattern to
	// create a pixelated image.
	@(link_name = "gdk_pixbuf_saturate_and_pixelate")
	pixbuf_saturate_and_pixelate :: proc(src: ^Pixbuf, dest: ^Pixbuf, saturation: c.float, pixelate: b32) ---
	// Vector version of `gdk_pixbuf_save_to_buffer()`.
	//
	// Saves pixbuf to a new buffer in format @type, which is currently "jpeg",
	// "tiff", "png", "ico" or "bmp".
	//
	// See [method@GdkPixbuf.Pixbuf.save_to_buffer] for more details.
	@(link_name = "gdk_pixbuf_save_to_bufferv")
	pixbuf_save_to_bufferv_c :: proc(pixbuf: ^Pixbuf, buffer: ^[^]u8, buffer_size: ^c.size_t, type_: cstring, option_keys: [^]cstring, option_values: [^]cstring, error_: ^^glib.Error) -> b32 ---
	// Vector version of `gdk_pixbuf_save_to_callback()`.
	//
	// Saves pixbuf to a callback in format @type, which is currently "jpeg",
	// "png", "tiff", "ico" or "bmp".
	//
	// If @error is set, `FALSE` will be returned.
	//
	// See [method@GdkPixbuf.Pixbuf.save_to_callback] for more details.
	@(link_name = "gdk_pixbuf_save_to_callbackv")
	pixbuf_save_to_callbackv_c :: proc(pixbuf: ^Pixbuf, save_func: PixbufSaveFunc, user_data: rawptr, type_: cstring, option_keys: [^]cstring, option_values: [^]cstring, error_: ^^glib.Error) -> b32 ---
	// Saves `pixbuf` to an output stream.
	//
	// Supported file formats are currently "jpeg", "tiff", "png", "ico" or
	// "bmp".
	//
	// See [method@GdkPixbuf.Pixbuf.save_to_stream] for more details.
	@(link_name = "gdk_pixbuf_save_to_streamv")
	pixbuf_save_to_streamv_c :: proc(pixbuf: ^Pixbuf, stream: ^gio.OutputStream, type_: cstring, option_keys: [^]cstring, option_values: [^]cstring, cancellable: ^gio.Cancellable, error_: ^^glib.Error) -> b32 ---
	// Saves `pixbuf` to an output stream asynchronously.
	//
	// For more details see gdk_pixbuf_save_to_streamv(), which is the synchronous
	// version of this function.
	//
	// When the operation is finished, `callback` will be called in the main thread.
	//
	// You can then call gdk_pixbuf_save_to_stream_finish() to get the result of
	// the operation.
	@(link_name = "gdk_pixbuf_save_to_streamv_async")
	pixbuf_save_to_streamv_async_c :: proc(pixbuf: ^Pixbuf, stream: ^gio.OutputStream, type_: cstring, option_keys: [^]cstring, option_values: [^]cstring, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Vector version of `gdk_pixbuf_save()`.
	//
	// Saves pixbuf to a file in `type`, which is currently "jpeg", "png", "tiff", "ico" or "bmp".
	//
	// If @error is set, `FALSE` will be returned.
	//
	// See [method@GdkPixbuf.Pixbuf.save] for more details.
	@(link_name = "gdk_pixbuf_savev")
	pixbuf_savev_c :: proc(pixbuf: ^Pixbuf, filename: cstring, type_: cstring, option_keys: [^]cstring, option_values: [^]cstring, error_: ^^glib.Error) -> b32 ---
	// Creates a transformation of the source image @src by scaling by
	// @scale_x and @scale_y then translating by @offset_x and @offset_y,
	// then renders the rectangle (@dest_x, @dest_y, @dest_width,
	// @dest_height) of the resulting image onto the destination image
	// replacing the previous contents.
	//
	// Try to use gdk_pixbuf_scale_simple() first; this function is
	// the industrial-strength power tool you can fall back to, if
	// gdk_pixbuf_scale_simple() isn't powerful enough.
	//
	// If the source rectangle overlaps the destination rectangle on the
	// same pixbuf, it will be overwritten during the scaling which
	// results in rendering artifacts.
	@(link_name = "gdk_pixbuf_scale")
	pixbuf_scale :: proc(src: ^Pixbuf, dest: ^Pixbuf, dest_x: c.int, dest_y: c.int, dest_width: c.int, dest_height: c.int, offset_x: c.double, offset_y: c.double, scale_x: c.double, scale_y: c.double, interp_type: InterpType) ---
	// Create a new pixbuf containing a copy of `src` scaled to
	// `dest_width` x `dest_height`.
	//
	// This function leaves `src` unaffected.
	//
	// The `interp_type` should be `GDK_INTERP_NEAREST` if you want maximum
	// speed (but when scaling down `GDK_INTERP_NEAREST` is usually unusably
	// ugly). The default `interp_type` should be `GDK_INTERP_BILINEAR` which
	// offers reasonable quality and speed.
	//
	// You can scale a sub-portion of `src` by creating a sub-pixbuf
	// pointing into `src`; see [method@GdkPixbuf.Pixbuf.new_subpixbuf].
	//
	// If `dest_width` and `dest_height` are equal to the width and height of
	// `src`, this function will return an unscaled copy of `src`.
	//
	// For more complicated scaling/alpha blending see [method@GdkPixbuf.Pixbuf.scale]
	// and [method@GdkPixbuf.Pixbuf.composite].
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_scale_simple")
	pixbuf_scale_simple :: proc(src: ^Pixbuf, dest_width: c.int, dest_height: c.int, interp_type: InterpType) -> ^Pixbuf ---
	// Attaches a key/value pair as an option to a `GdkPixbuf`.
	//
	// If `key` already exists in the list of options attached to the `pixbuf`,
	// the new value is ignored and `FALSE` is returned.
	@(link_name = "gdk_pixbuf_set_option")
	pixbuf_set_option :: proc(pixbuf: ^Pixbuf, key: cstring, value: cstring) -> b32 ---
	// Calculates the rowstride that an image created with those values would
	// have.
	//
	// This function is useful for front-ends and backends that want to check
	// image values without needing to create a `GdkPixbuf`.
	@(link_name = "gdk_pixbuf_calculate_rowstride")
	pixbuf_calculate_rowstride :: proc(colorspace: Colorspace, has_alpha: b32, bits_per_sample: c.int, width: c.int, height: c.int) -> c.int ---
	// Parses an image file far enough to determine its format and size.
	// return transfer: none, nullable: true
	@(link_name = "gdk_pixbuf_get_file_info")
	pixbuf_get_file_info_c :: proc(filename: cstring, width: ^c.int, height: ^c.int) -> ^PixbufFormat ---
	// Asynchronously parses an image file far enough to determine its
	// format and size.
	//
	// For more details see gdk_pixbuf_get_file_info(), which is the synchronous
	// version of this function.
	//
	// When the operation is finished, @callback will be called in the
	// main thread. You can then call gdk_pixbuf_get_file_info_finish() to
	// get the result of the operation.
	@(link_name = "gdk_pixbuf_get_file_info_async")
	pixbuf_get_file_info_async :: proc(filename: cstring, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes an asynchronous pixbuf parsing operation started with
	// gdk_pixbuf_get_file_info_async().
	// return transfer: none, nullable: true
	@(link_name = "gdk_pixbuf_get_file_info_finish")
	pixbuf_get_file_info_finish_c :: proc(async_result: ^gio.AsyncResult, width: ^c.int, height: ^c.int, error_: ^^glib.Error) -> ^PixbufFormat ---
	// Obtains the available information about the image formats supported
	// by GdkPixbuf.
	// return transfer: container, nullable: false
	@(link_name = "gdk_pixbuf_get_formats")
	pixbuf_get_formats :: proc() -> ^glib.SList ---
	// Initalizes the gdk-pixbuf loader modules referenced by the `loaders.cache`
	// file present inside that directory.
	//
	// This is to be used by applications that want to ship certain loaders
	// in a different location from the system ones.
	//
	// This is needed when the OS or runtime ships a minimal number of loaders
	// so as to reduce the potential attack surface of carefully crafted image
	// files, especially for uncommon file types. Applications that require
	// broader image file types coverage, such as image viewers, would be
	// expected to ship the gdk-pixbuf modules in a separate location, bundled
	// with the application in a separate directory from the OS or runtime-
	// provided modules.
	@(link_name = "gdk_pixbuf_init_modules")
	pixbuf_init_modules_c :: proc(path: cstring, error_: ^^glib.Error) -> b32 ---
	// Creates a new pixbuf by asynchronously loading an image from an input stream.
	//
	// For more details see gdk_pixbuf_new_from_stream(), which is the synchronous
	// version of this function.
	//
	// When the operation is finished, @callback will be called in the main thread.
	// You can then call gdk_pixbuf_new_from_stream_finish() to get the result of
	// the operation.
	@(link_name = "gdk_pixbuf_new_from_stream_async")
	pixbuf_new_from_stream_async :: proc(stream: ^gio.InputStream, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Creates a new pixbuf by asynchronously loading an image from an input stream.
	//
	// For more details see gdk_pixbuf_new_from_stream_at_scale(), which is the synchronous
	// version of this function.
	//
	// When the operation is finished, @callback will be called in the main thread.
	// You can then call gdk_pixbuf_new_from_stream_finish() to get the result of the operation.
	@(link_name = "gdk_pixbuf_new_from_stream_at_scale_async")
	pixbuf_new_from_stream_at_scale_async :: proc(stream: ^gio.InputStream, width: c.int, height: c.int, preserve_aspect_ratio: b32, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes an asynchronous pixbuf save operation started with
	// gdk_pixbuf_save_to_stream_async().
	@(link_name = "gdk_pixbuf_save_to_stream_finish")
	pixbuf_save_to_stream_finish_c :: proc(async_result: ^gio.AsyncResult, error_: ^^glib.Error) -> b32 ---
	@(link_name = "gdk_pixbuf_animation_get_type")
	pixbuf_animation_get_type :: proc() -> c.size_t ---
	// Creates a new animation by loading it from a file.
	//
	// The file format is detected automatically.
	//
	// If the file's format does not support multi-frame images, then an animation
	// with a single frame will be created.
	//
	// Possible errors are in the `GDK_PIXBUF_ERROR` and `G_FILE_ERROR` domains.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_animation_new_from_file")
	pixbuf_animation_new_from_file_c :: proc(filename: cstring, error_: ^^glib.Error) -> ^PixbufAnimation ---
	// Creates a new pixbuf animation by loading an image from an resource.
	//
	// The file format is detected automatically. If `NULL` is returned, then
	// @error will be set.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_animation_new_from_resource")
	pixbuf_animation_new_from_resource_c :: proc(resource_path: cstring, error_: ^^glib.Error) -> ^PixbufAnimation ---
	// Creates a new animation by loading it from an input stream.
	//
	// The file format is detected automatically.
	//
	// If `NULL` is returned, then @error will be set.
	//
	// The @cancellable can be used to abort the operation from another thread.
	// If the operation was cancelled, the error `G_IO_ERROR_CANCELLED` will be
	// returned. Other possible errors are in the `GDK_PIXBUF_ERROR` and
	// `G_IO_ERROR` domains.
	//
	// The stream is not closed.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_animation_new_from_stream")
	pixbuf_animation_new_from_stream_c :: proc(stream: ^gio.InputStream, cancellable: ^gio.Cancellable, error_: ^^glib.Error) -> ^PixbufAnimation ---
	// Finishes an asynchronous pixbuf animation creation operation started with
	// [func@GdkPixbuf.PixbufAnimation.new_from_stream_async].
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_animation_new_from_stream_finish")
	pixbuf_animation_new_from_stream_finish_c :: proc(async_result: ^gio.AsyncResult, error_: ^^glib.Error) -> ^PixbufAnimation ---
	// Queries the height of the bounding box of a pixbuf animation.
	@(link_name = "gdk_pixbuf_animation_get_height")
	pixbuf_animation_get_height :: proc(animation: ^PixbufAnimation) -> c.int ---
	// Get an iterator for displaying an animation.
	//
	// The iterator provides the frames that should be displayed at a
	// given time.
	//
	// @start_time would normally come from g_get_current_time(), and marks
	// the beginning of animation playback. After creating an iterator, you
	// should immediately display the pixbuf returned by
	// gdk_pixbuf_animation_iter_get_pixbuf(). Then, you should install
	// a timeout (with g_timeout_add()) or by some other mechanism ensure
	// that you'll update the image after
	// gdk_pixbuf_animation_iter_get_delay_time() milliseconds. Each time
	// the image is updated, you should reinstall the timeout with the new,
	// possibly-changed delay time.
	//
	// As a shortcut, if @start_time is `NULL`, the result of
	// g_get_current_time() will be used automatically.
	//
	// To update the image (i.e. possibly change the result of
	// gdk_pixbuf_animation_iter_get_pixbuf() to a new frame of the animation),
	// call gdk_pixbuf_animation_iter_advance().
	//
	// If you're using #GdkPixbufLoader, in addition to updating the image
	// after the delay time, you should also update it whenever you
	// receive the area_updated signal and
	// gdk_pixbuf_animation_iter_on_currently_loading_frame() returns
	// `TRUE`. In this case, the frame currently being fed into the loader
	// has received new data, so needs to be refreshed. The delay time for
	// a frame may also be modified after an area_updated signal, for
	// example if the delay time for a frame is encoded in the data after
	// the frame itself. So your timeout should be reinstalled after any
	// area_updated signal.
	//
	// A delay time of -1 is possible, indicating "infinite".
	// return transfer: full, nullable: false
	@(link_name = "gdk_pixbuf_animation_get_iter")
	pixbuf_animation_get_iter :: proc(animation: ^PixbufAnimation, start_time: ^glib.TimeVal) -> ^PixbufAnimationIter ---
	// Retrieves a static image for the animation.
	//
	// If an animation is really just a plain image (has only one frame),
	// this function returns that image.
	//
	// If the animation is an animation, this function returns a reasonable
	// image to use as a static unanimated image, which might be the first
	// frame, or something more sophisticated depending on the file format.
	//
	// If an animation hasn't loaded any frames yet, this function will
	// return `NULL`.
	@(link_name = "gdk_pixbuf_animation_get_static_image")
	pixbuf_animation_get_static_image :: proc(animation: ^PixbufAnimation) -> ^Pixbuf ---
	// Queries the width of the bounding box of a pixbuf animation.
	@(link_name = "gdk_pixbuf_animation_get_width")
	pixbuf_animation_get_width :: proc(animation: ^PixbufAnimation) -> c.int ---
	// Checks whether the animation is a static image.
	//
	// If you load a file with gdk_pixbuf_animation_new_from_file() and it
	// turns out to be a plain, unanimated image, then this function will
	// return `TRUE`. Use gdk_pixbuf_animation_get_static_image() to retrieve
	// the image.
	@(link_name = "gdk_pixbuf_animation_is_static_image")
	pixbuf_animation_is_static_image :: proc(animation: ^PixbufAnimation) -> b32 ---
	// Creates a new animation by asynchronously loading an image from an input stream.
	//
	// For more details see gdk_pixbuf_new_from_stream(), which is the synchronous
	// version of this function.
	//
	// When the operation is finished, `callback` will be called in the main thread.
	// You can then call gdk_pixbuf_animation_new_from_stream_finish() to get the
	// result of the operation.
	@(link_name = "gdk_pixbuf_animation_new_from_stream_async")
	pixbuf_animation_new_from_stream_async :: proc(stream: ^gio.InputStream, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	@(link_name = "gdk_pixbuf_animation_iter_get_type")
	pixbuf_animation_iter_get_type :: proc() -> c.size_t ---
	// Possibly advances an animation to a new frame.
	//
	// Chooses the frame based on the start time passed to
	// gdk_pixbuf_animation_get_iter().
	//
	// @current_time would normally come from g_get_current_time(), and
	// must be greater than or equal to the time passed to
	// gdk_pixbuf_animation_get_iter(), and must increase or remain
	// unchanged each time gdk_pixbuf_animation_iter_get_pixbuf() is
	// called. That is, you can't go backward in time; animations only
	// play forward.
	//
	// As a shortcut, pass `NULL` for the current time and g_get_current_time()
	// will be invoked on your behalf. So you only need to explicitly pass
	// @current_time if you're doing something odd like playing the animation
	// at double speed.
	//
	// If this function returns `FALSE`, there's no need to update the animation
	// display, assuming the display had been rendered prior to advancing;
	// if `TRUE`, you need to call gdk_pixbuf_animation_iter_get_pixbuf()
	// and update the display with the new pixbuf.
	@(link_name = "gdk_pixbuf_animation_iter_advance")
	pixbuf_animation_iter_advance :: proc(iter: ^PixbufAnimationIter, current_time: ^glib.TimeVal) -> b32 ---
	// Gets the number of milliseconds the current pixbuf should be displayed,
	// or -1 if the current pixbuf should be displayed forever.
	//
	// The `g_timeout_add()` function conveniently takes a timeout in milliseconds,
	// so you can use a timeout to schedule the next update.
	//
	// Note that some formats, like GIF, might clamp the timeout values in the
	// image file to avoid updates that are just too quick. The minimum timeout
	// for GIF images is currently 20 milliseconds.
	@(link_name = "gdk_pixbuf_animation_iter_get_delay_time")
	pixbuf_animation_iter_get_delay_time :: proc(iter: ^PixbufAnimationIter) -> c.int ---
	// Gets the current pixbuf which should be displayed.
	//
	// The pixbuf might not be the same size as the animation itself
	// (gdk_pixbuf_animation_get_width(), gdk_pixbuf_animation_get_height()).
	//
	// This pixbuf should be displayed for gdk_pixbuf_animation_iter_get_delay_time()
	// milliseconds.
	//
	// The caller of this function does not own a reference to the returned
	// pixbuf; the returned pixbuf will become invalid when the iterator
	// advances to the next frame, which may happen anytime you call
	// gdk_pixbuf_animation_iter_advance().
	//
	// Copy the pixbuf to keep it (don't just add a reference), as it may get
	// recycled as you advance the iterator.
	@(link_name = "gdk_pixbuf_animation_iter_get_pixbuf")
	pixbuf_animation_iter_get_pixbuf :: proc(iter: ^PixbufAnimationIter) -> ^Pixbuf ---
	// Used to determine how to respond to the area_updated signal on
	// #GdkPixbufLoader when loading an animation.
	//
	// The `::area_updated` signal is emitted for an area of the frame currently
	// streaming in to the loader. So if you're on the currently loading frame,
	// you will need to redraw the screen for the updated area.
	@(link_name = "gdk_pixbuf_animation_iter_on_currently_loading_frame")
	pixbuf_animation_iter_on_currently_loading_frame :: proc(iter: ^PixbufAnimationIter) -> b32 ---
	@(link_name = "gdk_pixbuf_loader_get_type")
	pixbuf_loader_get_type :: proc() -> c.size_t ---
	// Creates a new pixbuf loader object.
	// return transfer: full, nullable: false
	@(link_name = "gdk_pixbuf_loader_new")
	pixbuf_loader_new :: proc() -> ^PixbufLoader ---
	// Creates a new pixbuf loader object that always attempts to parse
	// image data as if it were an image of MIME type @mime_type, instead of
	// identifying the type automatically.
	//
	// This function is useful if you want an error if the image isn't the
	// expected MIME type; for loading image formats that can't be reliably
	// identified by looking at the data; or if the user manually forces a
	// specific MIME type.
	//
	// The list of supported mime types depends on what image loaders
	// are installed, but typically "image/png", "image/jpeg", "image/gif",
	// "image/tiff" and "image/x-xpixmap" are among the supported mime types.
	// To obtain the full list of supported mime types, call
	// gdk_pixbuf_format_get_mime_types() on each of the #GdkPixbufFormat
	// structs returned by gdk_pixbuf_get_formats().
	// return transfer: full, nullable: false
	@(link_name = "gdk_pixbuf_loader_new_with_mime_type")
	pixbuf_loader_new_with_mime_type_c :: proc(mime_type: cstring, error_: ^^glib.Error) -> ^PixbufLoader ---
	// Creates a new pixbuf loader object that always attempts to parse
	// image data as if it were an image of type @image_type, instead of
	// identifying the type automatically.
	//
	// This function is useful if you want an error if the image isn't the
	// expected type; for loading image formats that can't be reliably
	// identified by looking at the data; or if the user manually forces
	// a specific type.
	//
	// The list of supported image formats depends on what image loaders
	// are installed, but typically "png", "jpeg", "gif", "tiff" and
	// "xpm" are among the supported formats. To obtain the full list of
	// supported image formats, call gdk_pixbuf_format_get_name() on each
	// of the #GdkPixbufFormat structs returned by gdk_pixbuf_get_formats().
	// return transfer: full, nullable: false
	@(link_name = "gdk_pixbuf_loader_new_with_type")
	pixbuf_loader_new_with_type_c :: proc(image_type: cstring, error_: ^^glib.Error) -> ^PixbufLoader ---
	// Informs a pixbuf loader that no further writes with
	// gdk_pixbuf_loader_write() will occur, so that it can free its
	// internal loading structures.
	//
	// This function also tries to parse any data that hasn't yet been parsed;
	// if the remaining data is partial or corrupt, an error will be returned.
	//
	// If `FALSE` is returned, `error` will be set to an error from the
	// `GDK_PIXBUF_ERROR` or `G_FILE_ERROR` domains.
	//
	// If you're just cancelling a load rather than expecting it to be finished,
	// passing `NULL` for `error` to ignore it is reasonable.
	//
	// Remember that this function does not release a reference on the loader, so
	// you will need to explicitly release any reference you hold.
	@(link_name = "gdk_pixbuf_loader_close")
	pixbuf_loader_close_c :: proc(loader: ^PixbufLoader, error_: ^^glib.Error) -> b32 ---
	// Queries the #GdkPixbufAnimation that a pixbuf loader is currently creating.
	//
	// In general it only makes sense to call this function after the
	// [signal@GdkPixbuf.PixbufLoader::area-prepared] signal has been emitted by
	// the loader.
	//
	// If the loader doesn't have enough bytes yet, and hasn't emitted the `area-prepared`
	// signal, this function will return `NULL`.
	// return transfer: none, nullable: true
	@(link_name = "gdk_pixbuf_loader_get_animation")
	pixbuf_loader_get_animation :: proc(loader: ^PixbufLoader) -> ^PixbufAnimation ---
	// Obtains the available information about the format of the
	// currently loading image file.
	// return transfer: none, nullable: true
	@(link_name = "gdk_pixbuf_loader_get_format")
	pixbuf_loader_get_format :: proc(loader: ^PixbufLoader) -> ^PixbufFormat ---
	// Queries the #GdkPixbuf that a pixbuf loader is currently creating.
	//
	// In general it only makes sense to call this function after the
	// [signal@GdkPixbuf.PixbufLoader::area-prepared] signal has been
	// emitted by the loader; this means that enough data has been read
	// to know the size of the image that will be allocated.
	//
	// If the loader has not received enough data via gdk_pixbuf_loader_write(),
	// then this function returns `NULL`.
	//
	// The returned pixbuf will be the same in all future calls to the loader,
	// so if you want to keep using it, you should acquire a reference to it.
	//
	// Additionally, if the loader is an animation, it will return the "static
	// image" of the animation (see gdk_pixbuf_animation_get_static_image()).
	// return transfer: none, nullable: true
	@(link_name = "gdk_pixbuf_loader_get_pixbuf")
	pixbuf_loader_get_pixbuf :: proc(loader: ^PixbufLoader) -> ^Pixbuf ---
	// Causes the image to be scaled while it is loaded.
	//
	// The desired image size can be determined relative to the original
	// size of the image by calling gdk_pixbuf_loader_set_size() from a
	// signal handler for the ::size-prepared signal.
	//
	// Attempts to set the desired image size  are ignored after the
	// emission of the ::size-prepared signal.
	@(link_name = "gdk_pixbuf_loader_set_size")
	pixbuf_loader_set_size :: proc(loader: ^PixbufLoader, width: c.int, height: c.int) ---
	// Parses the next `count` bytes in the given image buffer.
	@(link_name = "gdk_pixbuf_loader_write")
	pixbuf_loader_write_c :: proc(loader: ^PixbufLoader, buf: [^]u8, count: c.size_t, error_: ^^glib.Error) -> b32 ---
	// Parses the next contents of the given image buffer.
	@(link_name = "gdk_pixbuf_loader_write_bytes")
	pixbuf_loader_write_bytes_c :: proc(loader: ^PixbufLoader, buffer: ^glib.Bytes, error_: ^^glib.Error) -> b32 ---
	@(link_name = "gdk_pixbuf_non_anim_get_type")
	pixbuf_non_anim_get_type :: proc() -> c.size_t ---
	// return transfer: full, nullable: false
	@(link_name = "gdk_pixbuf_non_anim_new")
	pixbuf_non_anim_new :: proc(pixbuf: ^Pixbuf) -> ^PixbufNonAnim ---
	@(link_name = "gdk_pixbuf_simple_anim_get_type")
	pixbuf_simple_anim_get_type :: proc() -> c.size_t ---
	// Creates a new, empty animation.
	// return transfer: full, nullable: false
	@(link_name = "gdk_pixbuf_simple_anim_new")
	pixbuf_simple_anim_new :: proc(width: c.int, height: c.int, rate: c.float) -> ^PixbufSimpleAnim ---
	// Adds a new frame to @animation. The @pixbuf must
	// have the dimensions specified when the animation
	// was constructed.
	@(link_name = "gdk_pixbuf_simple_anim_add_frame")
	pixbuf_simple_anim_add_frame :: proc(animation: ^PixbufSimpleAnim, pixbuf: ^Pixbuf) ---
	// Gets whether @animation should loop indefinitely when it reaches the end.
	@(link_name = "gdk_pixbuf_simple_anim_get_loop")
	pixbuf_simple_anim_get_loop :: proc(animation: ^PixbufSimpleAnim) -> b32 ---
	// Sets whether @animation should loop indefinitely when it reaches the end.
	@(link_name = "gdk_pixbuf_simple_anim_set_loop")
	pixbuf_simple_anim_set_loop :: proc(animation: ^PixbufSimpleAnim, loop: b32) ---
	@(link_name = "gdk_pixbuf_simple_anim_iter_get_type")
	pixbuf_simple_anim_iter_get_type :: proc() -> c.size_t ---
}

pixbuf_new_from_file_err :: proc(filename: cstring) -> (^Pixbuf, ^glib.Error) {
	err: ^glib.Error
	res := pixbuf_new_from_file_c(filename, &err)
	return res, err
}
pixbuf_new_from_file :: proc {
	pixbuf_new_from_file_c,
	pixbuf_new_from_file_err,
}
pixbuf_new_from_file_at_scale_err :: proc(
	filename: cstring,
	width: c.int,
	height: c.int,
	preserve_aspect_ratio: b32,
) -> (
	^Pixbuf,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_new_from_file_at_scale_c(filename, width, height, preserve_aspect_ratio, &err)
	return res, err
}
pixbuf_new_from_file_at_scale :: proc {
	pixbuf_new_from_file_at_scale_c,
	pixbuf_new_from_file_at_scale_err,
}
pixbuf_new_from_file_at_size_err :: proc(
	filename: cstring,
	width: c.int,
	height: c.int,
) -> (
	^Pixbuf,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_new_from_file_at_size_c(filename, width, height, &err)
	return res, err
}
pixbuf_new_from_file_at_size :: proc {
	pixbuf_new_from_file_at_size_c,
	pixbuf_new_from_file_at_size_err,
}
pixbuf_new_from_inline_slice :: proc(
	data: []u8,
	copy_pixels: b32,
	error_: ^^glib.Error,
) -> ^Pixbuf {
	return pixbuf_new_from_inline_c(c.int(len(data)), raw_data(data), copy_pixels, error_)
}
pixbuf_new_from_inline_err :: proc(
	data_length: c.int,
	data: [^]u8,
	copy_pixels: b32,
) -> (
	^Pixbuf,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_new_from_inline_c(data_length, data, copy_pixels, &err)
	return res, err
}
pixbuf_new_from_inline :: proc {
	pixbuf_new_from_inline_c,
	pixbuf_new_from_inline_slice,
	pixbuf_new_from_inline_err,
}
pixbuf_new_from_resource_err :: proc(resource_path: cstring) -> (^Pixbuf, ^glib.Error) {
	err: ^glib.Error
	res := pixbuf_new_from_resource_c(resource_path, &err)
	return res, err
}
pixbuf_new_from_resource :: proc {
	pixbuf_new_from_resource_c,
	pixbuf_new_from_resource_err,
}
pixbuf_new_from_resource_at_scale_err :: proc(
	resource_path: cstring,
	width: c.int,
	height: c.int,
	preserve_aspect_ratio: b32,
) -> (
	^Pixbuf,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_new_from_resource_at_scale_c(
		resource_path,
		width,
		height,
		preserve_aspect_ratio,
		&err,
	)
	return res, err
}
pixbuf_new_from_resource_at_scale :: proc {
	pixbuf_new_from_resource_at_scale_c,
	pixbuf_new_from_resource_at_scale_err,
}
pixbuf_new_from_stream_err :: proc(
	stream: ^gio.InputStream,
	cancellable: ^gio.Cancellable,
) -> (
	^Pixbuf,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_new_from_stream_c(stream, cancellable, &err)
	return res, err
}
pixbuf_new_from_stream :: proc {
	pixbuf_new_from_stream_c,
	pixbuf_new_from_stream_err,
}
pixbuf_new_from_stream_at_scale_err :: proc(
	stream: ^gio.InputStream,
	width: c.int,
	height: c.int,
	preserve_aspect_ratio: b32,
	cancellable: ^gio.Cancellable,
) -> (
	^Pixbuf,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_new_from_stream_at_scale_c(
		stream,
		width,
		height,
		preserve_aspect_ratio,
		cancellable,
		&err,
	)
	return res, err
}
pixbuf_new_from_stream_at_scale :: proc {
	pixbuf_new_from_stream_at_scale_c,
	pixbuf_new_from_stream_at_scale_err,
}
pixbuf_new_from_stream_finish_err :: proc(
	async_result: ^gio.AsyncResult,
) -> (
	^Pixbuf,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_new_from_stream_finish_c(async_result, &err)
	return res, err
}
pixbuf_new_from_stream_finish :: proc {
	pixbuf_new_from_stream_finish_c,
	pixbuf_new_from_stream_finish_err,
}
pixbuf_new_from_xpm_data_strings :: proc(
	data: []string,
	allocator := context.allocator,
) -> ^Pixbuf {
	_cv_0 := glib.cstrv(data, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	return pixbuf_new_from_xpm_data_c(_cv_0)
}
pixbuf_new_from_xpm_data :: proc {
	pixbuf_new_from_xpm_data_c,
	pixbuf_new_from_xpm_data_strings,
}
pixbuf_get_pixels_with_length_out_slice :: proc(pixbuf: ^Pixbuf) -> []u8 {
	out_len: c.uint
	ptr := pixbuf_get_pixels_with_length_c(pixbuf, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
pixbuf_get_pixels_with_length :: proc {
	pixbuf_get_pixels_with_length_c,
	pixbuf_get_pixels_with_length_out_slice,
}
pixbuf_save_to_bufferv_strings :: proc(
	pixbuf: ^Pixbuf,
	buffer: ^[^]u8,
	buffer_size: ^c.size_t,
	type_: cstring,
	option_keys: []string,
	option_values: []string,
	error_: ^^glib.Error,
	allocator := context.allocator,
) -> b32 {
	_cv_3 := glib.cstrv(option_keys, allocator)
	defer glib.cstrv_free(_cv_3, allocator)
	_cv_4 := glib.cstrv(option_values, allocator)
	defer glib.cstrv_free(_cv_4, allocator)
	return pixbuf_save_to_bufferv_c(pixbuf, buffer, buffer_size, type_, _cv_3, _cv_4, error_)
}
pixbuf_save_to_bufferv_err :: proc(
	pixbuf: ^Pixbuf,
	buffer: ^[^]u8,
	buffer_size: ^c.size_t,
	type_: cstring,
	option_keys: [^]cstring,
	option_values: [^]cstring,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_save_to_bufferv_c(
		pixbuf,
		buffer,
		buffer_size,
		type_,
		option_keys,
		option_values,
		&err,
	)
	return res, err
}
pixbuf_save_to_bufferv :: proc {
	pixbuf_save_to_bufferv_c,
	pixbuf_save_to_bufferv_strings,
	pixbuf_save_to_bufferv_err,
}
pixbuf_save_to_callbackv_strings :: proc(
	pixbuf: ^Pixbuf,
	save_func: PixbufSaveFunc,
	user_data: rawptr,
	type_: cstring,
	option_keys: []string,
	option_values: []string,
	error_: ^^glib.Error,
	allocator := context.allocator,
) -> b32 {
	_cv_3 := glib.cstrv(option_keys, allocator)
	defer glib.cstrv_free(_cv_3, allocator)
	_cv_4 := glib.cstrv(option_values, allocator)
	defer glib.cstrv_free(_cv_4, allocator)
	return pixbuf_save_to_callbackv_c(pixbuf, save_func, user_data, type_, _cv_3, _cv_4, error_)
}
pixbuf_save_to_callbackv_err :: proc(
	pixbuf: ^Pixbuf,
	save_func: PixbufSaveFunc,
	user_data: rawptr,
	type_: cstring,
	option_keys: [^]cstring,
	option_values: [^]cstring,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_save_to_callbackv_c(
		pixbuf,
		save_func,
		user_data,
		type_,
		option_keys,
		option_values,
		&err,
	)
	return res, err
}
pixbuf_save_to_callbackv :: proc {
	pixbuf_save_to_callbackv_c,
	pixbuf_save_to_callbackv_strings,
	pixbuf_save_to_callbackv_err,
}
pixbuf_save_to_streamv_strings :: proc(
	pixbuf: ^Pixbuf,
	stream: ^gio.OutputStream,
	type_: cstring,
	option_keys: []string,
	option_values: []string,
	cancellable: ^gio.Cancellable,
	error_: ^^glib.Error,
	allocator := context.allocator,
) -> b32 {
	_cv_2 := glib.cstrv(option_keys, allocator)
	defer glib.cstrv_free(_cv_2, allocator)
	_cv_3 := glib.cstrv(option_values, allocator)
	defer glib.cstrv_free(_cv_3, allocator)
	return pixbuf_save_to_streamv_c(pixbuf, stream, type_, _cv_2, _cv_3, cancellable, error_)
}
pixbuf_save_to_streamv_err :: proc(
	pixbuf: ^Pixbuf,
	stream: ^gio.OutputStream,
	type_: cstring,
	option_keys: [^]cstring,
	option_values: [^]cstring,
	cancellable: ^gio.Cancellable,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_save_to_streamv_c(
		pixbuf,
		stream,
		type_,
		option_keys,
		option_values,
		cancellable,
		&err,
	)
	return res, err
}
pixbuf_save_to_streamv :: proc {
	pixbuf_save_to_streamv_c,
	pixbuf_save_to_streamv_strings,
	pixbuf_save_to_streamv_err,
}
pixbuf_save_to_streamv_async_strings :: proc(
	pixbuf: ^Pixbuf,
	stream: ^gio.OutputStream,
	type_: cstring,
	option_keys: []string,
	option_values: []string,
	cancellable: ^gio.Cancellable,
	callback: gio.AsyncReadyCallback,
	user_data: rawptr,
	allocator := context.allocator,
) {
	_cv_2 := glib.cstrv(option_keys, allocator)
	defer glib.cstrv_free(_cv_2, allocator)
	_cv_3 := glib.cstrv(option_values, allocator)
	defer glib.cstrv_free(_cv_3, allocator)
	pixbuf_save_to_streamv_async_c(
		pixbuf,
		stream,
		type_,
		_cv_2,
		_cv_3,
		cancellable,
		callback,
		user_data,
	)
}
pixbuf_save_to_streamv_async :: proc {
	pixbuf_save_to_streamv_async_c,
	pixbuf_save_to_streamv_async_strings,
}
pixbuf_savev_strings :: proc(
	pixbuf: ^Pixbuf,
	filename: cstring,
	type_: cstring,
	option_keys: []string,
	option_values: []string,
	error_: ^^glib.Error,
	allocator := context.allocator,
) -> b32 {
	_cv_2 := glib.cstrv(option_keys, allocator)
	defer glib.cstrv_free(_cv_2, allocator)
	_cv_3 := glib.cstrv(option_values, allocator)
	defer glib.cstrv_free(_cv_3, allocator)
	return pixbuf_savev_c(pixbuf, filename, type_, _cv_2, _cv_3, error_)
}
pixbuf_savev_err :: proc(
	pixbuf: ^Pixbuf,
	filename: cstring,
	type_: cstring,
	option_keys: [^]cstring,
	option_values: [^]cstring,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_savev_c(pixbuf, filename, type_, option_keys, option_values, &err)
	return res, err
}
pixbuf_savev :: proc {
	pixbuf_savev_c,
	pixbuf_savev_strings,
	pixbuf_savev_err,
}
pixbuf_get_file_info_vals :: proc(filename: cstring) -> (^PixbufFormat, c.int, c.int) {
	out_width: c.int
	out_height: c.int
	res := pixbuf_get_file_info_c(filename, &out_width, &out_height)
	return res, out_width, out_height
}
pixbuf_get_file_info :: proc {
	pixbuf_get_file_info_c,
	pixbuf_get_file_info_vals,
}
pixbuf_get_file_info_finish_err :: proc(
	async_result: ^gio.AsyncResult,
	width: ^c.int,
	height: ^c.int,
) -> (
	^PixbufFormat,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_get_file_info_finish_c(async_result, width, height, &err)
	return res, err
}
pixbuf_get_file_info_finish :: proc {
	pixbuf_get_file_info_finish_c,
	pixbuf_get_file_info_finish_err,
}
pixbuf_init_modules_err :: proc(path: cstring) -> (b32, ^glib.Error) {
	err: ^glib.Error
	res := pixbuf_init_modules_c(path, &err)
	return res, err
}
pixbuf_init_modules :: proc {
	pixbuf_init_modules_c,
	pixbuf_init_modules_err,
}
pixbuf_save_to_stream_finish_err :: proc(async_result: ^gio.AsyncResult) -> (b32, ^glib.Error) {
	err: ^glib.Error
	res := pixbuf_save_to_stream_finish_c(async_result, &err)
	return res, err
}
pixbuf_save_to_stream_finish :: proc {
	pixbuf_save_to_stream_finish_c,
	pixbuf_save_to_stream_finish_err,
}
pixbuf_animation_new_from_file_err :: proc(filename: cstring) -> (^PixbufAnimation, ^glib.Error) {
	err: ^glib.Error
	res := pixbuf_animation_new_from_file_c(filename, &err)
	return res, err
}
pixbuf_animation_new_from_file :: proc {
	pixbuf_animation_new_from_file_c,
	pixbuf_animation_new_from_file_err,
}
pixbuf_animation_new_from_resource_err :: proc(
	resource_path: cstring,
) -> (
	^PixbufAnimation,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_animation_new_from_resource_c(resource_path, &err)
	return res, err
}
pixbuf_animation_new_from_resource :: proc {
	pixbuf_animation_new_from_resource_c,
	pixbuf_animation_new_from_resource_err,
}
pixbuf_animation_new_from_stream_err :: proc(
	stream: ^gio.InputStream,
	cancellable: ^gio.Cancellable,
) -> (
	^PixbufAnimation,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_animation_new_from_stream_c(stream, cancellable, &err)
	return res, err
}
pixbuf_animation_new_from_stream :: proc {
	pixbuf_animation_new_from_stream_c,
	pixbuf_animation_new_from_stream_err,
}
pixbuf_animation_new_from_stream_finish_err :: proc(
	async_result: ^gio.AsyncResult,
) -> (
	^PixbufAnimation,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_animation_new_from_stream_finish_c(async_result, &err)
	return res, err
}
pixbuf_animation_new_from_stream_finish :: proc {
	pixbuf_animation_new_from_stream_finish_c,
	pixbuf_animation_new_from_stream_finish_err,
}
pixbuf_loader_new_with_mime_type_err :: proc(mime_type: cstring) -> (^PixbufLoader, ^glib.Error) {
	err: ^glib.Error
	res := pixbuf_loader_new_with_mime_type_c(mime_type, &err)
	return res, err
}
pixbuf_loader_new_with_mime_type :: proc {
	pixbuf_loader_new_with_mime_type_c,
	pixbuf_loader_new_with_mime_type_err,
}
pixbuf_loader_new_with_type_err :: proc(image_type: cstring) -> (^PixbufLoader, ^glib.Error) {
	err: ^glib.Error
	res := pixbuf_loader_new_with_type_c(image_type, &err)
	return res, err
}
pixbuf_loader_new_with_type :: proc {
	pixbuf_loader_new_with_type_c,
	pixbuf_loader_new_with_type_err,
}
pixbuf_loader_close_err :: proc(loader: ^PixbufLoader) -> (b32, ^glib.Error) {
	err: ^glib.Error
	res := pixbuf_loader_close_c(loader, &err)
	return res, err
}
pixbuf_loader_close :: proc {
	pixbuf_loader_close_c,
	pixbuf_loader_close_err,
}
pixbuf_loader_write_slice :: proc(loader: ^PixbufLoader, buf: []u8, error_: ^^glib.Error) -> b32 {
	return pixbuf_loader_write_c(loader, raw_data(buf), c.size_t(len(buf)), error_)
}
pixbuf_loader_write_err :: proc(
	loader: ^PixbufLoader,
	buf: [^]u8,
	count: c.size_t,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_loader_write_c(loader, buf, count, &err)
	return res, err
}
pixbuf_loader_write :: proc {
	pixbuf_loader_write_c,
	pixbuf_loader_write_slice,
	pixbuf_loader_write_err,
}
pixbuf_loader_write_bytes_err :: proc(
	loader: ^PixbufLoader,
	buffer: ^glib.Bytes,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := pixbuf_loader_write_bytes_c(loader, buffer, &err)
	return res, err
}
pixbuf_loader_write_bytes :: proc {
	pixbuf_loader_write_bytes_c,
	pixbuf_loader_write_bytes_err,
}

SIGNAL_PIXBUFLOADER_AREA_PREPARED :: "area-prepared"
PixbufLoaderAreaPreparedCallback :: #type proc "c" (self: ^PixbufLoader, user_data: rawptr)
pixbuf_loader_on_area_prepared :: #force_inline proc "c" (
	instance: ^PixbufLoader,
	c_handler: PixbufLoaderAreaPreparedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_PIXBUFLOADER_AREA_PREPARED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_PIXBUFLOADER_AREA_UPDATED :: "area-updated"
PixbufLoaderAreaUpdatedCallback :: #type proc "c" (
	self: ^PixbufLoader,
	x: c.int,
	y: c.int,
	width: c.int,
	height: c.int,
	user_data: rawptr,
)
pixbuf_loader_on_area_updated :: #force_inline proc "c" (
	instance: ^PixbufLoader,
	c_handler: PixbufLoaderAreaUpdatedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_PIXBUFLOADER_AREA_UPDATED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_PIXBUFLOADER_CLOSED :: "closed"
PixbufLoaderClosedCallback :: #type proc "c" (self: ^PixbufLoader, user_data: rawptr)
pixbuf_loader_on_closed :: #force_inline proc "c" (
	instance: ^PixbufLoader,
	c_handler: PixbufLoaderClosedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_PIXBUFLOADER_CLOSED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_PIXBUFLOADER_SIZE_PREPARED :: "size-prepared"
PixbufLoaderSizePreparedCallback :: #type proc "c" (
	self: ^PixbufLoader,
	width: c.int,
	height: c.int,
	user_data: rawptr,
)
pixbuf_loader_on_size_prepared :: #force_inline proc "c" (
	instance: ^PixbufLoader,
	c_handler: PixbufLoaderSizePreparedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_PIXBUFLOADER_SIZE_PREPARED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
PROP_PIXBUF_BITS_PER_SAMPLE :: "bits-per-sample"
PROP_PIXBUF_COLORSPACE :: "colorspace"
PROP_PIXBUF_HAS_ALPHA :: "has-alpha"
PROP_PIXBUF_HEIGHT :: "height"
PROP_PIXBUF_N_CHANNELS :: "n-channels"
PROP_PIXBUF_PIXEL_BYTES :: "pixel-bytes"
PROP_PIXBUF_PIXELS :: "pixels"
PROP_PIXBUF_ROWSTRIDE :: "rowstride"
PROP_PIXBUF_WIDTH :: "width"
PROP_PIXBUFSIMPLEANIM_LOOP :: "loop"
as_pixbuf :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Pixbuf {return gobject.type_cast(Pixbuf, instance, pixbuf_get_type)}
as_pixbuf_animation :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PixbufAnimation {return gobject.type_cast(
		PixbufAnimation,
		instance,
		pixbuf_animation_get_type,
	)}
as_pixbuf_animation_iter :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PixbufAnimationIter {return gobject.type_cast(
		PixbufAnimationIter,
		instance,
		pixbuf_animation_iter_get_type,
	)}
as_pixbuf_loader :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PixbufLoader {return gobject.type_cast(PixbufLoader, instance, pixbuf_loader_get_type)}
as_pixbuf_non_anim :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PixbufNonAnim {return gobject.type_cast(PixbufNonAnim, instance, pixbuf_non_anim_get_type)}
as_pixbuf_simple_anim :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PixbufSimpleAnim {return gobject.type_cast(
		PixbufSimpleAnim,
		instance,
		pixbuf_simple_anim_get_type,
	)}
as_pixbuf_simple_anim_iter :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PixbufSimpleAnimIter {return gobject.type_cast(
		PixbufSimpleAnimIter,
		instance,
		pixbuf_simple_anim_iter_get_type,
	)}
