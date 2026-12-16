package gdk

import cairo "../cairo"
import gdkpixbuf "../gdkpixbuf"
import gio "../gio"
import glib "../glib"
import gobject "../gobject"
import pango "../pango"
import "core:c"

// Defines how device axes are interpreted by GTK.
//
// Note that the X and Y axes are not really needed; pointer devices
// report their location via the x/y members of events regardless. Whether
// X and Y are present as axes depends on the GDK backend.
AxisUse :: enum c.int {
	// the axis is ignored.
	IGNORE   = 0,
	// the axis is used as the x axis.
	X        = 1,
	// the axis is used as the y axis.
	Y        = 2,
	// the axis is used as the scroll x delta
	DELTA_X  = 3,
	// the axis is used as the scroll y delta
	DELTA_Y  = 4,
	// the axis is used for pressure information.
	PRESSURE = 5,
	// the axis is used for x tilt information.
	XTILT    = 6,
	// the axis is used for y tilt information.
	YTILT    = 7,
	// the axis is used for wheel information.
	WHEEL    = 8,
	// the axis is used for pen/tablet distance information
	DISTANCE = 9,
	// the axis is used for pen rotation information
	ROTATION = 10,
	// the axis is used for pen slider information
	SLIDER   = 11,
	// a constant equal to the numerically highest axis value.
	LAST     = 12,
}

// The values of this enumeration describe whether image data uses
// the full range of 8-bit values.
//
// In digital broadcasting, it is common to reserve the lowest and
// highest values. Typically the allowed values for the narrow range
// are 16-235 for Y and 16-240 for u,v (when dealing with YUV data).
CicpRange :: enum c.int {
	// The values use the range of 16-235 (for Y) and 16-240 for u and v.
	NARROW = 0,
	// The values use the full range.
	FULL   = 1,
}

// Enumerates the color channels of RGBA values as used in
// `GdkColor` and OpenGL/Vulkan shaders.
//
// Note that this is not the order of pixel values in Cairo
// and `GdkMemoryFormat` can have many different orders.
ColorChannel :: enum c.int {
	// The red color channel, aka 0
	RED   = 0,
	// The green color channel, aka 1
	GREEN = 1,
	// The blue color channel, aka 2
	BLUE  = 2,
	// The alpha color channel, aka 3
	ALPHA = 3,
}

// Specifies the crossing mode for enter and leave events.
CrossingMode :: enum c.int {
	// crossing because of pointer motion.
	NORMAL        = 0,
	// crossing because a grab is activated.
	GRAB          = 1,
	// crossing because a grab is deactivated.
	UNGRAB        = 2,
	// crossing because a GTK grab is activated.
	GTK_GRAB      = 3,
	// crossing because a GTK grab is deactivated.
	GTK_UNGRAB    = 4,
	// crossing because a GTK widget changed
	//   state (e.g. sensitivity).
	STATE_CHANGED = 5,
	// crossing because a touch sequence has begun,
	//   this event is synthetic as the pointer might have not left the surface.
	TOUCH_BEGIN   = 6,
	// crossing because a touch sequence has ended,
	//   this event is synthetic as the pointer might have not left the surface.
	TOUCH_END     = 7,
	// crossing because of a device switch (i.e.
	//   a mouse taking control of the pointer after a touch device), this event
	//   is synthetic as the pointer didn’t leave the surface.
	DEVICE_SWITCH = 8,
}

// A pad feature.
DevicePadFeature :: enum c.int {
	// a button
	BUTTON = 0,
	// a ring-shaped interactive area
	RING   = 1,
	// a straight interactive area
	STRIP  = 2,
}

// Indicates the specific type of tool being used being a tablet. Such as an
// airbrush, pencil, etc.
DeviceToolType :: enum c.int {
	// Tool is of an unknown type.
	UNKNOWN  = 0,
	// Tool is a standard tablet stylus.
	PEN      = 1,
	// Tool is standard tablet eraser.
	ERASER   = 2,
	// Tool is a brush stylus.
	BRUSH    = 3,
	// Tool is a pencil stylus.
	PENCIL   = 4,
	// Tool is an airbrush stylus.
	AIRBRUSH = 5,
	// Tool is a mouse.
	MOUSE    = 6,
	// Tool is a lens cursor.
	LENS     = 7,
}

// Error enumeration for `GdkDmabufTexture`.
DmabufError :: enum c.int {
	// Dmabuf support is not available, because the OS
	//   is not Linux, or it was explicitly disabled at compile- or runtime
	NOT_AVAILABLE      = 0,
	// The requested format is not supported
	UNSUPPORTED_FORMAT = 1,
	// GTK failed to create the resource for other
	//   reasons
	CREATION_FAILED    = 2,
}

// Used in `GdkDrag` to the reason of a cancelled DND operation.
DragCancelReason :: enum c.int {
	// There is no suitable drop target.
	NO_TARGET      = 0,
	// Drag cancelled by the user
	USER_CANCELLED = 1,
	// Unspecified error.
	ERROR          = 2,
}

// Specifies the type of the event.
EventType :: enum c.int {
	// the window manager has requested that the toplevel surface be
	//   hidden or destroyed, usually when the user clicks on a special icon in the
	//   title bar.
	DELETE             = 0,
	// the pointer (usually a mouse) has moved.
	MOTION_NOTIFY      = 1,
	// a mouse button has been pressed.
	BUTTON_PRESS       = 2,
	// a mouse button has been released.
	BUTTON_RELEASE     = 3,
	// a key has been pressed.
	KEY_PRESS          = 4,
	// a key has been released.
	KEY_RELEASE        = 5,
	// the pointer has entered the surface.
	ENTER_NOTIFY       = 6,
	// the pointer has left the surface.
	LEAVE_NOTIFY       = 7,
	// the keyboard focus has entered or left the surface.
	FOCUS_CHANGE       = 8,
	// an input device has moved into contact with a sensing
	//   surface (e.g. a touchscreen or graphics tablet).
	PROXIMITY_IN       = 9,
	// an input device has moved out of contact with a sensing
	//   surface.
	PROXIMITY_OUT      = 10,
	// the mouse has entered the surface while a drag is in progress.
	DRAG_ENTER         = 11,
	// the mouse has left the surface while a drag is in progress.
	DRAG_LEAVE         = 12,
	// the mouse has moved in the surface while a drag is in
	//   progress.
	DRAG_MOTION        = 13,
	// a drop operation onto the surface has started.
	DROP_START         = 14,
	// the scroll wheel was turned
	SCROLL             = 15,
	// a pointer or keyboard grab was broken.
	GRAB_BROKEN        = 16,
	// A new touch event sequence has just started.
	TOUCH_BEGIN        = 17,
	// A touch event sequence has been updated.
	TOUCH_UPDATE       = 18,
	// A touch event sequence has finished.
	TOUCH_END          = 19,
	// A touch event sequence has been canceled.
	TOUCH_CANCEL       = 20,
	// A touchpad swipe gesture event, the current state
	//   is determined by its phase field.
	TOUCHPAD_SWIPE     = 21,
	// A touchpad pinch gesture event, the current state
	//   is determined by its phase field.
	TOUCHPAD_PINCH     = 22,
	// A tablet pad button press event.
	PAD_BUTTON_PRESS   = 23,
	// A tablet pad button release event.
	PAD_BUTTON_RELEASE = 24,
	// A tablet pad axis event from a "ring".
	PAD_RING           = 25,
	// A tablet pad axis event from a "strip".
	PAD_STRIP          = 26,
	// A tablet pad group mode change.
	PAD_GROUP_MODE     = 27,
	// A touchpad hold gesture event, the current state is determined by its phase
	// field.
	TOUCHPAD_HOLD      = 28,
	// A tablet pad axis event from a "dial".
	PAD_DIAL           = 29,
	// marks the end of the GdkEventType enumeration.
	EVENT_LAST         = 30,
}

// An enumeration describing the process of rendering a frame.
// Rendering a frame starts with the frame clock cycle and then follows
// the rendered frame (if there was one) through the display server
// until it appears on screen.
//
// It is relevant in particular for [struct@Gdk.FrameTimings] which
// may still be waiting for values to be filled in.
FrameResult :: enum c.int {
	// The frame is currently being prepared and rendered by GTK.
	// This is the initial state.
	PREPARING   = 0,
	// GTK has determined that nothing needs to be rendered because
	// there are no visual changes. No rendering will be submitted to
	// the display server and because of that no information will
	// be forthcoming from the display server.
	//
	// The frame is complete.
	SKIPPED     = 1,
	// GTK has determined that nothing needs to be rendered because
	// there are no visual changes. This information has been submitted
	// to the display server. The presentation time has been updated to
	// reflect when this frame would have been displayed.
	//
	// The frame is complete.
	EMPTY       = 2,
	// A frame has been drawn and submitted to the display server, but
	// the display server will not provide any further feedback about when
	// or how the frame is going to be displayed.
	//
	// The frame is complete.
	SUBMITTED   = 3,
	// The frame has been drawn and submitted to the display server, but the
	// display server has not yet replied what is going to happen with the
	// rendered image.
	OUTSTANDING = 4,
	// The frame has been drawn and submitted to the display server, but the
	// display server has not displayed it. No presentation time will be available.
	//
	// The frame is complete.
	DISCARDED   = 5,
	// The frame has been drawn and submitted to the display server, and the
	// display server has rendered it and displayed the result. The presentation
	// time is accurately reflecting when that happened.
	//
	// The frame is complete.
	PRESENTED   = 6,
}

// Indicates which monitor a surface should span over when in fullscreen mode.
FullscreenMode :: enum c.int {
	// Fullscreen on current monitor only.
	CURRENT_MONITOR = 0,
	// Span across all monitors when fullscreen.
	ALL_MONITORS    = 1,
}

// Error enumeration for `GdkGLContext`.
GLError :: enum c.int {
	// OpenGL support is not available
	NOT_AVAILABLE       = 0,
	// The requested visual format is not supported
	UNSUPPORTED_FORMAT  = 1,
	// The requested profile is not supported
	UNSUPPORTED_PROFILE = 2,
	// The shader compilation failed
	COMPILATION_FAILED  = 3,
	// The shader linking failed
	LINK_FAILED         = 4,
}

// Defines the reference point of a surface and is used in `GdkPopupLayout`.
Gravity :: enum c.int {
	// the reference point is at the top left corner.
	NORTH_WEST = 1,
	// the reference point is in the middle of the top edge.
	NORTH      = 2,
	// the reference point is at the top right corner.
	NORTH_EAST = 3,
	// the reference point is at the middle of the left edge.
	WEST       = 4,
	// the reference point is at the center of the surface.
	CENTER     = 5,
	// the reference point is at the middle of the right edge.
	EAST       = 6,
	// the reference point is at the lower left corner.
	SOUTH_WEST = 7,
	// the reference point is at the middle of the lower edge.
	SOUTH      = 8,
	// the reference point is at the lower right corner.
	SOUTH_EAST = 9,
	// the reference point is at the top left corner of the
	//  surface itself, ignoring window manager decorations.
	STATIC     = 10,
}

// An enumeration describing the type of an input device in general terms.
InputSource :: enum c.int {
	// the device is a mouse. (This will be reported for the core
	//   pointer, even if it is something else, such as a trackball.)
	MOUSE       = 0,
	// the device is a stylus of a graphics tablet or similar device.
	PEN         = 1,
	// the device is a keyboard.
	KEYBOARD    = 2,
	// the device is a direct-input touch device, such
	//   as a touchscreen or tablet
	TOUCHSCREEN = 3,
	// the device is an indirect touch device, such
	//   as a touchpad
	TOUCHPAD    = 4,
	// the device is a trackpoint
	TRACKPOINT  = 5,
	// the device is a "pad", a collection of buttons,
	//   rings and strips found in drawing tablets
	TABLET_PAD  = 6,
}

// Describes how well an event matches a given keyval and modifiers.
//
// `GdkKeyMatch` values are returned by [method@Gdk.KeyEvent.matches].
KeyMatch :: enum c.int {
	// The key event does not match
	NONE    = 0,
	// The key event matches if keyboard state
	//   (specifically, the currently active group) is ignored
	PARTIAL = 1,
	// The key event matches
	EXACT   = 2,
}

// Describes formats that image data can have in memory.
//
// It describes formats by listing the contents of the memory passed to it.
// So `GDK_MEMORY_A8R8G8B8` will be 1 byte (8 bits) of alpha, followed by a
// byte each of red, green and blue. It is not endian-dependent, so
// `CAIRO_FORMAT_ARGB32` is represented by different `GdkMemoryFormats`
// on architectures with different endiannesses.
//
// # A note on naming
//
// The format names are roughly modelled after
// [VkFormat](https://www.khronos.org/registry/vulkan/specs/1.0/html/vkspec.html#VkFormat).
// A name follows `GDK_MEMORY_<CHANNELS>_<DATA_TYPE>_<SUBSAMPLING> <PREMULTIPLIED>`
// where CHANNELS describe how the RGBA channels are layed out in memory, with an
// X denoting padding. DATA_TYPE is unsigned normalized integer if not present, or
// otherwise FLOAT. The optional SUBSAMPLING defines the subsampling method used.
// The optional ENDIAN term describes the endianness if it is not
// host-endian. Finally, an optional PREMULTIPLIED term indicates that the color
// channels are premultiplied with the alpha value, if it is omitted, the data is
// not premultiplied or there is no alpha channel.
//
// The CHANNELS are given as a list of planes seperated by underscores where
// each plane is split into multiple elements describing one or more bytes of memory.
// Each element is given as the list of channels folowed by the amount of bits taken
// up.
//
// So the fictional format `RGB565_A8_PREMULTIPLIED` would describe a format with 2
// planes where the first plane is an unsigned 16 bit integer containing the RGB
// channels with 5, 6, and 5 bits respectively while the 2nd plane contains the
// alpha channel as an unisnged 8bit integer.
MemoryFormat :: enum c.int {
	// 4 bytes; for blue, green, red, alpha.
	//   The color values are premultiplied with the alpha value.
	B8G8R8A8_PREMULTIPLIED           = 0,
	// 4 bytes; for alpha, red, green, blue.
	//   The color values are premultiplied with the alpha value.
	A8R8G8B8_PREMULTIPLIED           = 1,
	// 4 bytes; for red, green, blue, alpha
	//   The color values are premultiplied with the alpha value.
	R8G8B8A8_PREMULTIPLIED           = 2,
	// 4 bytes; for blue, green, red, alpha.
	B8G8R8A8                         = 3,
	// 4 bytes; for alpha, red, green, blue.
	A8R8G8B8                         = 4,
	// 4 bytes; for red, green, blue, alpha.
	R8G8B8A8                         = 5,
	// 4 bytes; for alpha, blue, green, red.
	A8B8G8R8                         = 6,
	// 3 bytes; for red, green, blue. The data is opaque.
	R8G8B8                           = 7,
	// 3 bytes; for blue, green, red. The data is opaque.
	B8G8R8                           = 8,
	// 3 guint16 values; for red, green, blue.
	R16G16B16                        = 9,
	// 4 guint16 values; for red, green, blue, alpha. The color values are
	// premultiplied with the alpha value.
	R16G16B16A16_PREMULTIPLIED       = 10,
	// 4 guint16 values; for red, green, blue, alpha.
	R16G16B16A16                     = 11,
	// 3 half-float values; for red, green, blue. The data is opaque.
	R16G16B16_FLOAT                  = 12,
	// 4 half-float values; for red, green, blue and alpha. The color values are
	// premultiplied with the alpha value.
	R16G16B16A16_FLOAT_PREMULTIPLIED = 13,
	// 4 half-float values; for red, green, blue and alpha.
	R16G16B16A16_FLOAT               = 14,
	// 3 float values; for red, green, blue.
	R32G32B32_FLOAT                  = 15,
	// 4 float values; for red, green, blue and alpha. The color values are
	// premultiplied with the alpha value.
	R32G32B32A32_FLOAT_PREMULTIPLIED = 16,
	// 4 float values; for red, green, blue and alpha.
	R32G32B32A32_FLOAT               = 17,
	// 2 bytes; for grayscale, alpha. The color values are premultiplied with the
	// alpha value.
	G8A8_PREMULTIPLIED               = 18,
	// 2 bytes; for grayscale, alpha.
	G8A8                             = 19,
	// One byte; for grayscale. The data is opaque.
	G8                               = 20,
	// 2 guint16 values; for grayscale, alpha. The color values are premultiplied
	// with the alpha value.
	G16A16_PREMULTIPLIED             = 21,
	// 2 guint16 values; for grayscale, alpha.
	G16A16                           = 22,
	// One guint16 value; for grayscale. The data is opaque.
	G16                              = 23,
	// One byte; for alpha.
	A8                               = 24,
	// One guint16 value; for alpha.
	A16                              = 25,
	// One half-float value; for alpha.
	A16_FLOAT                        = 26,
	// One float value; for alpha.
	A32_FLOAT                        = 27,
	// 4 bytes; for alpha, blue, green, red, The color values are premultiplied with
	// the alpha value.
	A8B8G8R8_PREMULTIPLIED           = 28,
	// 4 bytes; for blue, green, red, unused.
	B8G8R8X8                         = 29,
	// 4 bytes; for unused, red, green, blue.
	X8R8G8B8                         = 30,
	// 4 bytes; for red, green, blue, unused.
	R8G8B8X8                         = 31,
	// 4 bytes; for unused, blue, green, red.
	X8B8G8R8                         = 32,
	// Multiplane format with 2 planes.
	//
	// The first plane contains the first channel, usually containing
	// luma values.
	// The second plane with interleaved chroma values, Cb followed by Cr.
	// Subsampled in both the X and Y direction.
	//
	// Commonly known by the fourcc "NV12".
	G8_B8R8_420                      = 33,
	// Multiplane format with 2 planes.
	//
	// The first plane contains the first channel, usually containing
	// luma values.
	// The second plane with interleaved chroma values, Cr followed by Cb.
	// Subsampled in both the X and Y direction.
	//
	// Commonly known by the fourcc "NV21".
	G8_R8B8_420                      = 34,
	// Multiplane format with 2 planes.
	//
	// The first plane contains the first channel, usually containing
	// luma values.
	// The second plane with interleaved chroma values, Cb followed by Cr.
	// Subsampled in the X direction.
	//
	// Commonly known by the fourcc "NV16".
	G8_B8R8_422                      = 35,
	// Multiplane format with 2 planes.
	//
	// The first plane contains the first channel, usually containing
	// luma values.
	// The second plane with interleaved chroma values, Cr followed by Cb.
	// Subsampled in the X direction.
	//
	// Commonly known by the fourcc "NV61".
	G8_R8B8_422                      = 36,
	// Multiplane format with 2 planes.
	//
	// The first plane contains the first channel, usually containing
	// luma values.
	// The second plane with interleaved chroma values, Cb followed by Cr.
	// This format is not subsampled.
	//
	// Commonly known by the fourcc "NV24".
	G8_B8R8_444                      = 37,
	// Multiplane format with 2 planes.
	//
	// The first plane contains the first channel, usually containing
	// luma values.
	// The second plane with interleaved chroma values, Cr followed by Cb.
	// This format is not subsampled.
	//
	// Commonly known by the fourcc "NV42".
	G8_R8B8_444                      = 38,
	// Multiplane format with 2 planes.
	//
	// Each channel is a 16 bit integer, but only the highest 10 bits are used.
	//
	// The first plane contains the first channel, usually containing
	// luma values.
	// The second plane with interleaved chroma values, Cr followed by Cb.
	// This format is not subsampled.
	//
	// Commonly known by the fourcc "P010".
	G10X6_B10X6R10X6_420             = 39,
	// Multiplane format with 2 planes.
	//
	// Each channel is a 16 bit integer, but only the highest 10 bits are used.
	//
	// The first plane contains the first channel, usually containing
	// luma values.
	// The second plane with interleaved chroma values, Cr followed by Cb.
	// This format is not subsampled.
	//
	// Commonly known by the fourcc "P012".
	G12X4_B12X4R12X4_420             = 40,
	// Multiplane format with 2 planes.
	//
	// Each channel is a 16 bit integer.
	//
	// The first plane contains the first channel, usually containing
	// luma values.
	// The second plane with interleaved chroma values, Cr followed by Cb.
	// This format is not subsampled.
	//
	// Commonly known by the fourcc "P016".
	G16_B16R16_420                   = 41,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 8 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel.
	// Subsampled in both the X and Y direction with 4:1 ratio. It is
	// mapped into the 3rd channel.
	//
	// The third plane usually contains the second chroma channel.
	// Subsampled in both the X and Y direction with 4:1 ratio. It is
	// mapped into the 1st channel.
	//
	// Commonly known by the fourcc "YUV410".
	G8_B8_R8_410                     = 42,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 8 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the second chroma chanel.
	// Subsampled in both the X and Y direction with 4:1 ratio. It is
	// mapped into the 1st channel.
	//
	// The third plane usually contains the first chroma channel.
	// Subsampled in both the X and Y direction with 4:1 ratio. It is
	// mapped into the 3rd channel.
	//
	// Commonly known by the fourcc "YVU410".
	G8_R8_B8_410                     = 43,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 8 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel.
	// Subsampled in the X direction with 4:1 ratio. It is
	// mapped into the 3rd channel.
	//
	// The third plane usually contains the second chroma channel.
	// Subsampled in the X direction with 4:1 ratio. It is
	// mapped into the 1st channel.
	//
	// Commonly known by the fourcc "YUV411".
	G8_B8_R8_411                     = 44,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 8 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the second chroma chanel.
	// Subsampled in the X direction with 4:1 ratio. It is
	// mapped into the 1st channel.
	//
	// The third plane usually contains the first chroma channel.
	// Subsampled in the X direction with 4:1 ratio. It is
	// mapped into the 3rd channel.
	//
	// Commonly known by the fourcc "YVU411".
	G8_R8_B8_411                     = 45,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 8 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel.
	// Subsampled in both the X and Y direction. It is mapped into the
	// 3rd channel.
	//
	// The third plane usually contains the second chroma channel.
	// Subsampled in both the X and Y direction. It is mapped into the
	// 1st channel.
	//
	// Commonly known by the fourcc "YUV420".
	G8_B8_R8_420                     = 46,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 8 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the second chroma chanel.
	// Subsampled in both the X and Y direction. It is mapped into the
	// 1st channel.
	//
	// The third plane usually contains the first chroma channel.
	// Subsampled in both the X and Y direction. It is mapped into the
	// 3rd channel.
	//
	// Commonly known by the fourcc "YVU420".
	G8_R8_B8_420                     = 47,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 8 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel.
	// Subsampled in the X direction. It is mapped into the 3rd channel.
	//
	// The third plane usually contains the second chroma channel.
	// Subsampled in the X direction. It is mapped into the 1st channel.
	//
	// Commonly known by the fourcc "YUV422".
	G8_B8_R8_422                     = 48,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 8 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the second chroma chanel.
	// Subsampled in the X direction. It is mapped into the 1st channel.
	//
	// The third plane usually contains the first chroma channel.
	// Subsampled in the X direction. It is mapped into the 3rd channel.
	//
	// Commonly known by the fourcc "YVU422".
	G8_R8_B8_422                     = 49,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 8 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel. It is
	// mapped into the 3rd channel.
	//
	// The third plane usually contains the second chroma channel. It is
	// mapped into the 1st channel.
	//
	// Commonly known by the fourcc "YUV444".
	G8_B8_R8_444                     = 50,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 8 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the second chroma chanel.
	// Subsampled in the X direction. It is mapped into the 1st channel.
	//
	// The third plane usually contains the first chroma channel.
	// Subsampled in the X direction. It is mapped into the 3rd channel.
	//
	// Commonly known by the fourcc "YVU444".
	G8_R8_B8_444                     = 51,
	// Packed format with subsampled channels.
	//
	// Each channel is a 8 bit integer. The red and blue/chroma channels
	// are subsampled and interleaved with the green/luma channel.
	//
	// Each block contains 2 pixels, so the width must be a multiple of
	// 2.
	//
	// Commonly known by the fourcc "YUYV".
	G8B8G8R8_422                     = 52,
	// Packed format with subsampled channels.
	//
	// Each channel is a 8 bit integer. The red and blue/chroma channels
	// are subsampled and interleaved with the green/luma channel.
	//
	// Each block contains 2 pixels, so the width must be a multiple of
	// 2.
	//
	// Commonly known by the fourcc "YVYU".
	G8R8G8B8_422                     = 53,
	// Packed format with subsampled channels.
	//
	// Each channel is a 8 bit integer. The red and blue/chroma channels
	// are subsampled and interleaved with the green/luma channel.
	//
	// Each block contains 2 pixels, so the width must be a multiple of
	// 2.
	//
	// Commonly known by the fourcc "VYUY".
	R8G8B8G8_422                     = 54,
	// Packed format with subsampled channels.
	//
	// Each channel is a 8 bit integer. The red and blue/chroma channels
	// are subsampled and interleaved with the green/luma channel.
	//
	// Each block contains 2 pixels, so the width must be a multiple of
	// 2.
	//
	// Commonly known by the fourcc "UYVY".
	B8G8R8G8_422                     = 55,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 16 bit integer.
	//
	// Only the 10 lower bits are used. The remaining ones must be set to 0 by the
	// producer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel.
	// Subsampled in both the X and Y direction. It is mapped into the
	// 3rd channel.
	//
	// The third plane usually contains the second chroma channel.
	// Subsampled in both the X and Y direction. It is mapped into the
	// 1st channel.
	//
	// Commonly known by the fourcc "S010".
	X6G10_X6B10_X6R10_420            = 56,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 16 bit integer.
	//
	// Only the 10 lower bits are used. The remaining ones must be set to 0 by the
	// producer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel.
	// Subsampled in the X direction. It is mapped into the 3rd channel.
	//
	// The third plane usually contains the second chroma channel.
	// Subsampled in the X direction. It is mapped into the 1st channel.
	//
	// Commonly known by the fourcc "S210".
	X6G10_X6B10_X6R10_422            = 57,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 16 bit integer.
	//
	// Only the 10 lower bits are used. The remaining ones must be set to 0 by the
	// producer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel. It is
	// mapped into the 3rd channel.
	//
	// The third plane usually contains the second chroma channel. It is
	// mapped into the 1st channel.
	//
	// Commonly known by the fourcc "S410".
	X6G10_X6B10_X6R10_444            = 58,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 16 bit integer.
	//
	// Only the 12 lower bits are used. The remaining ones must be set to 0 by the
	// producer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel.
	// Subsampled in both the X and Y direction. It is mapped into the
	// 3rd channel.
	//
	// The third plane usually contains the second chroma channel.
	// Subsampled in both the X and Y direction. It is mapped into the
	// 1st channel.
	//
	// Commonly known by the fourcc "S012".
	X4G12_X4B12_X4R12_420            = 59,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 16 bit integer.
	//
	// Only the 12 lower bits are used. The remaining ones must be set to 0 by the
	// producer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel.
	// Subsampled in the X direction. It is mapped into the 3rd channel.
	//
	// The third plane usually contains the second chroma channel.
	// Subsampled in the X direction. It is mapped into the 1st channel.
	//
	// Commonly known by the fourcc "S212".
	X4G12_X4B12_X4R12_422            = 60,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 16 bit integer.
	//
	// Only the 12 lower bits are used. The remaining ones must be set to 0 by the
	// producer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel. It is
	// mapped into the 3rd channel.
	//
	// The third plane usually contains the second chroma channel. It is
	// mapped into the 1st channel.
	//
	// Commonly known by the fourcc "S412".
	X4G12_X4B12_X4R12_444            = 61,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 16 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel.
	// Subsampled in both the X and Y direction. It is mapped into the
	// 3rd channel.
	//
	// The third plane usually contains the second chroma channel.
	// Subsampled in both the X and Y direction. It is mapped into the
	// 1st channel.
	//
	// Commonly known by the fourcc "S016".
	G16_B16_R16_420                  = 62,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 16 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel.
	// Subsampled in the X direction. It is mapped into the 3rd channel.
	//
	// The third plane usually contains the second chroma channel.
	// Subsampled in the X direction. It is mapped into the 1st channel.
	//
	// Commonly known by the fourcc "S216".
	G16_B16_R16_422                  = 63,
	// Multiplane format with 3 planes.
	//
	// Each channel is a 16 bit integer.
	//
	// The first plane usually contains the luma channel. It is mapped
	// into the 2nd channel.
	//
	// The second plane usually contains the first chroma chanel. It is
	// mapped into the 3rd channel.
	//
	// The third plane usually contains the second chroma channel. It is
	// mapped into the 1st channel.
	//
	// Commonly known by the fourcc "S416".
	G16_B16_R16_444                  = 64,
	// 4 bytes per pixel
	//
	// Bits 31..30 contain the alpha channel, 29..20 red, 19..10 green
	// and 9..0 blue.
	//
	// The color values are premultiplied with the alpha value.
	ARGB2101010_PREMULTIPLIED        = 65,
	// 4 bytes per pixel
	//
	// Bits 31..30 contain the alpha channel, 29..20 red, 19..10 green
	// and 9..0 blue.
	ARGB2101010                      = 66,
	// 4 bytes per pixel
	//
	// Bits 31..30 are padding, bits 29..20 contain red, 19..10 green
	// and 9..0 blue.
	//
	// The format is opaque.
	XRGB2101010                      = 67,
	// 4 bytes per pixel
	//
	// Bits 31..30 contain the alpha channel, 29..20 blue, 19..10 green
	// and 9..0 red.
	//
	// The color values are premultiplied with the alpha value.
	ABGR2101010_PREMULTIPLIED        = 68,
	// 4 bytes per pixel
	//
	// Bits 31..30 contain the alpha channel, 29..20 blue, 19..10 green
	// and 9..0 red.
	ABGR2101010                      = 69,
	// 4 bytes per pixel
	//
	// Bits 31..30 are padding, bits 29..20 contain blue, 19..10 green
	// and 9..0 red.
	//
	// The format is opaque.
	XBGR2101010                      = 70,
	// The number of formats. This value will change as
	//   more formats get added, so do not rely on its concrete integer.
	N_FORMATS                        = 71,
}

// Specifies the kind of crossing for enter and leave events.
//
// See the X11 protocol specification of LeaveNotify for
// full details of crossing event generation.
NotifyType :: enum c.int {
	// the surface is entered from an ancestor or
	//   left towards an ancestor.
	ANCESTOR          = 0,
	// the pointer moves between an ancestor and an
	//   inferior of the surface.
	VIRTUAL           = 1,
	// the surface is entered from an inferior or
	//   left towards an inferior.
	INFERIOR          = 2,
	// the surface is entered from or left towards
	//   a surface which is neither an ancestor nor an inferior.
	NONLINEAR         = 3,
	// the pointer moves between two surfaces
	//   which are not ancestors of each other and the surface is part of
	//   the ancestor chain between one of these surfaces and their least
	//   common ancestor.
	NONLINEAR_VIRTUAL = 4,
	// an unknown type of enter/leave event occurred.
	UNKNOWN           = 5,
}

// Specifies the direction for scroll events.
ScrollDirection :: enum c.int {
	// the surface is scrolled up.
	UP     = 0,
	// the surface is scrolled down.
	DOWN   = 1,
	// the surface is scrolled to the left.
	LEFT   = 2,
	// the surface is scrolled to the right.
	RIGHT  = 3,
	// the scrolling is determined by the delta values
	//   in scroll events. See gdk_scroll_event_get_deltas()
	SMOOTH = 4,
}

// Used in scroll events, to announce the direction relative
// to physical motion.
ScrollRelativeDirection :: enum c.int {
	// Physical motion and event motion are the same
	IDENTICAL = 0,
	// Physical motion is inverted relative to event motion
	INVERTED  = 1,
	// Relative motion is unknown on this device or backend
	UNKNOWN   = 2,
}

// Specifies the unit of scroll deltas.
//
// When you get %GDK_SCROLL_UNIT_WHEEL, a delta of 1.0 means 1 wheel detent
// click in the south direction, 2.0 means 2 wheel detent clicks in the south
// direction... This is the same logic for negative values but in the north
// direction.
//
// If you get %GDK_SCROLL_UNIT_SURFACE, are managing a scrollable view and get a
// value of 123, you have to scroll 123 surface logical pixels right if it's
// @delta_x or down if it's @delta_y. This is the same logic for negative values
// but you have to scroll left instead of right if it's @delta_x and up instead
// of down if it's @delta_y.
//
// 1 surface logical pixel is equal to 1 real screen pixel multiplied by the
// final scale factor of your graphical interface (the product of the desktop
// scale factor and eventually a custom scale factor in your app).
ScrollUnit :: enum c.int {
	// The delta is in number of wheel clicks.
	WHEEL   = 0,
	// The delta is in surface pixels to scroll directly
	//   on screen.
	SURFACE = 1,
}

// This enumeration describes how the red, green and blue components
// of physical pixels on an output device are laid out.
SubpixelLayout :: enum c.int {
	// The layout is not known
	UNKNOWN        = 0,
	// Not organized in this way
	NONE           = 1,
	// The layout is horizontal, the order is RGB
	HORIZONTAL_RGB = 2,
	// The layout is horizontal, the order is BGR
	HORIZONTAL_BGR = 3,
	// The layout is vertical, the order is RGB
	VERTICAL_RGB   = 4,
	// The layout is vertical, the order is BGR
	VERTICAL_BGR   = 5,
}

// Determines a surface edge or corner.
SurfaceEdge :: enum c.int {
	// the top left corner.
	NORTH_WEST = 0,
	// the top edge.
	NORTH      = 1,
	// the top right corner.
	NORTH_EAST = 2,
	// the left edge.
	WEST       = 3,
	// the right edge.
	EAST       = 4,
	// the lower left corner.
	SOUTH_WEST = 5,
	// the lower edge.
	SOUTH      = 6,
	// the lower right corner.
	SOUTH_EAST = 7,
}

// Possible errors that can be returned by `GdkTexture` constructors.
TextureError :: enum c.int {
	// Not enough memory to handle this image
	TOO_LARGE           = 0,
	// The image data appears corrupted
	CORRUPT_IMAGE       = 1,
	// The image contains features
	//   that cannot be loaded
	UNSUPPORTED_CONTENT = 2,
	// The image format is not supported
	UNSUPPORTED_FORMAT  = 3,
}

// The kind of title bar gesture to emit with
// [method@Gdk.Toplevel.titlebar_gesture].
TitlebarGesture :: enum c.int {
	// double click gesture
	DOUBLE_CLICK = 1,
	// right click gesture
	RIGHT_CLICK  = 2,
	// middle click gesture
	MIDDLE_CLICK = 3,
}

// Specifies the current state of a touchpad gesture.
//
// All gestures are guaranteed to begin with an event with phase
// %GDK_TOUCHPAD_GESTURE_PHASE_BEGIN, followed by 0 or several events
// with phase %GDK_TOUCHPAD_GESTURE_PHASE_UPDATE.
//
// A finished gesture may have 2 possible outcomes, an event with phase
// %GDK_TOUCHPAD_GESTURE_PHASE_END will be emitted when the gesture is
// considered successful, this should be used as the hint to perform any
// permanent changes.
//
// Cancelled gestures may be so for a variety of reasons, due to hardware
// or the compositor, or due to the gesture recognition layers hinting the
// gesture did not finish resolutely (eg. a 3rd finger being added during
// a pinch gesture). In these cases, the last event will report the phase
// %GDK_TOUCHPAD_GESTURE_PHASE_CANCEL, this should be used as a hint
// to undo any visible/permanent changes that were done throughout the
// progress of the gesture.
TouchpadGesturePhase :: enum c.int {
	// The gesture has begun.
	BEGIN  = 0,
	// The gesture has been updated.
	UPDATE = 1,
	// The gesture was finished, changes
	//   should be permanently applied.
	END    = 2,
	// The gesture was cancelled, all
	//   changes should be undone.
	CANCEL = 3,
}

// Error enumeration for `GdkVulkanContext`.
VulkanError :: enum c.int {
	// Vulkan is not supported on this backend or has not been
	//   compiled in.
	UNSUPPORTED   = 0,
	// Vulkan support is not available on this Surface
	NOT_AVAILABLE = 1,
}

// Positioning hints for aligning a surface relative to a rectangle.
//
// These hints determine how the surface should be positioned in the case that
// the surface would fall off-screen if placed in its ideal position.
//
// For example, %GDK_ANCHOR_FLIP_X will replace %GDK_GRAVITY_NORTH_WEST with
// %GDK_GRAVITY_NORTH_EAST and vice versa if the surface extends beyond the left
// or right edges of the monitor.
//
// If %GDK_ANCHOR_SLIDE_X is set, the surface can be shifted horizontally to fit
// on-screen. If %GDK_ANCHOR_RESIZE_X is set, the surface can be shrunken
// horizontally to fit.
//
// In general, when multiple flags are set, flipping should take precedence over
// sliding, which should take precedence over resizing.
AnchorHints_Flag :: enum c.int {
	// allow flipping anchors horizontally
	FLIP_X   = 0,
	// allow flipping anchors vertically
	FLIP_Y   = 1,
	// allow sliding surface horizontally
	SLIDE_X  = 2,
	// allow sliding surface vertically
	SLIDE_Y  = 3,
	// allow resizing surface horizontally
	RESIZE_X = 4,
	// allow resizing surface vertically
	RESIZE_Y = 5,
}
AnchorHints :: bit_set[AnchorHints_Flag;c.uint]
AnchorHints_FLIP :: AnchorHints{.FLIP_X, .FLIP_Y}
AnchorHints_SLIDE :: AnchorHints{.SLIDE_X, .SLIDE_Y}
AnchorHints_RESIZE :: AnchorHints{.RESIZE_X, .RESIZE_Y}

// Flags describing the current capabilities of a device/tool.
AxisFlags_Flag :: enum c.int {
	// X axis is present
	X        = 1,
	// Y axis is present
	Y        = 2,
	// Scroll X delta axis is present
	DELTA_X  = 3,
	// Scroll Y delta axis is present
	DELTA_Y  = 4,
	// Pressure axis is present
	PRESSURE = 5,
	// X tilt axis is present
	XTILT    = 6,
	// Y tilt axis is present
	YTILT    = 7,
	// Wheel axis is present
	WHEEL    = 8,
	// Distance axis is present
	DISTANCE = 9,
	// Z-axis rotation is present
	ROTATION = 10,
	// Slider axis is present
	SLIDER   = 11,
}
AxisFlags :: bit_set[AxisFlags_Flag;c.uint]

// Used in `GdkDrop` and `GdkDrag` to indicate the actions that the
// destination can and should do with the dropped data.
DragAction_Flag :: enum c.int {
	// Copy the data.
	COPY = 0,
	// Move the data, i.e. first copy it, then delete
	//   it from the source using the DELETE target of the X selection protocol.
	MOVE = 1,
	// Add a link to the data. Note that this is only
	//   useful if source and destination agree on what it means, and is not
	//   supported on all platforms.
	LINK = 2,
	// Ask the user what to do with the data.
	ASK  = 3,
}
DragAction :: bit_set[DragAction_Flag;c.uint]
DragAction_NONE :: DragAction{}

// Used to represent the different paint clock phases that can be requested.
//
// The elements of the enumeration correspond to the signals of `GdkFrameClock`.
FrameClockPhase_Flag :: enum c.int {
	// corresponds to GdkFrameClock::flush-events. Should not be handled by applications.
	FLUSH_EVENTS  = 0,
	// corresponds to GdkFrameClock::before-paint. Should not be handled by applications.
	BEFORE_PAINT  = 1,
	// corresponds to GdkFrameClock::update.
	UPDATE        = 2,
	// corresponds to GdkFrameClock::layout. Should not be handled by applications.
	LAYOUT        = 3,
	// corresponds to GdkFrameClock::paint.
	PAINT         = 4,
	// corresponds to GdkFrameClock::resume-events. Should not be handled by applications.
	RESUME_EVENTS = 5,
	// corresponds to GdkFrameClock::after-paint. Should not be handled by applications.
	AFTER_PAINT   = 6,
}
FrameClockPhase :: bit_set[FrameClockPhase_Flag;c.uint]
FrameClockPhase_NONE :: FrameClockPhase{}

// The list of the different APIs that GdkGLContext can potentially support.
GLAPI_Flag :: enum c.int {
	// The OpenGL API
	GL   = 0,
	// The OpenGL ES API
	GLES = 1,
}
GLAPI :: bit_set[GLAPI_Flag;c.uint]

// Flags to indicate the state of modifier keys and mouse buttons
// in events.
//
// Typical modifier keys are Shift, Control, Meta, Super, Hyper, Alt, Compose,
// Apple, CapsLock or ShiftLock.
//
// Note that GDK may add internal values to events which include values outside
// of this enumeration. Your code should preserve and ignore them. You can use
// %GDK_MODIFIER_MASK to remove all private values.
ModifierType_Flag :: enum c.int {
	// the Shift key.
	SHIFT_MASK   = 0,
	// a Lock key (depending on the Windowing System configuration,
	//    this may either be <kbd>CapsLock</kbd> or <kbd>ShiftLock</kbd>).
	LOCK_MASK    = 1,
	// the Control key.
	CONTROL_MASK = 2,
	// the fourth modifier key (it depends on the Windowing System
	//    configuration which key is interpreted as this modifier, but normally it
	//    is the <kbd>Alt</kbd> key).
	ALT_MASK     = 3,
	// the first mouse button.
	BUTTON1_MASK = 8,
	// the second mouse button.
	BUTTON2_MASK = 9,
	// the third mouse button.
	BUTTON3_MASK = 10,
	// the fourth mouse button.
	BUTTON4_MASK = 11,
	// the fifth mouse button.
	BUTTON5_MASK = 12,
	// the Super modifier.
	SUPER_MASK   = 26,
	// the Hyper modifier.
	HYPER_MASK   = 27,
	// the Meta modifier. Maps to Command on macOS.
	META_MASK    = 28,
}
ModifierType :: bit_set[ModifierType_Flag;c.uint]
ModifierType_NO_MODIFIER_MASK :: ModifierType{}

// Flags about a paintable object.
//
// Implementations use these for optimizations such as caching.
PaintableFlags_Flag :: enum c.int {
	// The size is immutable.
	//   The [signal@Gdk.Paintable::invalidate-size] signal will never be
	//   emitted.
	STATIC_SIZE     = 0,
	// The content is immutable.
	//   The [signal@Gdk.Paintable::invalidate-contents] signal will never be
	//   emitted.
	STATIC_CONTENTS = 1,
}
PaintableFlags :: bit_set[PaintableFlags_Flag;c.uint]

// Flags describing the seat capabilities.
SeatCapabilities_Flag :: enum c.int {
	// The seat has a pointer (e.g. mouse)
	POINTER       = 0,
	// The seat has touchscreen(s) attached
	TOUCH         = 1,
	// The seat has drawing tablet(s) attached
	TABLET_STYLUS = 2,
	// The seat has keyboard(s) attached
	KEYBOARD      = 3,
	// The seat has drawing tablet pad(s) attached
	TABLET_PAD    = 4,
}
SeatCapabilities :: bit_set[SeatCapabilities_Flag;c.uint]
SeatCapabilities_NONE :: SeatCapabilities{}
SeatCapabilities_ALL_POINTING :: SeatCapabilities{.POINTER, .TOUCH, .TABLET_STYLUS}
SeatCapabilities_ALL :: SeatCapabilities{.POINTER, .TOUCH, .TABLET_STYLUS, .KEYBOARD, .TABLET_PAD}

// Reflects what features a `GdkToplevel` supports.
ToplevelCapabilities_Flag :: enum c.int {
	// Whether tiled window states are supported.
	EDGE_CONSTRAINTS  = 0,
	// Whether inhibiting system shortcuts is supported.
	// See [method@Gdk.Toplevel.inhibit_system_shortcuts].
	INHIBIT_SHORTCUTS = 1,
	// Whether titlebar gestures are supported.
	// See [method@Gdk.Toplevel.titlebar_gesture].
	TITLEBAR_GESTURES = 2,
	// Whether showing the window menu is supported.
	// See [method@Gdk.Toplevel.show_window_menu].
	WINDOW_MENU       = 3,
	// Whether the toplevel can be maximized.
	MAXIMIZE          = 4,
	// Whether the toplevel can be made fullscreen.
	FULLSCREEN        = 5,
	// Whether the toplevel can be minimized.
	// See [method@Gdk.Toplevel.minimize].
	MINIMIZE          = 6,
	// Whether the toplevel can be lowered.
	// See [method@Gdk.Toplevel.lower].
	LOWER             = 7,
}
ToplevelCapabilities :: bit_set[ToplevelCapabilities_Flag;c.uint]

// Specifies the state of a toplevel surface.
//
// On platforms that support information about individual edges, the
// %GDK_TOPLEVEL_STATE_TILED state will be set whenever any of the individual
// tiled states is set. On platforms that lack that support, the tiled state
// will give an indication of tiledness without any of the per-edge states
// being set.
ToplevelState_Flag :: enum c.int {
	// the surface is minimized
	MINIMIZED        = 0,
	// the surface is maximized
	MAXIMIZED        = 1,
	// the surface is sticky
	STICKY           = 2,
	// the surface is maximized without decorations
	FULLSCREEN       = 3,
	// the surface is kept above other surfaces
	ABOVE            = 4,
	// the surface is kept below other surfaces
	BELOW            = 5,
	// the surface is presented as focused (with active decorations)
	FOCUSED          = 6,
	// the surface is in a tiled state
	TILED            = 7,
	// whether the top edge is tiled
	TOP_TILED        = 8,
	// whether the top edge is resizable
	TOP_RESIZABLE    = 9,
	// whether the right edge is tiled
	RIGHT_TILED      = 10,
	// whether the right edge is resizable
	RIGHT_RESIZABLE  = 11,
	// whether the bottom edge is tiled
	BOTTOM_TILED     = 12,
	// whether the bottom edge is resizable
	BOTTOM_RESIZABLE = 13,
	// whether the left edge is tiled
	LEFT_TILED       = 14,
	// whether the left edge is resizable
	LEFT_RESIZABLE   = 15,
	// The surface is not visible to the user.
	SUSPENDED        = 16,
}
ToplevelState :: bit_set[ToplevelState_Flag;c.uint]

// The type of a function that can be registered with gdk_content_register_deserializer().
//
// When the function gets called to operate on content, it can call functions on the
// @deserializer object to obtain the mime type, input stream, user data, etc. for its
// operation.
ContentDeserializeFunc :: #type proc "c" (deserializer: ^ContentDeserializer)

// The type of a function that can be registered with gdk_content_register_serializer().
//
// When the function gets called to operate on content, it can call functions on the
// @serializer object to obtain the mime type, output stream, user data, etc. for its
// operation.
ContentSerializeFunc :: #type proc "c" (serializer: ^ContentSerializer)

// The type of callback used by a dynamic `GdkCursor` to generate
// a texture for the cursor image at the given @cursor_size
// and @scale.
//
// The actual cursor size in application pixels may be different
// from @cursor_size x @cursor_size, and will be returned in
// @width, @height. The returned texture should have a size that
// corresponds to the actual cursor size, in device pixels (i.e.
// application pixels, multiplied by @scale).
//
// This function may fail and return `NULL`, in which case
// the fallback cursor will be used.
CursorGetTextureCallback :: #type proc "c" (
	cursor: ^Cursor,
	cursor_size: c.int,
	scale: c.double,
	width: ^c.int,
	height: ^c.int,
	hotspot_x: ^c.int,
	hotspot_y: ^c.int,
	data: rawptr,
) -> ^Texture

AppLaunchContextClass :: struct {}

CairoContextClass :: struct {}

CicpParamsClass :: struct {}

ClipboardClass :: struct {}

// Provides information to interpret colors and pixels in a variety of ways.
//
// They are also known as
// [*color spaces*](https://en.wikipedia.org/wiki/Color_space).
//
// Crucially, GTK knows how to convert colors from one color
// state to another.
//
// `GdkColorState` objects are immutable and therefore threadsafe.
ColorState :: struct {}

ContentDeserializerClass :: struct {
	parent_class: gobject.ObjectClass,
}

// Used to advertise and negotiate the format of content.
//
// You will encounter `GdkContentFormats` when interacting with objects
// controlling operations that pass data between different widgets, window
// or application, like [class@Gdk.Drag], [class@Gdk.Drop],
// [class@Gdk.Clipboard] or [class@Gdk.ContentProvider].
//
// GDK supports content in 2 forms: `GType` and mime type.
// Using `GTypes` is meant only for in-process content transfers. Mime types
// are meant to be used for data passing both in-process and out-of-process.
// The details of how data is passed is described in the documentation of
// the actual implementations. To transform between the two forms,
// [class@Gdk.ContentSerializer] and [class@Gdk.ContentDeserializer] are used.
//
// A `GdkContentFormats` describes a set of possible formats content can be
// exchanged in. It is assumed that this set is ordered. `GTypes` are more
// important than mime types. Order between different `GTypes` or mime types
// is the order they were added in, most important first. Functions that
// care about order, such as [method@Gdk.ContentFormats.union], will describe
// in their documentation how they interpret that order, though in general the
// order of the first argument is considered the primary order of the result,
// followed by the order of further arguments.
//
// For debugging purposes, the function [method@Gdk.ContentFormats.to_string]
// exists. It will print a comma-separated list of formats from most important
// to least important.
//
// `GdkContentFormats` is an immutable struct. After creation, you cannot change
// the types it represents. Instead, new `GdkContentFormats` have to be created.
// The [struct@Gdk.ContentFormatsBuilder] structure is meant to help in this
// endeavor.
ContentFormats :: struct {}

// Creates `GdkContentFormats` objects.
ContentFormatsBuilder :: struct {}

// Class structure for `GdkContentProvider`.
ContentProviderClass :: struct {
	parent_class:           gobject.ObjectClass,
	// Signal class closure for `GdkContentProvider::content-changed`
	content_changed:        #type proc "c" (provider: ^ContentProvider),
	attach_clipboard:       #type proc "c" (provider: ^ContentProvider, clipboard: ^Clipboard),
	detach_clipboard:       #type proc "c" (provider: ^ContentProvider, clipboard: ^Clipboard),
	ref_formats:            #type proc "c" (provider: ^ContentProvider) -> ^ContentFormats,
	ref_storable_formats:   #type proc "c" (provider: ^ContentProvider) -> ^ContentFormats,
	write_mime_type_async:  #type proc "c" (
		provider: ^ContentProvider,
		mime_type: cstring,
		stream: ^gio.OutputStream,
		io_priority: c.int,
		cancellable: ^gio.Cancellable,
		callback: gio.AsyncReadyCallback,
		user_data: rawptr,
	),
	write_mime_type_finish: #type proc "c" (
		provider: ^ContentProvider,
		result: ^gio.AsyncResult,
		error_: ^^glib.Error,
	) -> b32,
	get_value:              #type proc "c" (
		provider: ^ContentProvider,
		value: ^gobject.Value,
		error_: ^^glib.Error,
	) -> b32,
	padding:                [8]rawptr,
}

ContentSerializerClass :: struct {
	parent_class: gobject.ObjectClass,
}

CursorClass :: struct {
	parent_class: gobject.ObjectClass,
}

DeviceClass :: struct {}

DevicePadClass :: struct {}

DevicePadInterface :: struct {}

DeviceToolClass :: struct {}

DisplayClass :: struct {}

DisplayManagerClass :: struct {}

// Provides information about supported DMA buffer formats.
//
// You can query whether a given format is supported with
// [method@Gdk.DmabufFormats.contains] and you can iterate
// over the list of all supported formats with
// [method@Gdk.DmabufFormats.get_n_formats] and
// [method@Gdk.DmabufFormats.get_format].
//
// The list of supported formats is sorted by preference,
// with the best formats coming first.
//
// The list may contains (format, modifier) pairs where the modifier
// is `DMA_FORMAT_MOD_INVALID`, indicating that **_implicit modifiers_**
// may be used with this format.
//
// See [class@Gdk.DmabufTextureBuilder] for more information
// about DMA buffers.
//
// Note that DMA buffers only exist on Linux.
DmabufFormats :: struct {}

DmabufTextureBuilderClass :: struct {}

DmabufTextureClass :: struct {}

DragClass :: struct {}

// The `GdkDragSurfaceInterface` implementation is private to GDK.
DragSurfaceInterface :: struct {}

// Contains information that is useful to compute the size of a drag surface.
DragSurfaceSize :: struct {}

DrawContextClass :: struct {}

DropClass :: struct {}

// An opaque type representing a sequence of related events.
EventSequence :: struct {}

// An opaque type representing a list of files.
FileList :: struct {}

FrameClockClass :: struct {}

// Holds timing information for a single frame of the application’s displays.
//
// To retrieve `GdkFrameTimings` objects, use [method@Gdk.FrameClock.get_timings]
// or [method@Gdk.FrameClock.get_current_timings]. The information in
// `GdkFrameTimings` is useful for precise synchronization of video with
// the event or audio streams, and for measuring quality metrics for the
// application’s display, such as latency and jitter.
FrameTimings :: struct {}

GLContextClass :: struct {}

GLTextureBuilderClass :: struct {}

GLTextureClass :: struct {}

// Represents a hardware key that can be mapped to a keyval.
KeymapKey :: struct {
	// the hardware keycode. This is an identifying number for a
	//   physical key.
	keycode: c.uint,
	// indicates movement in a horizontal direction. Usually groups are used
	//   for two different languages. In group 0, a key might have two English
	//   characters, and in group 1 it might have two Hebrew characters. The Hebrew
	//   characters will be printed on the key next to the English characters.
	group:   c.int,
	// indicates which symbol on the key will be used, in a vertical direction.
	//   So on a standard US keyboard, the key with the number “1” on it also has the
	//   exclamation point ("!") character on it. The level indicates whether to use
	//   the “1” or the “!” symbol. The letter keys are considered to have a lowercase
	//   letter at level 0, and an uppercase letter at level 1, though only the
	//   uppercase letter is printed.
	level:   c.int,
}

MemoryTextureBuilderClass :: struct {}

MemoryTextureClass :: struct {}

MonitorClass :: struct {}

// The list of functions that can be implemented for the `GdkPaintable`
// interface.
//
// Note that apart from the [vfunc@Gdk.Paintable.snapshot] function,
// no virtual function of this interface is mandatory to implement, though it
// is a good idea to implement [vfunc@Gdk.Paintable.get_current_image]
// for non-static paintables and [vfunc@Gdk.Paintable.get_flags] if the
// image is not dynamic as the default implementation returns no flags and
// that will make the implementation likely quite slow.
PaintableInterface :: struct {
	g_iface:                    gobject.TypeInterface,
	// Snapshot the paintable. The given @width and @height are
	//   guaranteed to be larger than 0.0. The resulting snapshot must modify
	//   only the area in the rectangle from (0,0) to (width, height).
	//   This is the only function that must be implemented for this interface.
	snapshot:                   #type proc "c" (
		paintable: ^Paintable,
		snapshot: ^Snapshot,
		width: c.double,
		height: c.double,
	),
	// return a `GdkPaintable` that does not change over
	//   time. This means the `GDK_PAINTABLE_STATIC_SIZE` and
	//   `GDK_PAINTABLE_STATIC_CONTENTS` flag are set.
	get_current_image:          #type proc "c" (paintable: ^Paintable) -> ^Paintable,
	// Get the flags for this instance. See [flags@Gdk.PaintableFlags]
	//   for details.
	get_flags:                  #type proc "c" (paintable: ^Paintable) -> PaintableFlags,
	// The preferred width for this object to be
	//   snapshot at or 0 if none. This is purely a hint. The object must still
	//   be able to render at any size.
	get_intrinsic_width:        #type proc "c" (paintable: ^Paintable) -> c.int,
	// The preferred height for this object to be
	//   snapshot at or 0 if none. This is purely a hint. The object must still
	//   be able to render at any size.
	get_intrinsic_height:       #type proc "c" (paintable: ^Paintable) -> c.int,
	// The preferred aspect ratio for this object
	//   or 0 if none. If both [vfunc@Gdk.Paintable.get_intrinsic_width]
	//   and [vfunc@Gdk.Paintable.get_intrinsic_height] return non-zero
	//   values, this function should return the aspect ratio computed from those.
	get_intrinsic_aspect_ratio: #type proc "c" (paintable: ^Paintable) -> c.double,
}

PopupInterface :: struct {}

// Contains information that is necessary position a [iface@Gdk.Popup]
// relative to its parent.
//
// The positioning requires a negotiation with the windowing system,
// since it depends on external constraints, such as the position of
// the parent surface, and the screen dimensions.
//
// The basic ingredients are a rectangle on the parent surface,
// and the anchor on both that rectangle and the popup. The anchors
// specify a side or corner to place next to each other.
//
// ![Popup anchors](popup-anchors.png)
//
// For cases where placing the anchors next to each other would make
// the popup extend offscreen, the layout includes some hints for how
// to resolve this problem. The hints may suggest to flip the anchor
// position to the other side, or to 'slide' the popup along a side,
// or to resize it.
//
// ![Flipping popups](popup-flip.png)
//
// ![Sliding popups](popup-slide.png)
//
// These hints may be combined.
//
// Ultimatively, it is up to the windowing system to determine the position
// and size of the popup. You can learn about the result by calling
// [method@Gdk.Popup.get_position_x], [method@Gdk.Popup.get_position_y],
// [method@Gdk.Popup.get_rect_anchor] and [method@Gdk.Popup.get_surface_anchor]
// after the popup has been presented. This can be used to adjust the rendering.
// For example, [GtkPopover](../gtk4/class.Popover.html) changes its arrow position
// accordingly. But you have to be careful avoid changing the size of the popover,
// or it has to be presented again.
PopupLayout :: struct {}

// Represents a color, in a way that is compatible with cairo’s notion of color.
//
// `GdkRGBA` is a convenient way to pass colors around. It’s based on
// cairo’s way to deal with colors and mirrors its behavior. All values
// are in the range from 0.0 to 1.0 inclusive. So the color
// (0.0, 0.0, 0.0, 0.0) represents transparent black and
// (1.0, 1.0, 1.0, 1.0) is opaque white. Other values will
// be clamped to this range when drawing.
RGBA :: struct {
	// The intensity of the red channel from 0.0 to 1.0 inclusive
	red:   c.float,
	// The intensity of the green channel from 0.0 to 1.0 inclusive
	green: c.float,
	// The intensity of the blue channel from 0.0 to 1.0 inclusive
	blue:  c.float,
	// The opacity of the color from 0.0 for completely translucent to
	//   1.0 for opaque
	alpha: c.float,
}

// Represents a rectangle.
//
// `GdkRectangle` is identical to `cairo_rectangle_t`. Together with Cairo’s
// `cairo_region_t` data type, these are the central types for representing
// sets of pixels.
//
// The intersection of two rectangles can be computed with
// [method@Gdk.Rectangle.intersect]; to find the union of two rectangles use
// [method@Gdk.Rectangle.union].
//
// The `cairo_region_t` type provided by Cairo is usually used for managing
// non-rectangular clipping of graphical operations.
//
// The Graphene library has a number of other data types for regions and
// volumes in 2D and 3D.
Rectangle :: struct {
	// the x coordinate of the top left corner
	x:      c.int,
	// the y coordinate of the top left corner
	y:      c.int,
	// the width of the rectangle
	width:  c.int,
	// the height of the rectangle
	height: c.int,
}

SeatClass :: struct {}

SnapshotClass :: struct {}

SurfaceClass :: struct {}

TextureClass :: struct {}

// Used to download the contents of a [class@Gdk.Texture].
//
// It is intended to be created as a short-term object for a single download,
// but can be used for multiple downloads of different textures or with different
// settings.
//
// `GdkTextureDownloader` can be used to convert data between different formats.
// Create a `GdkTexture` for the existing format and then download it in a
// different format.
TextureDownloader :: struct {}

// Stores a single event in a motion history.
//
// To check whether an axis is present, check whether the corresponding
// flag from the [flags@Gdk.AxisFlags] enumeration is set in the @flags
// To access individual axis values, use the values of the values of
// the [enum@Gdk.AxisUse] enumerations as indices.
TimeCoord :: struct {
	// The timestamp for this event
	time:  u32,
	// Flags indicating what axes are present, see [flags@Gdk.AxisFlags]
	flags: AxisFlags,
	// axis values, indexed by [enum@Gdk.AxisUse]
	axes:  [12]c.double,
}

ToplevelInterface :: struct {}

// Contains information that is necessary to present a sovereign
// window on screen.
//
// The `GdkToplevelLayout` struct is necessary for using
// [method@Gdk.Toplevel.present].
//
// Toplevel surfaces are sovereign windows that can be presented
// to the user in various states (maximized, on all workspaces,
// etc).
ToplevelLayout :: struct {}

// Contains information that is useful to compute the size of a toplevel.
ToplevelSize :: struct {}

VulkanContextClass :: struct {}

// Handles launching an application in a graphical context.
//
// It is an implementation of `GAppLaunchContext` that provides startup
// notification and allows to launch applications on a specific workspace.
//
// ## Launching an application
//
// ```c
// GdkAppLaunchContext *context;
//
// context = gdk_display_get_app_launch_context (display);
//
// gdk_app_launch_context_set_timestamp (gdk_event_get_time (event));
//
// if (!g_app_info_launch_default_for_uri ("http://www.gtk.org", context, &error))
//   g_warning ("Launching failed: %s\n", error->message);
//
// g_object_unref (context);
// ```
// parent: Gio.AppLaunchContext
AppLaunchContext :: struct {
	using _: gio.AppLaunchContext,
}

// An event related to a button on a pointer device.
// parent: Event
ButtonEvent :: struct {
	using _: Event,
}

// Represents the platform-specific draw context.
//
// `GdkCairoContext`s are created for a surface using
// [method@Gdk.Surface.create_cairo_context], and the context
// can then be used to draw on that surface.
// parent: DrawContext
CairoContext :: struct {
	using _: DrawContext,
}

// Contains the parameters that define a colorstate with cicp parameters.
//
// Cicp parameters are specified in the ITU-T H.273
// [specification](https://www.itu.int/rec/T-REC-H.273/en).
//
// See the documentation of individual properties for supported values.
//
// The 'unspecified' value (2) is not treated in any special way, and
// must be replaced by a different value before creating a color state.
//
// `GdkCicpParams` can be used as a builder object to construct a color
// state from Cicp data with [method@Gdk.CicpParams.build_color_state].
// The function will return an error if the given parameters are not
// supported.
//
// You can obtain a `GdkCicpParams` object from a color state with
// [method@Gdk.ColorState.create_cicp_params]. This can be used to
// create a variant of a color state, by changing just one of the cicp
// parameters, or just to obtain information about the color state.
// parent: GObject.Object
CicpParams :: struct {
	using _: gobject.Object,
}

// Represents data shared between applications or inside an application.
//
// To get a `GdkClipboard` object, use [method@Gdk.Display.get_clipboard] or
// [method@Gdk.Display.get_primary_clipboard]. You can find out about the data
// that is currently available in a clipboard using
// [method@Gdk.Clipboard.get_formats].
//
// To make text or image data available in a clipboard, use
// [method@Gdk.Clipboard.set_text] or [method@Gdk.Clipboard.set_texture].
// For other data, you can use [method@Gdk.Clipboard.set_content], which
// takes a [class@Gdk.ContentProvider] object.
//
// To read textual or image data from a clipboard, use
// [method@Gdk.Clipboard.read_text_async] or
// [method@Gdk.Clipboard.read_texture_async]. For other data, use
// [method@Gdk.Clipboard.read_async], which provides a `GInputStream` object.
// parent: GObject.Object
Clipboard :: struct {
	using _: gobject.Object,
}

// Deserializes content received via inter-application data transfers.
//
// The `GdkContentDeserializer` transforms serialized content that is
// identified by a mime type into an object identified by a GType.
//
// GTK provides serializers and deserializers for common data types
// such as text, colors, images or file lists. To register your own
// deserialization functions, use [func@content_register_deserializer].
//
// Also see [class@Gdk.ContentSerializer].
// parent: GObject.Object
ContentDeserializer :: struct {
	using _: gobject.Object,
}

// Provides content for the clipboard or for drag-and-drop operations
// in a number of formats.
//
// To create a `GdkContentProvider`, use [ctor@Gdk.ContentProvider.new_for_value]
// or [ctor@Gdk.ContentProvider.new_for_bytes].
//
// GDK knows how to handle common text and image formats out-of-the-box. See
// [class@Gdk.ContentSerializer] and [class@Gdk.ContentDeserializer] if you want
// to add support for application-specific data formats.
// parent: GObject.Object
ContentProvider :: struct {
	using _: gobject.Object,
}

// Serializes content for inter-application data transfers.
//
// The `GdkContentSerializer` transforms an object that is identified
// by a GType into a serialized form (i.e. a byte stream) that is
// identified by a mime type.
//
// GTK provides serializers and deserializers for common data types
// such as text, colors, images or file lists. To register your own
// serialization functions, use [func@Gdk.content_register_serializer].
//
// Also see [class@Gdk.ContentDeserializer].
// parent: GObject.Object
ContentSerializer :: struct {
	using _: gobject.Object,
}

// An event caused by a pointing device moving between surfaces.
// parent: Event
CrossingEvent :: struct {
	using _: Event,
}

// Used to create and destroy cursors.
//
// Cursors are immutable objects, so once you created them, there is no way
// to modify them later. You should create a new cursor when you want to change
// something about it.
//
// Cursors by themselves are not very interesting: they must be bound to a
// window for users to see them. This is done with [method@Gdk.Surface.set_cursor]
// or [method@Gdk.Surface.set_device_cursor]. Applications will typically
// use higher-level GTK functions such as [gtk_widget_set_cursor()](../gtk4/method.Widget.set_cursor.html)
// instead.
//
// Cursors are not bound to a given [class@Gdk.Display], so they can be shared.
// However, the appearance of cursors may vary when used on different
// platforms.
//
// ## Named and texture cursors
//
// There are multiple ways to create cursors. The platform's own cursors
// can be created with [ctor@Gdk.Cursor.new_from_name]. That function lists
// the commonly available names that are shared with the CSS specification.
// Other names may be available, depending on the platform in use. On some
// platforms, what images are used for named cursors may be influenced by
// the cursor theme.
//
// Another option to create a cursor is to use [ctor@Gdk.Cursor.new_from_texture]
// and provide an image to use for the cursor.
//
// To ease work with unsupported cursors, a fallback cursor can be provided.
// If a [class@Gdk.Surface] cannot use a cursor because of the reasons mentioned
// above, it will try the fallback cursor. Fallback cursors can themselves have
// fallback cursors again, so it is possible to provide a chain of progressively
// easier to support cursors. If none of the provided cursors can be supported,
// the default cursor will be the ultimate fallback.
// parent: GObject.Object
Cursor :: struct {
	using _: gobject.Object,
}

// An event related to drag and drop operations.
// parent: Event
DNDEvent :: struct {
	using _: Event,
}

// An event related to closing a top-level surface.
// parent: Event
DeleteEvent :: struct {
	using _: Event,
}

// Represents an input device, such as a keyboard, mouse or touchpad.
//
// See the [class@Gdk.Seat] documentation for more information
// about the various kinds of devices, and their relationships.
// parent: GObject.Object
Device :: struct {
	using _: gobject.Object,
}

// A physical tool associated to a `GdkDevice`.
// parent: GObject.Object
DeviceTool :: struct {
	using _: gobject.Object,
}

// A representation of a workstation.
//
// Their purpose are two-fold:
//
// - To manage and provide information about input devices (pointers, keyboards, etc)
// - To manage and provide information about output devices (monitors, projectors, etc)
//
// Most of the input device handling has been factored out into separate
// [class@Gdk.Seat] objects. Every display has a one or more seats, which
// can be accessed with [method@Gdk.Display.get_default_seat] and
// [method@Gdk.Display.list_seats].
//
// Output devices are represented by [class@Gdk.Monitor] objects, which can
// be accessed with [method@Gdk.Display.get_monitor_at_surface] and similar APIs.
// parent: GObject.Object
Display :: struct {
	using _: gobject.Object,
}

// Offers notification when displays appear or disappear.
//
// `GdkDisplayManager` is a singleton object.
//
// You can use [func@Gdk.DisplayManager.get] to obtain the `GdkDisplayManager`
// singleton, but that should be rarely necessary. Typically, initializing
// GTK opens a display that you can work with without ever accessing the
// `GdkDisplayManager`.
//
// The GDK library can be built with support for multiple backends.
// The `GdkDisplayManager` object determines which backend is used
// at runtime.
//
// In the rare case that you need to influence which of the backends
// is being used, you can use [func@Gdk.set_allowed_backends]. Note
// that you need to call this function before initializing GTK.
//
// ## Backend-specific code
//
// When writing backend-specific code that is supposed to work with
// multiple GDK backends, you have to consider both compile time and
// runtime. At compile time, use the `GDK_WINDOWING_X11`, `GDK_WINDOWING_WIN32`
// macros, etc. to find out which backends are present in the GDK library
// you are building your application against. At runtime, use type-check
// macros like GDK_IS_X11_DISPLAY() to find out which backend is in use:
//
// ```c
// #ifdef GDK_WINDOWING_X11
//   if (GDK_IS_X11_DISPLAY (display))
//     {
//       // make X11-specific calls here
//     }
//   else
// #endif
// #ifdef GDK_WINDOWING_MACOS
//   if (GDK_IS_MACOS_DISPLAY (display))
//     {
//       // make Quartz-specific calls here
//     }
//   else
// #endif
//   g_error ("Unsupported GDK backend");
// ```
// parent: GObject.Object
DisplayManager :: struct {
	using _: gobject.Object,
}

// A `GdkTexture` representing a DMA buffer.
//
// To create a `GdkDmabufTexture`, use the auxiliary
// [class@Gdk.DmabufTextureBuilder] object.
//
// Dma-buf textures can only be created on Linux.
// parent: Texture
DmabufTexture :: struct {
	using _: Texture,
}

// Constructs [class@Gdk.Texture] objects from DMA buffers.
//
// DMA buffers are commonly called **_dma-bufs_**.
//
// DMA buffers are a feature of the Linux kernel to enable efficient buffer and
// memory sharing between hardware such as codecs, GPUs, displays, cameras and the
// kernel drivers controlling them. For example, a decoder may want its output to
// be directly shared with the display server for rendering without a copy.
//
// Any device driver which participates in DMA buffer sharing, can do so as either
// the exporter or importer of buffers (or both).
//
// The memory that is shared via DMA buffers is usually stored in non-system memory
// (maybe in device's local memory or something else not directly accessible by the
// CPU), and accessing this memory from the CPU may have higher-than-usual overhead.
//
// In particular for graphics data, it is not uncommon that data consists of multiple
// separate blocks of memory, for example one block for each of the red, green and
// blue channels. These blocks are called **_planes_**. DMA buffers can have up to
// four planes. Even if the memory is a single block, the data can be organized in
// multiple planes, by specifying offsets from the beginning of the data.
//
// DMA buffers are exposed to user-space as file descriptors allowing to pass them
// between processes. If a DMA buffer has multiple planes, more than one file
// descriptor may be present, up to the number of planes. If the number of file
// descriptors is less than the number of planes, the remaining ones should be set to
// -1.
//
// The format of the data (for graphics data, essentially its colorspace) is described
// by a 32-bit integer. These format identifiers are defined in the header file `drm_fourcc.h`
// and commonly referred to as **_fourcc_** values, since they are identified by 4 ASCII
// characters. Additionally, each DMA buffer has a **_modifier_**, which is a 64-bit integer
// that describes driver-specific details of the memory layout, such as tiling or compression.
//
// For historical reasons, some producers of dma-bufs don't provide an explicit modifier, but
// instead return `DMA_FORMAT_MOD_INVALID` to indicate that their modifier is **_implicit_**.
// GTK tries to accommodate this situation by accepting `DMA_FORMAT_MOD_INVALID` as modifier.
//
// The operation of `GdkDmabufTextureBuilder` is quite simple: Create a texture builder,
// set all the necessary properties, and then call [method@Gdk.DmabufTextureBuilder.build]
// to create the new texture.
//
// The required properties for a dma-buf texture are
//
//  * The width and height in pixels
//
//  * The `fourcc` code and `modifier` which identify the format and memory layout of the dma-buf
//
//  * The file descriptor, offset and stride for each of the planes
//
// `GdkDmabufTextureBuilder` can be used for quick one-shot construction of
// textures as well as kept around and reused to construct multiple textures.
//
// For further information, see
//
// * The Linux kernel [documentation](https://docs.kernel.org/driver-api/dma-buf.html)
//
// * The header file [drm_fourcc.h](https://gitlab.freedesktop.org/mesa/drm/-/blob/main/include/drm/drm_fourcc.h)
// parent: GObject.Object
DmabufTextureBuilder :: struct {
	using _: gobject.Object,
}

// Represents the source of an ongoing DND operation.
//
// A `GdkDrag` is created when a drag is started, and stays alive for duration of
// the DND operation. After a drag has been started with [func@Gdk.Drag.begin],
// the caller gets informed about the status of the ongoing drag operation
// with signals on the `GdkDrag` object.
//
// GTK provides a higher level abstraction based on top of these functions,
// and so they are not normally needed in GTK applications. See the
// "Drag and Drop" section of the GTK documentation for more information.
// parent: GObject.Object
Drag :: struct {
	using _: gobject.Object,
}

// Base class for objects implementing different rendering methods.
//
// `GdkDrawContext` is the base object used by contexts implementing different
// rendering methods, such as [class@Gdk.CairoContext] or [class@Gdk.GLContext].
// It provides shared functionality between those contexts.
//
// You will always interact with one of those subclasses.
//
// A `GdkDrawContext` is always associated with a single toplevel surface.
// parent: GObject.Object
DrawContext :: struct {
	using _: gobject.Object,
}

// Represents the target of an ongoing DND operation.
//
// Possible drop sites get informed about the status of the ongoing drag
// operation with events of type `GDK_DRAG_ENTER`, `GDK_DRAG_LEAVE`,
// `GDK_DRAG_MOTION` and `GDK_DROP_START`. The `GdkDrop` object can be obtained
// from these [class@Gdk.Event] types using [method@Gdk.DNDEvent.get_drop].
//
// The actual data transfer is initiated from the target side via an async
// read, using one of the `GdkDrop` methods for this purpose:
// [method@Gdk.Drop.read_async] or [method@Gdk.Drop.read_value_async].
//
// GTK provides a higher level abstraction based on top of these functions,
// and so they are not normally needed in GTK applications. See the
// "Drag and Drop" section of the GTK documentation for more information.
// parent: GObject.Object
Drop :: struct {
	using _: gobject.Object,
}

// Represents windowing system events.
//
// In GTK applications the events are handled automatically by toplevel
// widgets and passed on to the event controllers of appropriate widgets,
// so using `GdkEvent` and its related API is rarely needed.
//
// `GdkEvent` structs are immutable.
Event :: struct {}

// An event related to a keyboard focus change.
// parent: Event
FocusEvent :: struct {
	using _: Event,
}

// Tells the application when to update and repaint a surface.
//
// This may be synced to the vertical refresh rate of the monitor, for example.
// Even when the frame clock uses a simple timer rather than a hardware-based
// vertical sync, the frame clock helps because it ensures everything paints at
// the same time (reducing the total number of frames).
//
// The frame clock can also automatically stop painting when it knows the frames
// will not be visible, or scale back animation framerates.
//
// `GdkFrameClock` is designed to be compatible with an OpenGL-based implementation
// or with mozRequestAnimationFrame in Firefox, for example.
//
// A frame clock is idle until someone requests a frame with
// [method@Gdk.FrameClock.request_phase]. At some later point that makes sense
// for the synchronization being implemented, the clock will process a frame and
// emit signals for each phase that has been requested. (See the signals of the
// `GdkFrameClock` class for documentation of the phases.
// %GDK_FRAME_CLOCK_PHASE_UPDATE and the [signal@Gdk.FrameClock::update] signal
// are most interesting for application writers, and are used to update the
// animations, using the frame time given by [method@Gdk.FrameClock.get_frame_time].
//
// The frame time is reported in microseconds and generally in the same
// timescale as g_get_monotonic_time(), however, it is not the same
// as g_get_monotonic_time(). The frame time does not advance during
// the time a frame is being painted, and outside of a frame, an attempt
// is made so that all calls to [method@Gdk.FrameClock.get_frame_time] that
// are called at a “similar” time get the same value. This means that
// if different animations are timed by looking at the difference in
// time between an initial value from [method@Gdk.FrameClock.get_frame_time]
// and the value inside the [signal@Gdk.FrameClock::update] signal of the clock,
// they will stay exactly synchronized.
// parent: GObject.Object
FrameClock :: struct {
	using _: gobject.Object,
}

// Represents a platform-specific OpenGL draw context.
//
// `GdkGLContext`s are created for a surface using
// [method@Gdk.Surface.create_gl_context], and the context will match
// the characteristics of the surface.
//
// A `GdkGLContext` is not tied to any particular normal framebuffer.
// For instance, it cannot draw to the surface back buffer. The GDK
// repaint system is in full control of the painting to that. Instead,
// you can create render buffers or textures and use [func@cairo_draw_from_gl]
// in the draw function of your widget to draw them. Then GDK will handle
// the integration of your rendering with that of other widgets.
//
// Support for `GdkGLContext` is platform-specific and context creation
// can fail, returning %NULL context.
//
// A `GdkGLContext` has to be made "current" in order to start using
// it, otherwise any OpenGL call will be ignored.
//
// ## Creating a new OpenGL context
//
// In order to create a new `GdkGLContext` instance you need a `GdkSurface`,
// which you typically get during the realize call of a widget.
//
// A `GdkGLContext` is not realized until either [method@Gdk.GLContext.make_current]
// or [method@Gdk.GLContext.realize] is called. It is possible to specify
// details of the GL context like the OpenGL version to be used, or whether
// the GL context should have extra state validation enabled after calling
// [method@Gdk.Surface.create_gl_context] by calling [method@Gdk.GLContext.realize].
// If the realization fails you have the option to change the settings of
// the `GdkGLContext` and try again.
//
// ## Using a GdkGLContext
//
// You will need to make the `GdkGLContext` the current context before issuing
// OpenGL calls; the system sends OpenGL commands to whichever context is current.
// It is possible to have multiple contexts, so you always need to ensure that
// the one which you want to draw with is the current one before issuing commands:
//
// ```c
// gdk_gl_context_make_current (context);
// ```
//
// You can now perform your drawing using OpenGL commands.
//
// You can check which `GdkGLContext` is the current one by using
// [func@Gdk.GLContext.get_current]; you can also unset any `GdkGLContext`
// that is currently set by calling [func@Gdk.GLContext.clear_current].
// parent: DrawContext
GLContext :: struct {
	using _: DrawContext,
}

// A `GdkTexture` representing a GL texture object.
// parent: Texture
GLTexture :: struct {
	using _: Texture,
}

// Constructs [class@Gdk.Texture] objects from GL textures.
//
// The operation is quite simple: Create a texture builder, set all the necessary
// properties - keep in mind that the properties [property@Gdk.GLTextureBuilder:context],
// [property@Gdk.GLTextureBuilder:id], [property@Gdk.GLTextureBuilder:width], and
// [property@Gdk.GLTextureBuilder:height] are mandatory - and then call
// [method@Gdk.GLTextureBuilder.build] to create the new texture.
//
// `GdkGLTextureBuilder` can be used for quick one-shot construction of
// textures as well as kept around and reused to construct multiple textures.
// parent: GObject.Object
GLTextureBuilder :: struct {
	using _: gobject.Object,
}

// An event related to a broken windowing system grab.
// parent: Event
GrabBrokenEvent :: struct {
	using _: Event,
}

// An event related to a key-based device.
// parent: Event
KeyEvent :: struct {
	using _: Event,
}

// A `GdkTexture` representing image data in memory.
// parent: Texture
MemoryTexture :: struct {
	using _: Texture,
}

// Constructs [class@Gdk.Texture] objects from system memory provided
// via [struct@GLib.Bytes].
//
// The operation is quite simple: Create a texture builder, set all the necessary
// properties - keep in mind that the properties [property@Gdk.MemoryTextureBuilder:bytes],
// [property@Gdk.MemoryTextureBuilder:stride], [property@Gdk.MemoryTextureBuilder:width],
// and [property@Gdk.MemoryTextureBuilder:height] are mandatory - and then call
// [method@Gdk.MemoryTextureBuilder.build] to create the new texture.
//
// `GdkMemoryTextureBuilder` can be used for quick one-shot construction of
// textures as well as kept around and reused to construct multiple textures.
// parent: GObject.Object
MemoryTextureBuilder :: struct {
	using _: gobject.Object,
}

// Represents the individual outputs that are associated with a `GdkDisplay`.
//
// `GdkDisplay` keeps a `GListModel` to enumerate and monitor
// monitors with [method@Gdk.Display.get_monitors]. You can use
// [method@Gdk.Display.get_monitor_at_surface] to find a particular
// monitor.
// parent: GObject.Object
Monitor :: struct {
	using _: gobject.Object,
}

// An event related to a pointer or touch device motion.
// parent: Event
MotionEvent :: struct {
	using _: Event,
}

// An event related to a pad-based device.
// parent: Event
PadEvent :: struct {
	using _: Event,
}

// An event related to the proximity of a tool to a device.
// parent: Event
ProximityEvent :: struct {
	using _: Event,
}

// An event related to a scrolling motion.
// parent: Event
ScrollEvent :: struct {
	using _: Event,
}

// Represents a collection of input devices that belong to a user.
// parent: GObject.Object
Seat :: struct {
	using _: gobject.Object,
}

// Base type for snapshot operations.
//
// The subclass of `GdkSnapshot` used by GTK is [GtkSnapshot](../gtk4/class.Snapshot.html).
// parent: GObject.Object
Snapshot :: struct {
	using _: gobject.Object,
}

// Represents a rectangular region on the screen.
//
// It’s a low-level object, used to implement high-level objects
// such as [GtkWindow](../gtk4/class.Window.html).
//
// The surfaces you see in practice are either [iface@Gdk.Toplevel] or
// [iface@Gdk.Popup], and those interfaces provide much of the required
// API to interact with these surfaces. Other, more specialized surface
// types exist, but you will rarely interact with them directly.
// parent: GObject.Object
Surface :: struct {
	using _: gobject.Object,
}

// Refers to pixel data in various forms.
//
// It is primarily meant for pixel data that will not change over
// multiple frames, and will be used for a long time.
//
// There are various ways to create `GdkTexture` objects from a
// [class@GdkPixbuf.Pixbuf], or from bytes stored in memory, a file, or a
// [struct@Gio.Resource].
//
// The ownership of the pixel data is transferred to the `GdkTexture`
// instance; you can only make a copy of it, via [method@Gdk.Texture.download].
//
// `GdkTexture` is an immutable object: That means you cannot change
// anything about it other than increasing the reference count via
// [method@GObject.Object.ref], and consequently, it is a threadsafe object.
//
// GDK provides a number of threadsafe texture loading functions:
// [ctor@Gdk.Texture.new_from_resource],
// [ctor@Gdk.Texture.new_from_bytes],
// [ctor@Gdk.Texture.new_from_file],
// [ctor@Gdk.Texture.new_from_filename],
// [ctor@Gdk.Texture.new_for_pixbuf]. Note that these are meant for loading
// icons and resources that are shipped with the toolkit or application. It
// is recommended that you use a dedicated image loading framework such as
// [glycin](https://lib.rs/crates/glycin), if you need to load untrusted image
// data.
// parent: GObject.Object
Texture :: struct {
	using _: gobject.Object,
}

// An event related to a touch-based device.
// parent: Event
TouchEvent :: struct {
	using _: Event,
}

// An event related to a gesture on a touchpad device.
//
// Unlike touchscreens, where the windowing system sends basic
// sequences of begin, update, end events, and leaves gesture
// recognition to the clients, touchpad gestures are typically
// processed by the system, resulting in these events.
// parent: Event
TouchpadEvent :: struct {
	using _: Event,
}

// Represents the platform-specific Vulkan draw context.
//
// `GdkVulkanContext`s are created for a surface using
// [method@Gdk.Surface.create_vulkan_context], and the context will match
// the characteristics of the surface.
//
// Support for `GdkVulkanContext` is platform-specific and context creation
// can fail, returning %NULL context.
// parent: DrawContext
VulkanContext :: struct {
	using _: DrawContext,
}

// An interface for tablet pad devices.
//
// It allows querying the features provided by the pad device.
//
// Tablet pads may contain one or more groups, each containing a subset
// of the buttons/rings/strips available. [method@Gdk.DevicePad.get_n_groups]
// can be used to obtain the number of groups, [method@Gdk.DevicePad.get_n_features]
// and [method@Gdk.DevicePad.get_feature_group] can be combined to find out
// the number of buttons/rings/strips the device has, and how are they grouped.
//
// Each of those groups have different modes, which may be used to map each
// individual pad feature to multiple actions. Only one mode is effective
// (current) for each given group, different groups may have different
// current modes. The number of available modes in a group can be found
// out through [method@Gdk.DevicePad.get_group_n_modes], and the current mode
// for a given group will be notified through events of type `GDK_PAD_GROUP_MODE`.
DevicePad :: struct {}

// A surface that is used during DND.
DragSurface :: struct {}

// An interface for content that can be painted.
//
// The content of a `GdkPaintable` can be painted anywhere at any size
// without requiring any sort of layout. The interface is inspired by
// similar concepts elsewhere, such as
// [ClutterContent](https://developer.gnome.org/clutter/stable/ClutterContent.html),
// [HTML/CSS Paint Sources](https://www.w3.org/TR/css-images-4/#paint-source),
// or [SVG Paint Servers](https://www.w3.org/TR/SVG2/pservers.html).
//
// A `GdkPaintable` can be snapshot at any time and size using
// [method@Gdk.Paintable.snapshot]. How the paintable interprets that size and
// if it scales or centers itself into the given rectangle is implementation
// defined, though if you are implementing a `GdkPaintable` and don't know what
// to do, it is suggested that you scale your paintable ignoring any potential
// aspect ratio.
//
// The contents that a `GdkPaintable` produces may depend on the [class@Gdk.Snapshot]
// passed to it. For example, paintables may decide to use more detailed images
// on higher resolution screens or when OpenGL is available. A `GdkPaintable`
// will however always produce the same output for the same snapshot.
//
// A `GdkPaintable` may change its contents, meaning that it will now produce
// a different output with the same snapshot. Once that happens, it will call
// [method@Gdk.Paintable.invalidate_contents] which will emit the
// [signal@Gdk.Paintable::invalidate-contents] signal. If a paintable is known
// to never change its contents, it will set the %GDK_PAINTABLE_STATIC_CONTENTS
// flag. If a consumer cannot deal with changing contents, it may call
// [method@Gdk.Paintable.get_current_image] which will return a static
// paintable and use that.
//
// A paintable can report an intrinsic (or preferred) size or aspect ratio it
// wishes to be rendered at, though it doesn't have to. Consumers of the interface
// can use this information to layout thepaintable appropriately. Just like the
// contents, the size of a paintable can change. A paintable will indicate this
// by calling [method@Gdk.Paintable.invalidate_size] which will emit the
// [signal@Gdk.Paintable::invalidate-size] signal. And just like for contents,
// if a paintable is known to never change its size, it will set the
// %GDK_PAINTABLE_STATIC_SIZE flag.
//
// Besides API for applications, there are some functions that are only
// useful for implementing subclasses and should not be used by applications:
// [method@Gdk.Paintable.invalidate_contents],
// [method@Gdk.Paintable.invalidate_size],
// [func@Gdk.Paintable.new_empty].
Paintable :: struct {}

// A surface that is attached to another surface.
//
// The `GdkPopup` is positioned relative to its parent surface.
//
// `GdkPopup`s are typically used to implement menus and similar popups.
// They can be modal, which is indicated by the [property@Gdk.Popup:autohide]
// property.
Popup :: struct {}

// A freestanding toplevel surface.
//
// The `GdkToplevel` interface provides useful APIs for interacting with
// the windowing system, such as controlling maximization and size of the
// surface, setting icons and transient parents for dialogs.
Toplevel :: struct {}

// Defines all possible DND actions.
//
// This can be used in [method@Gdk.Drop.status] messages when any drop
// can be accepted or a more specific drop method is not yet known.
ACTION_ALL :: 7
// The middle button.
BUTTON_MIDDLE :: 2
// The primary button. This is typically the left mouse button, or the
// right button in a left-handed setup.
BUTTON_PRIMARY :: 1
// The secondary button. This is typically the right mouse button, or the
// left button in a left-handed setup.
BUTTON_SECONDARY :: 3
// Represents the current time, and can be used anywhere a time is expected.
CURRENT_TIME :: 0
// Use this macro as the return value for continuing the propagation of
// an event handler.
EVENT_PROPAGATE :: false
// Use this macro as the return value for stopping the propagation of
// an event handler.
EVENT_STOP :: true
KEY_0 :: 48
KEY_1 :: 49
KEY_10ChannelsDown :: 268964281
KEY_10ChannelsUp :: 268964280
KEY_2 :: 50
KEY_3 :: 51
KEY_3270_AltCursor :: 64784
KEY_3270_Attn :: 64782
KEY_3270_BackTab :: 64773
KEY_3270_ChangeScreen :: 64793
KEY_3270_Copy :: 64789
KEY_3270_CursorBlink :: 64783
KEY_3270_CursorSelect :: 64796
KEY_3270_DeleteWord :: 64794
KEY_3270_Duplicate :: 64769
KEY_3270_Enter :: 64798
KEY_3270_EraseEOF :: 64774
KEY_3270_EraseInput :: 64775
KEY_3270_ExSelect :: 64795
KEY_3270_FieldMark :: 64770
KEY_3270_Ident :: 64787
KEY_3270_Jump :: 64786
KEY_3270_KeyClick :: 64785
KEY_3270_Left2 :: 64772
KEY_3270_PA1 :: 64778
KEY_3270_PA2 :: 64779
KEY_3270_PA3 :: 64780
KEY_3270_Play :: 64790
KEY_3270_PrintScreen :: 64797
KEY_3270_Quit :: 64777
KEY_3270_Record :: 64792
KEY_3270_Reset :: 64776
KEY_3270_Right2 :: 64771
KEY_3270_Rule :: 64788
KEY_3270_Setup :: 64791
KEY_3270_Test :: 64781
KEY_3DMode :: 268964463
KEY_4 :: 52
KEY_5 :: 53
KEY_6 :: 54
KEY_7 :: 55
KEY_8 :: 56
KEY_9 :: 57
KEY_A :: 65
KEY_AE :: 198
KEY_ALSToggle :: 268964400
KEY_Aacute :: 193
KEY_Abelowdot :: 16785056
KEY_Abreve :: 451
KEY_Abreveacute :: 16785070
KEY_Abrevebelowdot :: 16785078
KEY_Abrevegrave :: 16785072
KEY_Abrevehook :: 16785074
KEY_Abrevetilde :: 16785076
KEY_AccessX_Enable :: 65136
KEY_AccessX_Feedback_Enable :: 65137
KEY_Accessibility :: 268964430
KEY_Acircumflex :: 194
KEY_Acircumflexacute :: 16785060
KEY_Acircumflexbelowdot :: 16785068
KEY_Acircumflexgrave :: 16785062
KEY_Acircumflexhook :: 16785064
KEY_Acircumflextilde :: 16785066
KEY_AddFavorite :: 269025081
KEY_Addressbook :: 268964269
KEY_Adiaeresis :: 196
KEY_Agrave :: 192
KEY_Ahook :: 16785058
KEY_Alt_L :: 65513
KEY_Alt_R :: 65514
KEY_Amacron :: 960
KEY_Aogonek :: 417
KEY_AppSelect :: 268964420
KEY_ApplicationLeft :: 269025104
KEY_ApplicationRight :: 269025105
KEY_Arabic_0 :: 16778848
KEY_Arabic_1 :: 16778849
KEY_Arabic_2 :: 16778850
KEY_Arabic_3 :: 16778851
KEY_Arabic_4 :: 16778852
KEY_Arabic_5 :: 16778853
KEY_Arabic_6 :: 16778854
KEY_Arabic_7 :: 16778855
KEY_Arabic_8 :: 16778856
KEY_Arabic_9 :: 16778857
KEY_Arabic_ain :: 1497
KEY_Arabic_alef :: 1479
KEY_Arabic_alefmaksura :: 1513
KEY_Arabic_beh :: 1480
KEY_Arabic_comma :: 1452
KEY_Arabic_dad :: 1494
KEY_Arabic_dal :: 1487
KEY_Arabic_damma :: 1519
KEY_Arabic_dammatan :: 1516
KEY_Arabic_ddal :: 16778888
KEY_Arabic_farsi_yeh :: 16778956
KEY_Arabic_fatha :: 1518
KEY_Arabic_fathatan :: 1515
KEY_Arabic_feh :: 1505
KEY_Arabic_fullstop :: 16778964
KEY_Arabic_gaf :: 16778927
KEY_Arabic_ghain :: 1498
KEY_Arabic_ha :: 1511
KEY_Arabic_hah :: 1485
KEY_Arabic_hamza :: 1473
KEY_Arabic_hamza_above :: 16778836
KEY_Arabic_hamza_below :: 16778837
KEY_Arabic_hamzaonalef :: 1475
KEY_Arabic_hamzaonwaw :: 1476
KEY_Arabic_hamzaonyeh :: 1478
KEY_Arabic_hamzaunderalef :: 1477
KEY_Arabic_heh :: 1511
KEY_Arabic_heh_doachashmee :: 16778942
KEY_Arabic_heh_goal :: 16778945
KEY_Arabic_jeem :: 1484
KEY_Arabic_jeh :: 16778904
KEY_Arabic_kaf :: 1507
KEY_Arabic_kasra :: 1520
KEY_Arabic_kasratan :: 1517
KEY_Arabic_keheh :: 16778921
KEY_Arabic_khah :: 1486
KEY_Arabic_lam :: 1508
KEY_Arabic_madda_above :: 16778835
KEY_Arabic_maddaonalef :: 1474
KEY_Arabic_meem :: 1509
KEY_Arabic_noon :: 1510
KEY_Arabic_noon_ghunna :: 16778938
KEY_Arabic_peh :: 16778878
KEY_Arabic_percent :: 16778858
KEY_Arabic_qaf :: 1506
KEY_Arabic_question_mark :: 1471
KEY_Arabic_ra :: 1489
KEY_Arabic_rreh :: 16778897
KEY_Arabic_sad :: 1493
KEY_Arabic_seen :: 1491
KEY_Arabic_semicolon :: 1467
KEY_Arabic_shadda :: 1521
KEY_Arabic_sheen :: 1492
KEY_Arabic_sukun :: 1522
KEY_Arabic_superscript_alef :: 16778864
KEY_Arabic_switch :: 65406
KEY_Arabic_tah :: 1495
KEY_Arabic_tatweel :: 1504
KEY_Arabic_tcheh :: 16778886
KEY_Arabic_teh :: 1482
KEY_Arabic_tehmarbuta :: 1481
KEY_Arabic_thal :: 1488
KEY_Arabic_theh :: 1483
KEY_Arabic_tteh :: 16778873
KEY_Arabic_veh :: 16778916
KEY_Arabic_waw :: 1512
KEY_Arabic_yeh :: 1514
KEY_Arabic_yeh_baree :: 16778962
KEY_Arabic_zah :: 1496
KEY_Arabic_zain :: 1490
KEY_Aring :: 197
KEY_Armenian_AT :: 16778552
KEY_Armenian_AYB :: 16778545
KEY_Armenian_BEN :: 16778546
KEY_Armenian_CHA :: 16778569
KEY_Armenian_DA :: 16778548
KEY_Armenian_DZA :: 16778561
KEY_Armenian_E :: 16778551
KEY_Armenian_FE :: 16778582
KEY_Armenian_GHAT :: 16778562
KEY_Armenian_GIM :: 16778547
KEY_Armenian_HI :: 16778565
KEY_Armenian_HO :: 16778560
KEY_Armenian_INI :: 16778555
KEY_Armenian_JE :: 16778571
KEY_Armenian_KE :: 16778580
KEY_Armenian_KEN :: 16778559
KEY_Armenian_KHE :: 16778557
KEY_Armenian_LYUN :: 16778556
KEY_Armenian_MEN :: 16778564
KEY_Armenian_NU :: 16778566
KEY_Armenian_O :: 16778581
KEY_Armenian_PE :: 16778570
KEY_Armenian_PYUR :: 16778579
KEY_Armenian_RA :: 16778572
KEY_Armenian_RE :: 16778576
KEY_Armenian_SE :: 16778573
KEY_Armenian_SHA :: 16778567
KEY_Armenian_TCHE :: 16778563
KEY_Armenian_TO :: 16778553
KEY_Armenian_TSA :: 16778558
KEY_Armenian_TSO :: 16778577
KEY_Armenian_TYUN :: 16778575
KEY_Armenian_VEV :: 16778574
KEY_Armenian_VO :: 16778568
KEY_Armenian_VYUN :: 16778578
KEY_Armenian_YECH :: 16778549
KEY_Armenian_ZA :: 16778550
KEY_Armenian_ZHE :: 16778554
KEY_Armenian_accent :: 16778587
KEY_Armenian_amanak :: 16778588
KEY_Armenian_apostrophe :: 16778586
KEY_Armenian_at :: 16778600
KEY_Armenian_ayb :: 16778593
KEY_Armenian_ben :: 16778594
KEY_Armenian_but :: 16778589
KEY_Armenian_cha :: 16778617
KEY_Armenian_da :: 16778596
KEY_Armenian_dza :: 16778609
KEY_Armenian_e :: 16778599
KEY_Armenian_exclam :: 16778588
KEY_Armenian_fe :: 16778630
KEY_Armenian_full_stop :: 16778633
KEY_Armenian_ghat :: 16778610
KEY_Armenian_gim :: 16778595
KEY_Armenian_hi :: 16778613
KEY_Armenian_ho :: 16778608
KEY_Armenian_hyphen :: 16778634
KEY_Armenian_ini :: 16778603
KEY_Armenian_je :: 16778619
KEY_Armenian_ke :: 16778628
KEY_Armenian_ken :: 16778607
KEY_Armenian_khe :: 16778605
KEY_Armenian_ligature_ew :: 16778631
KEY_Armenian_lyun :: 16778604
KEY_Armenian_men :: 16778612
KEY_Armenian_nu :: 16778614
KEY_Armenian_o :: 16778629
KEY_Armenian_paruyk :: 16778590
KEY_Armenian_pe :: 16778618
KEY_Armenian_pyur :: 16778627
KEY_Armenian_question :: 16778590
KEY_Armenian_ra :: 16778620
KEY_Armenian_re :: 16778624
KEY_Armenian_se :: 16778621
KEY_Armenian_separation_mark :: 16778589
KEY_Armenian_sha :: 16778615
KEY_Armenian_shesht :: 16778587
KEY_Armenian_tche :: 16778611
KEY_Armenian_to :: 16778601
KEY_Armenian_tsa :: 16778606
KEY_Armenian_tso :: 16778625
KEY_Armenian_tyun :: 16778623
KEY_Armenian_verjaket :: 16778633
KEY_Armenian_vev :: 16778622
KEY_Armenian_vo :: 16778616
KEY_Armenian_vyun :: 16778626
KEY_Armenian_yech :: 16778597
KEY_Armenian_yentamna :: 16778634
KEY_Armenian_za :: 16778598
KEY_Armenian_zhe :: 16778602
KEY_AspectRatio :: 268964215
KEY_Assistant :: 268964423
KEY_Atilde :: 195
KEY_AttendantOff :: 268964380
KEY_AttendantOn :: 268964379
KEY_AttendantToggle :: 268964381
KEY_AudibleBell_Enable :: 65146
KEY_Audio :: 268964232
KEY_AudioCycleTrack :: 269025179
KEY_AudioDesc :: 268964462
KEY_AudioForward :: 269025175
KEY_AudioLowerVolume :: 269025041
KEY_AudioMedia :: 269025074
KEY_AudioMicMute :: 269025202
KEY_AudioMute :: 269025042
KEY_AudioNext :: 269025047
KEY_AudioPause :: 269025073
KEY_AudioPlay :: 269025044
KEY_AudioPreset :: 269025206
KEY_AudioPrev :: 269025046
KEY_AudioRaiseVolume :: 269025043
KEY_AudioRandomPlay :: 269025177
KEY_AudioRecord :: 269025052
KEY_AudioRepeat :: 269025176
KEY_AudioRewind :: 269025086
KEY_AudioStop :: 269025045
KEY_AutopilotEngageToggle :: 268964477
KEY_Away :: 269025165
KEY_B :: 66
KEY_Babovedot :: 16784898
KEY_Back :: 269025062
KEY_BackForward :: 269025087
KEY_BackSpace :: 65288
KEY_Battery :: 269025171
KEY_Begin :: 65368
KEY_Blue :: 269025190
KEY_Bluetooth :: 269025172
KEY_Book :: 269025106
KEY_BounceKeys_Enable :: 65140
KEY_Break :: 65387
KEY_BrightnessAdjust :: 269025083
KEY_BrightnessAuto :: 268964084
KEY_BrightnessMax :: 268964433
KEY_BrightnessMin :: 268964432
KEY_Buttonconfig :: 268964416
KEY_Byelorussian_SHORTU :: 1726
KEY_Byelorussian_shortu :: 1710
KEY_C :: 67
KEY_CD :: 269025107
KEY_CH :: 65186
KEY_C_H :: 65189
KEY_C_h :: 65188
KEY_Cabovedot :: 709
KEY_Cacute :: 454
KEY_Calculator :: 269025053
KEY_Calendar :: 269025056
KEY_CameraAccessDisable :: 268964428
KEY_CameraAccessEnable :: 268964427
KEY_CameraAccessToggle :: 268964429
KEY_CameraDown :: 268964376
KEY_CameraFocus :: 268964368
KEY_CameraLeft :: 268964377
KEY_CameraRight :: 268964378
KEY_CameraUp :: 268964375
KEY_CameraZoomIn :: 268964373
KEY_CameraZoomOut :: 268964374
KEY_Cancel :: 65385
KEY_Caps_Lock :: 65509
KEY_Ccaron :: 456
KEY_Ccedilla :: 199
KEY_Ccircumflex :: 710
KEY_Ch :: 65185
KEY_ChannelDown :: 268964243
KEY_ChannelUp :: 268964242
KEY_Clear :: 65291
KEY_ClearGrab :: 269024801
KEY_ClearvuSonar :: 268964486
KEY_Close :: 269025110
KEY_Codeinput :: 65335
KEY_ColonSign :: 16785569
KEY_Community :: 269025085
KEY_ContextMenu :: 268964278
KEY_ContrastAdjust :: 269025058
KEY_ControlPanel :: 268964419
KEY_Control_L :: 65507
KEY_Control_R :: 65508
KEY_Copy :: 269025111
KEY_CruzeiroSign :: 16785570
KEY_Cut :: 269025112
KEY_CycleAngle :: 269025180
KEY_Cyrillic_A :: 1761
KEY_Cyrillic_BE :: 1762
KEY_Cyrillic_CHE :: 1790
KEY_Cyrillic_CHE_descender :: 16778422
KEY_Cyrillic_CHE_vertstroke :: 16778424
KEY_Cyrillic_DE :: 1764
KEY_Cyrillic_DZHE :: 1727
KEY_Cyrillic_E :: 1788
KEY_Cyrillic_EF :: 1766
KEY_Cyrillic_EL :: 1772
KEY_Cyrillic_EM :: 1773
KEY_Cyrillic_EN :: 1774
KEY_Cyrillic_EN_descender :: 16778402
KEY_Cyrillic_ER :: 1778
KEY_Cyrillic_ES :: 1779
KEY_Cyrillic_GHE :: 1767
KEY_Cyrillic_GHE_bar :: 16778386
KEY_Cyrillic_HA :: 1768
KEY_Cyrillic_HARDSIGN :: 1791
KEY_Cyrillic_HA_descender :: 16778418
KEY_Cyrillic_I :: 1769
KEY_Cyrillic_IE :: 1765
KEY_Cyrillic_IO :: 1715
KEY_Cyrillic_I_macron :: 16778466
KEY_Cyrillic_JE :: 1720
KEY_Cyrillic_KA :: 1771
KEY_Cyrillic_KA_descender :: 16778394
KEY_Cyrillic_KA_vertstroke :: 16778396
KEY_Cyrillic_LJE :: 1721
KEY_Cyrillic_NJE :: 1722
KEY_Cyrillic_O :: 1775
KEY_Cyrillic_O_bar :: 16778472
KEY_Cyrillic_PE :: 1776
KEY_Cyrillic_SCHWA :: 16778456
KEY_Cyrillic_SHA :: 1787
KEY_Cyrillic_SHCHA :: 1789
KEY_Cyrillic_SHHA :: 16778426
KEY_Cyrillic_SHORTI :: 1770
KEY_Cyrillic_SOFTSIGN :: 1784
KEY_Cyrillic_TE :: 1780
KEY_Cyrillic_TSE :: 1763
KEY_Cyrillic_U :: 1781
KEY_Cyrillic_U_macron :: 16778478
KEY_Cyrillic_U_straight :: 16778414
KEY_Cyrillic_U_straight_bar :: 16778416
KEY_Cyrillic_VE :: 1783
KEY_Cyrillic_YA :: 1777
KEY_Cyrillic_YERU :: 1785
KEY_Cyrillic_YU :: 1760
KEY_Cyrillic_ZE :: 1786
KEY_Cyrillic_ZHE :: 1782
KEY_Cyrillic_ZHE_descender :: 16778390
KEY_Cyrillic_a :: 1729
KEY_Cyrillic_be :: 1730
KEY_Cyrillic_che :: 1758
KEY_Cyrillic_che_descender :: 16778423
KEY_Cyrillic_che_vertstroke :: 16778425
KEY_Cyrillic_de :: 1732
KEY_Cyrillic_dzhe :: 1711
KEY_Cyrillic_e :: 1756
KEY_Cyrillic_ef :: 1734
KEY_Cyrillic_el :: 1740
KEY_Cyrillic_em :: 1741
KEY_Cyrillic_en :: 1742
KEY_Cyrillic_en_descender :: 16778403
KEY_Cyrillic_er :: 1746
KEY_Cyrillic_es :: 1747
KEY_Cyrillic_ghe :: 1735
KEY_Cyrillic_ghe_bar :: 16778387
KEY_Cyrillic_ha :: 1736
KEY_Cyrillic_ha_descender :: 16778419
KEY_Cyrillic_hardsign :: 1759
KEY_Cyrillic_i :: 1737
KEY_Cyrillic_i_macron :: 16778467
KEY_Cyrillic_ie :: 1733
KEY_Cyrillic_io :: 1699
KEY_Cyrillic_je :: 1704
KEY_Cyrillic_ka :: 1739
KEY_Cyrillic_ka_descender :: 16778395
KEY_Cyrillic_ka_vertstroke :: 16778397
KEY_Cyrillic_lje :: 1705
KEY_Cyrillic_nje :: 1706
KEY_Cyrillic_o :: 1743
KEY_Cyrillic_o_bar :: 16778473
KEY_Cyrillic_pe :: 1744
KEY_Cyrillic_schwa :: 16778457
KEY_Cyrillic_sha :: 1755
KEY_Cyrillic_shcha :: 1757
KEY_Cyrillic_shha :: 16778427
KEY_Cyrillic_shorti :: 1738
KEY_Cyrillic_softsign :: 1752
KEY_Cyrillic_te :: 1748
KEY_Cyrillic_tse :: 1731
KEY_Cyrillic_u :: 1749
KEY_Cyrillic_u_macron :: 16778479
KEY_Cyrillic_u_straight :: 16778415
KEY_Cyrillic_u_straight_bar :: 16778417
KEY_Cyrillic_ve :: 1751
KEY_Cyrillic_ya :: 1745
KEY_Cyrillic_yeru :: 1753
KEY_Cyrillic_yu :: 1728
KEY_Cyrillic_ze :: 1754
KEY_Cyrillic_zhe :: 1750
KEY_Cyrillic_zhe_descender :: 16778391
KEY_D :: 68
KEY_DOS :: 269025114
KEY_DVD :: 268964229
KEY_Dabovedot :: 16784906
KEY_Data :: 268964471
KEY_Database :: 268964266
KEY_Dcaron :: 463
KEY_Delete :: 65535
KEY_Dictate :: 268964426
KEY_Display :: 269025113
KEY_DisplayOff :: 268964085
KEY_DisplayToggle :: 268964271
KEY_DoNotDisturb :: 268964431
KEY_Documents :: 269025115
KEY_DongSign :: 16785579
KEY_Down :: 65364
KEY_Dstroke :: 464
KEY_DualRangeRadar :: 268964483
KEY_E :: 69
KEY_ENG :: 957
KEY_ETH :: 208
KEY_EZH :: 16777655
KEY_Eabovedot :: 972
KEY_Eacute :: 201
KEY_Ebelowdot :: 16785080
KEY_Ecaron :: 460
KEY_Ecircumflex :: 202
KEY_Ecircumflexacute :: 16785086
KEY_Ecircumflexbelowdot :: 16785094
KEY_Ecircumflexgrave :: 16785088
KEY_Ecircumflexhook :: 16785090
KEY_Ecircumflextilde :: 16785092
KEY_EcuSign :: 16785568
KEY_Ediaeresis :: 203
KEY_Editor :: 268964262
KEY_Egrave :: 200
KEY_Ehook :: 16785082
KEY_Eisu_Shift :: 65327
KEY_Eisu_toggle :: 65328
KEY_Eject :: 269025068
KEY_Emacron :: 938
KEY_EmojiPicker :: 268964425
KEY_End :: 65367
KEY_Eogonek :: 458
KEY_Escape :: 65307
KEY_Eth :: 208
KEY_Etilde :: 16785084
KEY_EuroSign :: 8364
KEY_Excel :: 269025116
KEY_Execute :: 65378
KEY_Explorer :: 269025117
KEY_F :: 70
KEY_F1 :: 65470
KEY_F10 :: 65479
KEY_F11 :: 65480
KEY_F12 :: 65481
KEY_F13 :: 65482
KEY_F14 :: 65483
KEY_F15 :: 65484
KEY_F16 :: 65485
KEY_F17 :: 65486
KEY_F18 :: 65487
KEY_F19 :: 65488
KEY_F2 :: 65471
KEY_F20 :: 65489
KEY_F21 :: 65490
KEY_F22 :: 65491
KEY_F23 :: 65492
KEY_F24 :: 65493
KEY_F25 :: 65494
KEY_F26 :: 65495
KEY_F27 :: 65496
KEY_F28 :: 65497
KEY_F29 :: 65498
KEY_F3 :: 65472
KEY_F30 :: 65499
KEY_F31 :: 65500
KEY_F32 :: 65501
KEY_F33 :: 65502
KEY_F34 :: 65503
KEY_F35 :: 65504
KEY_F4 :: 65473
KEY_F5 :: 65474
KEY_F6 :: 65475
KEY_F7 :: 65476
KEY_F8 :: 65477
KEY_F9 :: 65478
KEY_FFrancSign :: 16785571
KEY_Fabovedot :: 16784926
KEY_Farsi_0 :: 16778992
KEY_Farsi_1 :: 16778993
KEY_Farsi_2 :: 16778994
KEY_Farsi_3 :: 16778995
KEY_Farsi_4 :: 16778996
KEY_Farsi_5 :: 16778997
KEY_Farsi_6 :: 16778998
KEY_Farsi_7 :: 16778999
KEY_Farsi_8 :: 16779000
KEY_Farsi_9 :: 16779001
KEY_Farsi_yeh :: 16778956
KEY_FastReverse :: 268964469
KEY_Favorites :: 269025072
KEY_Finance :: 269025084
KEY_Find :: 65384
KEY_First_Virtual_Screen :: 65232
KEY_FishingChart :: 268964481
KEY_Fn :: 268964304
KEY_FnRightShift :: 268964325
KEY_Fn_Esc :: 268964305
KEY_Forward :: 269025063
KEY_FrameBack :: 269025181
KEY_FrameForward :: 269025182
KEY_FullScreen :: 269025208
KEY_G :: 71
KEY_Gabovedot :: 725
KEY_Game :: 269025118
KEY_Gbreve :: 683
KEY_Gcaron :: 16777702
KEY_Gcedilla :: 939
KEY_Gcircumflex :: 728
KEY_Georgian_an :: 16781520
KEY_Georgian_ban :: 16781521
KEY_Georgian_can :: 16781546
KEY_Georgian_char :: 16781549
KEY_Georgian_chin :: 16781545
KEY_Georgian_cil :: 16781548
KEY_Georgian_don :: 16781523
KEY_Georgian_en :: 16781524
KEY_Georgian_fi :: 16781558
KEY_Georgian_gan :: 16781522
KEY_Georgian_ghan :: 16781542
KEY_Georgian_hae :: 16781552
KEY_Georgian_har :: 16781556
KEY_Georgian_he :: 16781553
KEY_Georgian_hie :: 16781554
KEY_Georgian_hoe :: 16781557
KEY_Georgian_in :: 16781528
KEY_Georgian_jhan :: 16781551
KEY_Georgian_jil :: 16781547
KEY_Georgian_kan :: 16781529
KEY_Georgian_khar :: 16781541
KEY_Georgian_las :: 16781530
KEY_Georgian_man :: 16781531
KEY_Georgian_nar :: 16781532
KEY_Georgian_on :: 16781533
KEY_Georgian_par :: 16781534
KEY_Georgian_phar :: 16781540
KEY_Georgian_qar :: 16781543
KEY_Georgian_rae :: 16781536
KEY_Georgian_san :: 16781537
KEY_Georgian_shin :: 16781544
KEY_Georgian_tan :: 16781527
KEY_Georgian_tar :: 16781538
KEY_Georgian_un :: 16781539
KEY_Georgian_vin :: 16781525
KEY_Georgian_we :: 16781555
KEY_Georgian_xan :: 16781550
KEY_Georgian_zen :: 16781526
KEY_Georgian_zhar :: 16781535
KEY_Go :: 269025119
KEY_GraphicsEditor :: 268964264
KEY_Greek_ALPHA :: 1985
KEY_Greek_ALPHAaccent :: 1953
KEY_Greek_BETA :: 1986
KEY_Greek_CHI :: 2007
KEY_Greek_DELTA :: 1988
KEY_Greek_EPSILON :: 1989
KEY_Greek_EPSILONaccent :: 1954
KEY_Greek_ETA :: 1991
KEY_Greek_ETAaccent :: 1955
KEY_Greek_GAMMA :: 1987
KEY_Greek_IOTA :: 1993
KEY_Greek_IOTAaccent :: 1956
KEY_Greek_IOTAdiaeresis :: 1957
KEY_Greek_IOTAdieresis :: 1957
KEY_Greek_KAPPA :: 1994
KEY_Greek_LAMBDA :: 1995
KEY_Greek_LAMDA :: 1995
KEY_Greek_MU :: 1996
KEY_Greek_NU :: 1997
KEY_Greek_OMEGA :: 2009
KEY_Greek_OMEGAaccent :: 1963
KEY_Greek_OMICRON :: 1999
KEY_Greek_OMICRONaccent :: 1959
KEY_Greek_PHI :: 2006
KEY_Greek_PI :: 2000
KEY_Greek_PSI :: 2008
KEY_Greek_RHO :: 2001
KEY_Greek_SIGMA :: 2002
KEY_Greek_TAU :: 2004
KEY_Greek_THETA :: 1992
KEY_Greek_UPSILON :: 2005
KEY_Greek_UPSILONaccent :: 1960
KEY_Greek_UPSILONdieresis :: 1961
KEY_Greek_XI :: 1998
KEY_Greek_ZETA :: 1990
KEY_Greek_accentdieresis :: 1966
KEY_Greek_alpha :: 2017
KEY_Greek_alphaaccent :: 1969
KEY_Greek_beta :: 2018
KEY_Greek_chi :: 2039
KEY_Greek_delta :: 2020
KEY_Greek_epsilon :: 2021
KEY_Greek_epsilonaccent :: 1970
KEY_Greek_eta :: 2023
KEY_Greek_etaaccent :: 1971
KEY_Greek_finalsmallsigma :: 2035
KEY_Greek_gamma :: 2019
KEY_Greek_horizbar :: 1967
KEY_Greek_iota :: 2025
KEY_Greek_iotaaccent :: 1972
KEY_Greek_iotaaccentdieresis :: 1974
KEY_Greek_iotadieresis :: 1973
KEY_Greek_kappa :: 2026
KEY_Greek_lambda :: 2027
KEY_Greek_lamda :: 2027
KEY_Greek_mu :: 2028
KEY_Greek_nu :: 2029
KEY_Greek_omega :: 2041
KEY_Greek_omegaaccent :: 1979
KEY_Greek_omicron :: 2031
KEY_Greek_omicronaccent :: 1975
KEY_Greek_phi :: 2038
KEY_Greek_pi :: 2032
KEY_Greek_psi :: 2040
KEY_Greek_rho :: 2033
KEY_Greek_sigma :: 2034
KEY_Greek_switch :: 65406
KEY_Greek_tau :: 2036
KEY_Greek_theta :: 2024
KEY_Greek_upsilon :: 2037
KEY_Greek_upsilonaccent :: 1976
KEY_Greek_upsilonaccentdieresis :: 1978
KEY_Greek_upsilondieresis :: 1977
KEY_Greek_xi :: 2030
KEY_Greek_zeta :: 2022
KEY_Green :: 269025188
KEY_H :: 72
KEY_Hangul :: 65329
KEY_Hangul_A :: 3775
KEY_Hangul_AE :: 3776
KEY_Hangul_AraeA :: 3830
KEY_Hangul_AraeAE :: 3831
KEY_Hangul_Banja :: 65337
KEY_Hangul_Cieuc :: 3770
KEY_Hangul_Codeinput :: 65335
KEY_Hangul_Dikeud :: 3751
KEY_Hangul_E :: 3780
KEY_Hangul_EO :: 3779
KEY_Hangul_EU :: 3793
KEY_Hangul_End :: 65331
KEY_Hangul_Hanja :: 65332
KEY_Hangul_Hieuh :: 3774
KEY_Hangul_I :: 3795
KEY_Hangul_Ieung :: 3767
KEY_Hangul_J_Cieuc :: 3818
KEY_Hangul_J_Dikeud :: 3802
KEY_Hangul_J_Hieuh :: 3822
KEY_Hangul_J_Ieung :: 3816
KEY_Hangul_J_Jieuj :: 3817
KEY_Hangul_J_Khieuq :: 3819
KEY_Hangul_J_Kiyeog :: 3796
KEY_Hangul_J_KiyeogSios :: 3798
KEY_Hangul_J_KkogjiDalrinIeung :: 3833
KEY_Hangul_J_Mieum :: 3811
KEY_Hangul_J_Nieun :: 3799
KEY_Hangul_J_NieunHieuh :: 3801
KEY_Hangul_J_NieunJieuj :: 3800
KEY_Hangul_J_PanSios :: 3832
KEY_Hangul_J_Phieuf :: 3821
KEY_Hangul_J_Pieub :: 3812
KEY_Hangul_J_PieubSios :: 3813
KEY_Hangul_J_Rieul :: 3803
KEY_Hangul_J_RieulHieuh :: 3810
KEY_Hangul_J_RieulKiyeog :: 3804
KEY_Hangul_J_RieulMieum :: 3805
KEY_Hangul_J_RieulPhieuf :: 3809
KEY_Hangul_J_RieulPieub :: 3806
KEY_Hangul_J_RieulSios :: 3807
KEY_Hangul_J_RieulTieut :: 3808
KEY_Hangul_J_Sios :: 3814
KEY_Hangul_J_SsangKiyeog :: 3797
KEY_Hangul_J_SsangSios :: 3815
KEY_Hangul_J_Tieut :: 3820
KEY_Hangul_J_YeorinHieuh :: 3834
KEY_Hangul_Jamo :: 65333
KEY_Hangul_Jeonja :: 65336
KEY_Hangul_Jieuj :: 3768
KEY_Hangul_Khieuq :: 3771
KEY_Hangul_Kiyeog :: 3745
KEY_Hangul_KiyeogSios :: 3747
KEY_Hangul_KkogjiDalrinIeung :: 3827
KEY_Hangul_Mieum :: 3761
KEY_Hangul_MultipleCandidate :: 65341
KEY_Hangul_Nieun :: 3748
KEY_Hangul_NieunHieuh :: 3750
KEY_Hangul_NieunJieuj :: 3749
KEY_Hangul_O :: 3783
KEY_Hangul_OE :: 3786
KEY_Hangul_PanSios :: 3826
KEY_Hangul_Phieuf :: 3773
KEY_Hangul_Pieub :: 3762
KEY_Hangul_PieubSios :: 3764
KEY_Hangul_PostHanja :: 65339
KEY_Hangul_PreHanja :: 65338
KEY_Hangul_PreviousCandidate :: 65342
KEY_Hangul_Rieul :: 3753
KEY_Hangul_RieulHieuh :: 3760
KEY_Hangul_RieulKiyeog :: 3754
KEY_Hangul_RieulMieum :: 3755
KEY_Hangul_RieulPhieuf :: 3759
KEY_Hangul_RieulPieub :: 3756
KEY_Hangul_RieulSios :: 3757
KEY_Hangul_RieulTieut :: 3758
KEY_Hangul_RieulYeorinHieuh :: 3823
KEY_Hangul_Romaja :: 65334
KEY_Hangul_SingleCandidate :: 65340
KEY_Hangul_Sios :: 3765
KEY_Hangul_Special :: 65343
KEY_Hangul_SsangDikeud :: 3752
KEY_Hangul_SsangJieuj :: 3769
KEY_Hangul_SsangKiyeog :: 3746
KEY_Hangul_SsangPieub :: 3763
KEY_Hangul_SsangSios :: 3766
KEY_Hangul_Start :: 65330
KEY_Hangul_SunkyeongeumMieum :: 3824
KEY_Hangul_SunkyeongeumPhieuf :: 3828
KEY_Hangul_SunkyeongeumPieub :: 3825
KEY_Hangul_Tieut :: 3772
KEY_Hangul_U :: 3788
KEY_Hangul_WA :: 3784
KEY_Hangul_WAE :: 3785
KEY_Hangul_WE :: 3790
KEY_Hangul_WEO :: 3789
KEY_Hangul_WI :: 3791
KEY_Hangul_YA :: 3777
KEY_Hangul_YAE :: 3778
KEY_Hangul_YE :: 3782
KEY_Hangul_YEO :: 3781
KEY_Hangul_YI :: 3794
KEY_Hangul_YO :: 3787
KEY_Hangul_YU :: 3792
KEY_Hangul_YeorinHieuh :: 3829
KEY_Hangul_switch :: 65406
KEY_HangupPhone :: 268964286
KEY_Hankaku :: 65321
KEY_Hcircumflex :: 678
KEY_Hebrew_switch :: 65406
KEY_Help :: 65386
KEY_Henkan :: 65315
KEY_Henkan_Mode :: 65315
KEY_Hibernate :: 269025192
KEY_Hiragana :: 65317
KEY_Hiragana_Katakana :: 65319
KEY_History :: 269025079
KEY_Home :: 65360
KEY_HomePage :: 269025048
KEY_HotLinks :: 269025082
KEY_Hstroke :: 673
KEY_Hyper_L :: 65517
KEY_Hyper_R :: 65518
KEY_I :: 73
KEY_ISO_Center_Object :: 65075
KEY_ISO_Continuous_Underline :: 65072
KEY_ISO_Discontinuous_Underline :: 65073
KEY_ISO_Emphasize :: 65074
KEY_ISO_Enter :: 65076
KEY_ISO_Fast_Cursor_Down :: 65071
KEY_ISO_Fast_Cursor_Left :: 65068
KEY_ISO_Fast_Cursor_Right :: 65069
KEY_ISO_Fast_Cursor_Up :: 65070
KEY_ISO_First_Group :: 65036
KEY_ISO_First_Group_Lock :: 65037
KEY_ISO_Group_Latch :: 65030
KEY_ISO_Group_Lock :: 65031
KEY_ISO_Group_Shift :: 65406
KEY_ISO_Last_Group :: 65038
KEY_ISO_Last_Group_Lock :: 65039
KEY_ISO_Left_Tab :: 65056
KEY_ISO_Level2_Latch :: 65026
KEY_ISO_Level3_Latch :: 65028
KEY_ISO_Level3_Lock :: 65029
KEY_ISO_Level3_Shift :: 65027
KEY_ISO_Level5_Latch :: 65042
KEY_ISO_Level5_Lock :: 65043
KEY_ISO_Level5_Shift :: 65041
KEY_ISO_Lock :: 65025
KEY_ISO_Move_Line_Down :: 65058
KEY_ISO_Move_Line_Up :: 65057
KEY_ISO_Next_Group :: 65032
KEY_ISO_Next_Group_Lock :: 65033
KEY_ISO_Partial_Line_Down :: 65060
KEY_ISO_Partial_Line_Up :: 65059
KEY_ISO_Partial_Space_Left :: 65061
KEY_ISO_Partial_Space_Right :: 65062
KEY_ISO_Prev_Group :: 65034
KEY_ISO_Prev_Group_Lock :: 65035
KEY_ISO_Release_Both_Margins :: 65067
KEY_ISO_Release_Margin_Left :: 65065
KEY_ISO_Release_Margin_Right :: 65066
KEY_ISO_Set_Margin_Left :: 65063
KEY_ISO_Set_Margin_Right :: 65064
KEY_Iabovedot :: 681
KEY_Iacute :: 205
KEY_Ibelowdot :: 16785098
KEY_Ibreve :: 16777516
KEY_Icircumflex :: 206
KEY_Idiaeresis :: 207
KEY_Igrave :: 204
KEY_Ihook :: 16785096
KEY_Imacron :: 975
KEY_Images :: 268964282
KEY_Info :: 268964198
KEY_Insert :: 65379
KEY_Iogonek :: 967
KEY_Itilde :: 933
KEY_J :: 74
KEY_Jcircumflex :: 684
KEY_Journal :: 268964418
KEY_K :: 75
KEY_KP_0 :: 65456
KEY_KP_1 :: 65457
KEY_KP_2 :: 65458
KEY_KP_3 :: 65459
KEY_KP_4 :: 65460
KEY_KP_5 :: 65461
KEY_KP_6 :: 65462
KEY_KP_7 :: 65463
KEY_KP_8 :: 65464
KEY_KP_9 :: 65465
KEY_KP_Add :: 65451
KEY_KP_Begin :: 65437
KEY_KP_Decimal :: 65454
KEY_KP_Delete :: 65439
KEY_KP_Divide :: 65455
KEY_KP_Down :: 65433
KEY_KP_End :: 65436
KEY_KP_Enter :: 65421
KEY_KP_Equal :: 65469
KEY_KP_F1 :: 65425
KEY_KP_F2 :: 65426
KEY_KP_F3 :: 65427
KEY_KP_F4 :: 65428
KEY_KP_Home :: 65429
KEY_KP_Insert :: 65438
KEY_KP_Left :: 65430
KEY_KP_Multiply :: 65450
KEY_KP_Next :: 65435
KEY_KP_Page_Down :: 65435
KEY_KP_Page_Up :: 65434
KEY_KP_Prior :: 65434
KEY_KP_Right :: 65432
KEY_KP_Separator :: 65452
KEY_KP_Space :: 65408
KEY_KP_Subtract :: 65453
KEY_KP_Tab :: 65417
KEY_KP_Up :: 65431
KEY_Kana_Lock :: 65325
KEY_Kana_Shift :: 65326
KEY_Kanji :: 65313
KEY_Kanji_Bangou :: 65335
KEY_Katakana :: 65318
KEY_KbdBrightnessDown :: 269025030
KEY_KbdBrightnessUp :: 269025029
KEY_KbdInputAssistAccept :: 268964452
KEY_KbdInputAssistCancel :: 268964453
KEY_KbdInputAssistNext :: 268964449
KEY_KbdInputAssistNextgroup :: 268964451
KEY_KbdInputAssistPrev :: 268964448
KEY_KbdInputAssistPrevgroup :: 268964450
KEY_KbdLcdMenu1 :: 268964536
KEY_KbdLcdMenu2 :: 268964537
KEY_KbdLcdMenu3 :: 268964538
KEY_KbdLcdMenu4 :: 268964539
KEY_KbdLcdMenu5 :: 268964540
KEY_KbdLightOnOff :: 269025028
KEY_Kcedilla :: 979
KEY_Keyboard :: 269025203
KEY_Korean_Won :: 3839
KEY_L :: 76
KEY_L1 :: 65480
KEY_L10 :: 65489
KEY_L2 :: 65481
KEY_L3 :: 65482
KEY_L4 :: 65483
KEY_L5 :: 65484
KEY_L6 :: 65485
KEY_L7 :: 65486
KEY_L8 :: 65487
KEY_L9 :: 65488
KEY_Lacute :: 453
KEY_Last_Virtual_Screen :: 65236
KEY_Launch0 :: 269025088
KEY_Launch1 :: 269025089
KEY_Launch2 :: 269025090
KEY_Launch3 :: 269025091
KEY_Launch4 :: 269025092
KEY_Launch5 :: 269025093
KEY_Launch6 :: 269025094
KEY_Launch7 :: 269025095
KEY_Launch8 :: 269025096
KEY_Launch9 :: 269025097
KEY_LaunchA :: 269025098
KEY_LaunchB :: 269025099
KEY_LaunchC :: 269025100
KEY_LaunchD :: 269025101
KEY_LaunchE :: 269025102
KEY_LaunchF :: 269025103
KEY_Lbelowdot :: 16784950
KEY_Lcaron :: 421
KEY_Lcedilla :: 934
KEY_Left :: 65361
KEY_LeftDown :: 268964457
KEY_LeftUp :: 268964456
KEY_LightBulb :: 269025077
KEY_LightsToggle :: 268964382
KEY_Linefeed :: 65290
KEY_LiraSign :: 16785572
KEY_LogGrabInfo :: 269024805
KEY_LogOff :: 269025121
KEY_LogWindowTree :: 269024804
KEY_Lstroke :: 419
KEY_M :: 77
KEY_Mabovedot :: 16784960
KEY_Macedonia_DSE :: 1717
KEY_Macedonia_GJE :: 1714
KEY_Macedonia_KJE :: 1724
KEY_Macedonia_dse :: 1701
KEY_Macedonia_gje :: 1698
KEY_Macedonia_kje :: 1708
KEY_Macro1 :: 268964496
KEY_Macro10 :: 268964505
KEY_Macro11 :: 268964506
KEY_Macro12 :: 268964507
KEY_Macro13 :: 268964508
KEY_Macro14 :: 268964509
KEY_Macro15 :: 268964510
KEY_Macro16 :: 268964511
KEY_Macro17 :: 268964512
KEY_Macro18 :: 268964513
KEY_Macro19 :: 268964514
KEY_Macro2 :: 268964497
KEY_Macro20 :: 268964515
KEY_Macro21 :: 268964516
KEY_Macro22 :: 268964517
KEY_Macro23 :: 268964518
KEY_Macro24 :: 268964519
KEY_Macro25 :: 268964520
KEY_Macro26 :: 268964521
KEY_Macro27 :: 268964522
KEY_Macro28 :: 268964523
KEY_Macro29 :: 268964524
KEY_Macro3 :: 268964498
KEY_Macro30 :: 268964525
KEY_Macro4 :: 268964499
KEY_Macro5 :: 268964500
KEY_Macro6 :: 268964501
KEY_Macro7 :: 268964502
KEY_Macro8 :: 268964503
KEY_Macro9 :: 268964504
KEY_MacroPreset1 :: 268964531
KEY_MacroPreset2 :: 268964532
KEY_MacroPreset3 :: 268964533
KEY_MacroPresetCycle :: 268964530
KEY_MacroRecordStart :: 268964528
KEY_MacroRecordStop :: 268964529
KEY_Mae_Koho :: 65342
KEY_Mail :: 269025049
KEY_MailForward :: 269025168
KEY_MarkWaypoint :: 268964478
KEY_Market :: 269025122
KEY_Massyo :: 65324
KEY_MediaRepeat :: 268964279
KEY_MediaTopMenu :: 268964459
KEY_Meeting :: 269025123
KEY_Memo :: 269025054
KEY_Menu :: 65383
KEY_MenuKB :: 269025125
KEY_MenuPB :: 269025126
KEY_Messenger :: 269025166
KEY_Meta_L :: 65511
KEY_Meta_R :: 65512
KEY_MillSign :: 16785573
KEY_ModeLock :: 269025025
KEY_Mode_switch :: 65406
KEY_MonBrightnessCycle :: 269025031
KEY_MonBrightnessDown :: 269025027
KEY_MonBrightnessUp :: 269025026
KEY_MouseKeys_Accel_Enable :: 65143
KEY_MouseKeys_Enable :: 65142
KEY_Muhenkan :: 65314
KEY_Multi_key :: 65312
KEY_MultipleCandidate :: 65341
KEY_Music :: 269025170
KEY_MyComputer :: 269025075
KEY_MySites :: 269025127
KEY_N :: 78
KEY_Nacute :: 465
KEY_NairaSign :: 16785574
KEY_NavChart :: 268964480
KEY_NavInfo :: 268964488
KEY_Ncaron :: 466
KEY_Ncedilla :: 977
KEY_New :: 269025128
KEY_NewSheqelSign :: 16785578
KEY_News :: 269025129
KEY_Next :: 65366
KEY_NextElement :: 268964475
KEY_NextFavorite :: 268964464
KEY_Next_VMode :: 269024802
KEY_Next_Virtual_Screen :: 65234
KEY_NotificationCenter :: 268964284
KEY_Ntilde :: 209
KEY_Num_Lock :: 65407
KEY_Numeric0 :: 268964352
KEY_Numeric1 :: 268964353
KEY_Numeric11 :: 268964460
KEY_Numeric12 :: 268964461
KEY_Numeric2 :: 268964354
KEY_Numeric3 :: 268964355
KEY_Numeric4 :: 268964356
KEY_Numeric5 :: 268964357
KEY_Numeric6 :: 268964358
KEY_Numeric7 :: 268964359
KEY_Numeric8 :: 268964360
KEY_Numeric9 :: 268964361
KEY_NumericA :: 268964364
KEY_NumericB :: 268964365
KEY_NumericC :: 268964366
KEY_NumericD :: 268964367
KEY_NumericPound :: 268964363
KEY_NumericStar :: 268964362
KEY_O :: 79
KEY_OE :: 5052
KEY_Oacute :: 211
KEY_Obarred :: 16777631
KEY_Obelowdot :: 16785100
KEY_Ocaron :: 16777681
KEY_Ocircumflex :: 212
KEY_Ocircumflexacute :: 16785104
KEY_Ocircumflexbelowdot :: 16785112
KEY_Ocircumflexgrave :: 16785106
KEY_Ocircumflexhook :: 16785108
KEY_Ocircumflextilde :: 16785110
KEY_Odiaeresis :: 214
KEY_Odoubleacute :: 469
KEY_OfficeHome :: 269025130
KEY_Ograve :: 210
KEY_Ohook :: 16785102
KEY_Ohorn :: 16777632
KEY_Ohornacute :: 16785114
KEY_Ohornbelowdot :: 16785122
KEY_Ohorngrave :: 16785116
KEY_Ohornhook :: 16785118
KEY_Ohorntilde :: 16785120
KEY_Omacron :: 978
KEY_OnScreenKeyboard :: 268964472
KEY_Ooblique :: 216
KEY_Open :: 269025131
KEY_OpenURL :: 269025080
KEY_Option :: 269025132
KEY_Oslash :: 216
KEY_Otilde :: 213
KEY_Overlay1_Enable :: 65144
KEY_Overlay2_Enable :: 65145
KEY_P :: 80
KEY_Pabovedot :: 16784982
KEY_Page_Down :: 65366
KEY_Page_Up :: 65365
KEY_Paste :: 269025133
KEY_Pause :: 65299
KEY_PauseRecord :: 268964466
KEY_PesetaSign :: 16785575
KEY_Phone :: 269025134
KEY_PickupPhone :: 268964285
KEY_Pictures :: 269025169
KEY_Pointer_Accelerate :: 65274
KEY_Pointer_Button1 :: 65257
KEY_Pointer_Button2 :: 65258
KEY_Pointer_Button3 :: 65259
KEY_Pointer_Button4 :: 65260
KEY_Pointer_Button5 :: 65261
KEY_Pointer_Button_Dflt :: 65256
KEY_Pointer_DblClick1 :: 65263
KEY_Pointer_DblClick2 :: 65264
KEY_Pointer_DblClick3 :: 65265
KEY_Pointer_DblClick4 :: 65266
KEY_Pointer_DblClick5 :: 65267
KEY_Pointer_DblClick_Dflt :: 65262
KEY_Pointer_DfltBtnNext :: 65275
KEY_Pointer_DfltBtnPrev :: 65276
KEY_Pointer_Down :: 65251
KEY_Pointer_DownLeft :: 65254
KEY_Pointer_DownRight :: 65255
KEY_Pointer_Drag1 :: 65269
KEY_Pointer_Drag2 :: 65270
KEY_Pointer_Drag3 :: 65271
KEY_Pointer_Drag4 :: 65272
KEY_Pointer_Drag5 :: 65277
KEY_Pointer_Drag_Dflt :: 65268
KEY_Pointer_EnableKeys :: 65273
KEY_Pointer_Left :: 65248
KEY_Pointer_Right :: 65249
KEY_Pointer_Up :: 65250
KEY_Pointer_UpLeft :: 65252
KEY_Pointer_UpRight :: 65253
KEY_PowerDown :: 269025057
KEY_PowerOff :: 269025066
KEY_Presentation :: 268964265
KEY_Prev_VMode :: 269024803
KEY_Prev_Virtual_Screen :: 65233
KEY_PreviousCandidate :: 65342
KEY_PreviousElement :: 268964476
KEY_Print :: 65377
KEY_Prior :: 65365
KEY_PrivacyScreenToggle :: 268964473
KEY_Q :: 81
KEY_R :: 82
KEY_R1 :: 65490
KEY_R10 :: 65499
KEY_R11 :: 65500
KEY_R12 :: 65501
KEY_R13 :: 65502
KEY_R14 :: 65503
KEY_R15 :: 65504
KEY_R2 :: 65491
KEY_R3 :: 65492
KEY_R4 :: 65493
KEY_R5 :: 65494
KEY_R6 :: 65495
KEY_R7 :: 65496
KEY_R8 :: 65497
KEY_R9 :: 65498
KEY_RFKill :: 269025205
KEY_Racute :: 448
KEY_RadarOverlay :: 268964484
KEY_Rcaron :: 472
KEY_Rcedilla :: 931
KEY_Red :: 269025187
KEY_Redo :: 65382
KEY_Refresh :: 269025065
KEY_RefreshRateToggle :: 268964402
KEY_Reload :: 269025139
KEY_RepeatKeys_Enable :: 65138
KEY_Reply :: 269025138
KEY_Return :: 65293
KEY_Right :: 65363
KEY_RightDown :: 268964455
KEY_RightUp :: 268964454
KEY_RockerDown :: 269025060
KEY_RockerEnter :: 269025061
KEY_RockerUp :: 269025059
KEY_Romaji :: 65316
KEY_RootMenu :: 268964458
KEY_RotateWindows :: 269025140
KEY_RotationKB :: 269025142
KEY_RotationLockToggle :: 269025207
KEY_RotationPB :: 269025141
KEY_RupeeSign :: 16785576
KEY_S :: 83
KEY_SCHWA :: 16777615
KEY_Sabovedot :: 16784992
KEY_Sacute :: 422
KEY_Save :: 269025143
KEY_Scaron :: 425
KEY_Scedilla :: 426
KEY_Scircumflex :: 734
KEY_ScreenSaver :: 269025069
KEY_Screensaver :: 268964421
KEY_ScrollClick :: 269025146
KEY_ScrollDown :: 269025145
KEY_ScrollUp :: 269025144
KEY_Scroll_Lock :: 65300
KEY_Search :: 269025051
KEY_Select :: 65376
KEY_SelectButton :: 269025184
KEY_SelectiveScreenshot :: 268964474
KEY_Send :: 269025147
KEY_Serbian_DJE :: 1713
KEY_Serbian_DZE :: 1727
KEY_Serbian_JE :: 1720
KEY_Serbian_LJE :: 1721
KEY_Serbian_NJE :: 1722
KEY_Serbian_TSHE :: 1723
KEY_Serbian_dje :: 1697
KEY_Serbian_dze :: 1711
KEY_Serbian_je :: 1704
KEY_Serbian_lje :: 1705
KEY_Serbian_nje :: 1706
KEY_Serbian_tshe :: 1707
KEY_Shift_L :: 65505
KEY_Shift_Lock :: 65510
KEY_Shift_R :: 65506
KEY_Shop :: 269025078
KEY_SidevuSonar :: 268964487
KEY_SingleCandidate :: 65340
KEY_SingleRangeRadar :: 268964482
KEY_Sinh_a :: 16780677
KEY_Sinh_aa :: 16780678
KEY_Sinh_aa2 :: 16780751
KEY_Sinh_ae :: 16780679
KEY_Sinh_ae2 :: 16780752
KEY_Sinh_aee :: 16780680
KEY_Sinh_aee2 :: 16780753
KEY_Sinh_ai :: 16780691
KEY_Sinh_ai2 :: 16780763
KEY_Sinh_al :: 16780746
KEY_Sinh_au :: 16780694
KEY_Sinh_au2 :: 16780766
KEY_Sinh_ba :: 16780726
KEY_Sinh_bha :: 16780727
KEY_Sinh_ca :: 16780704
KEY_Sinh_cha :: 16780705
KEY_Sinh_dda :: 16780713
KEY_Sinh_ddha :: 16780714
KEY_Sinh_dha :: 16780719
KEY_Sinh_dhha :: 16780720
KEY_Sinh_e :: 16780689
KEY_Sinh_e2 :: 16780761
KEY_Sinh_ee :: 16780690
KEY_Sinh_ee2 :: 16780762
KEY_Sinh_fa :: 16780742
KEY_Sinh_ga :: 16780700
KEY_Sinh_gha :: 16780701
KEY_Sinh_h2 :: 16780675
KEY_Sinh_ha :: 16780740
KEY_Sinh_i :: 16780681
KEY_Sinh_i2 :: 16780754
KEY_Sinh_ii :: 16780682
KEY_Sinh_ii2 :: 16780755
KEY_Sinh_ja :: 16780706
KEY_Sinh_jha :: 16780707
KEY_Sinh_jnya :: 16780709
KEY_Sinh_ka :: 16780698
KEY_Sinh_kha :: 16780699
KEY_Sinh_kunddaliya :: 16780788
KEY_Sinh_la :: 16780733
KEY_Sinh_lla :: 16780741
KEY_Sinh_lu :: 16780687
KEY_Sinh_lu2 :: 16780767
KEY_Sinh_luu :: 16780688
KEY_Sinh_luu2 :: 16780787
KEY_Sinh_ma :: 16780728
KEY_Sinh_mba :: 16780729
KEY_Sinh_na :: 16780721
KEY_Sinh_ndda :: 16780716
KEY_Sinh_ndha :: 16780723
KEY_Sinh_ng :: 16780674
KEY_Sinh_ng2 :: 16780702
KEY_Sinh_nga :: 16780703
KEY_Sinh_nja :: 16780710
KEY_Sinh_nna :: 16780715
KEY_Sinh_nya :: 16780708
KEY_Sinh_o :: 16780692
KEY_Sinh_o2 :: 16780764
KEY_Sinh_oo :: 16780693
KEY_Sinh_oo2 :: 16780765
KEY_Sinh_pa :: 16780724
KEY_Sinh_pha :: 16780725
KEY_Sinh_ra :: 16780731
KEY_Sinh_ri :: 16780685
KEY_Sinh_rii :: 16780686
KEY_Sinh_ru2 :: 16780760
KEY_Sinh_ruu2 :: 16780786
KEY_Sinh_sa :: 16780739
KEY_Sinh_sha :: 16780737
KEY_Sinh_ssha :: 16780738
KEY_Sinh_tha :: 16780717
KEY_Sinh_thha :: 16780718
KEY_Sinh_tta :: 16780711
KEY_Sinh_ttha :: 16780712
KEY_Sinh_u :: 16780683
KEY_Sinh_u2 :: 16780756
KEY_Sinh_uu :: 16780684
KEY_Sinh_uu2 :: 16780758
KEY_Sinh_va :: 16780736
KEY_Sinh_ya :: 16780730
KEY_Sleep :: 269025071
KEY_SlowKeys_Enable :: 65139
KEY_SlowReverse :: 268964470
KEY_Sos :: 268964479
KEY_Spell :: 269025148
KEY_SpellCheck :: 268964272
KEY_SplitScreen :: 269025149
KEY_Standby :: 269025040
KEY_Start :: 269025050
KEY_StickyKeys_Enable :: 65141
KEY_Stop :: 269025064
KEY_StopRecord :: 268964465
KEY_Subtitle :: 269025178
KEY_Super_L :: 65515
KEY_Super_R :: 65516
KEY_Support :: 269025150
KEY_Suspend :: 269025191
KEY_Switch_VT_1 :: 269024769
KEY_Switch_VT_10 :: 269024778
KEY_Switch_VT_11 :: 269024779
KEY_Switch_VT_12 :: 269024780
KEY_Switch_VT_2 :: 269024770
KEY_Switch_VT_3 :: 269024771
KEY_Switch_VT_4 :: 269024772
KEY_Switch_VT_5 :: 269024773
KEY_Switch_VT_6 :: 269024774
KEY_Switch_VT_7 :: 269024775
KEY_Switch_VT_8 :: 269024776
KEY_Switch_VT_9 :: 269024777
KEY_Sys_Req :: 65301
KEY_T :: 84
KEY_THORN :: 222
KEY_Tab :: 65289
KEY_Tabovedot :: 16785002
KEY_TaskPane :: 269025151
KEY_Taskmanager :: 268964417
KEY_Tcaron :: 427
KEY_Tcedilla :: 478
KEY_Terminal :: 269025152
KEY_Terminate_Server :: 65237
KEY_Thai_baht :: 3551
KEY_Thai_bobaimai :: 3514
KEY_Thai_chochan :: 3496
KEY_Thai_chochang :: 3498
KEY_Thai_choching :: 3497
KEY_Thai_chochoe :: 3500
KEY_Thai_dochada :: 3502
KEY_Thai_dodek :: 3508
KEY_Thai_fofa :: 3517
KEY_Thai_fofan :: 3519
KEY_Thai_hohip :: 3531
KEY_Thai_honokhuk :: 3534
KEY_Thai_khokhai :: 3490
KEY_Thai_khokhon :: 3493
KEY_Thai_khokhuat :: 3491
KEY_Thai_khokhwai :: 3492
KEY_Thai_khorakhang :: 3494
KEY_Thai_kokai :: 3489
KEY_Thai_lakkhangyao :: 3557
KEY_Thai_lekchet :: 3575
KEY_Thai_lekha :: 3573
KEY_Thai_lekhok :: 3574
KEY_Thai_lekkao :: 3577
KEY_Thai_leknung :: 3569
KEY_Thai_lekpaet :: 3576
KEY_Thai_leksam :: 3571
KEY_Thai_leksi :: 3572
KEY_Thai_leksong :: 3570
KEY_Thai_leksun :: 3568
KEY_Thai_lochula :: 3532
KEY_Thai_loling :: 3525
KEY_Thai_lu :: 3526
KEY_Thai_maichattawa :: 3563
KEY_Thai_maiek :: 3560
KEY_Thai_maihanakat :: 3537
KEY_Thai_maihanakat_maitho :: 3550
KEY_Thai_maitaikhu :: 3559
KEY_Thai_maitho :: 3561
KEY_Thai_maitri :: 3562
KEY_Thai_maiyamok :: 3558
KEY_Thai_moma :: 3521
KEY_Thai_ngongu :: 3495
KEY_Thai_nikhahit :: 3565
KEY_Thai_nonen :: 3507
KEY_Thai_nonu :: 3513
KEY_Thai_oang :: 3533
KEY_Thai_paiyannoi :: 3535
KEY_Thai_phinthu :: 3546
KEY_Thai_phophan :: 3518
KEY_Thai_phophung :: 3516
KEY_Thai_phosamphao :: 3520
KEY_Thai_popla :: 3515
KEY_Thai_rorua :: 3523
KEY_Thai_ru :: 3524
KEY_Thai_saraa :: 3536
KEY_Thai_saraaa :: 3538
KEY_Thai_saraae :: 3553
KEY_Thai_saraaimaimalai :: 3556
KEY_Thai_saraaimaimuan :: 3555
KEY_Thai_saraam :: 3539
KEY_Thai_sarae :: 3552
KEY_Thai_sarai :: 3540
KEY_Thai_saraii :: 3541
KEY_Thai_sarao :: 3554
KEY_Thai_sarau :: 3544
KEY_Thai_saraue :: 3542
KEY_Thai_sarauee :: 3543
KEY_Thai_sarauu :: 3545
KEY_Thai_sorusi :: 3529
KEY_Thai_sosala :: 3528
KEY_Thai_soso :: 3499
KEY_Thai_sosua :: 3530
KEY_Thai_thanthakhat :: 3564
KEY_Thai_thonangmontho :: 3505
KEY_Thai_thophuthao :: 3506
KEY_Thai_thothahan :: 3511
KEY_Thai_thothan :: 3504
KEY_Thai_thothong :: 3512
KEY_Thai_thothung :: 3510
KEY_Thai_topatak :: 3503
KEY_Thai_totao :: 3509
KEY_Thai_wowaen :: 3527
KEY_Thai_yoyak :: 3522
KEY_Thai_yoying :: 3501
KEY_Thorn :: 222
KEY_Time :: 269025183
KEY_ToDoList :: 269025055
KEY_Tools :: 269025153
KEY_TopMenu :: 269025186
KEY_TouchpadOff :: 269025201
KEY_TouchpadOn :: 269025200
KEY_TouchpadToggle :: 269025193
KEY_Touroku :: 65323
KEY_TraditionalSonar :: 268964485
KEY_Travel :: 269025154
KEY_Tslash :: 940
KEY_U :: 85
KEY_UWB :: 269025174
KEY_Uacute :: 218
KEY_Ubelowdot :: 16785124
KEY_Ubreve :: 733
KEY_Ucircumflex :: 219
KEY_Udiaeresis :: 220
KEY_Udoubleacute :: 475
KEY_Ugrave :: 217
KEY_Uhook :: 16785126
KEY_Uhorn :: 16777647
KEY_Uhornacute :: 16785128
KEY_Uhornbelowdot :: 16785136
KEY_Uhorngrave :: 16785130
KEY_Uhornhook :: 16785132
KEY_Uhorntilde :: 16785134
KEY_Ukrainian_GHE_WITH_UPTURN :: 1725
KEY_Ukrainian_I :: 1718
KEY_Ukrainian_IE :: 1716
KEY_Ukrainian_YI :: 1719
KEY_Ukrainian_ghe_with_upturn :: 1709
KEY_Ukrainian_i :: 1702
KEY_Ukrainian_ie :: 1700
KEY_Ukrainian_yi :: 1703
KEY_Ukranian_I :: 1718
KEY_Ukranian_JE :: 1716
KEY_Ukranian_YI :: 1719
KEY_Ukranian_i :: 1702
KEY_Ukranian_je :: 1700
KEY_Ukranian_yi :: 1703
KEY_Umacron :: 990
KEY_Undo :: 65381
KEY_Ungrab :: 269024800
KEY_Unmute :: 268964468
KEY_Uogonek :: 985
KEY_Up :: 65362
KEY_Uring :: 473
KEY_User1KB :: 269025157
KEY_User2KB :: 269025158
KEY_UserPB :: 269025156
KEY_Utilde :: 989
KEY_V :: 86
KEY_VOD :: 268964467
KEY_VendorHome :: 269025076
KEY_Video :: 269025159
KEY_VideoPhone :: 268964256
KEY_View :: 269025185
KEY_VoiceCommand :: 268964422
KEY_Voicemail :: 268964268
KEY_VoidSymbol :: 16777215
KEY_W :: 87
KEY_WLAN :: 269025173
KEY_WPSButton :: 268964369
KEY_WWAN :: 269025204
KEY_WWW :: 269025070
KEY_Wacute :: 16785026
KEY_WakeUp :: 269025067
KEY_Wcircumflex :: 16777588
KEY_Wdiaeresis :: 16785028
KEY_WebCam :: 269025167
KEY_Wgrave :: 16785024
KEY_WheelButton :: 269025160
KEY_WindowClear :: 269025109
KEY_WonSign :: 16785577
KEY_Word :: 269025161
KEY_X :: 88
KEY_Xabovedot :: 16785034
KEY_Xfer :: 269025162
KEY_Y :: 89
KEY_Yacute :: 221
KEY_Ybelowdot :: 16785140
KEY_Ycircumflex :: 16777590
KEY_Ydiaeresis :: 5054
KEY_Yellow :: 269025189
KEY_Ygrave :: 16785138
KEY_Yhook :: 16785142
KEY_Ytilde :: 16785144
KEY_Z :: 90
KEY_Zabovedot :: 431
KEY_Zacute :: 428
KEY_Zcaron :: 430
KEY_Zen_Koho :: 65341
KEY_Zenkaku :: 65320
KEY_Zenkaku_Hankaku :: 65322
KEY_ZoomIn :: 269025163
KEY_ZoomOut :: 269025164
KEY_ZoomReset :: 268964260
KEY_Zstroke :: 16777653
KEY_a :: 97
KEY_aacute :: 225
KEY_abelowdot :: 16785057
KEY_abovedot :: 511
KEY_abreve :: 483
KEY_abreveacute :: 16785071
KEY_abrevebelowdot :: 16785079
KEY_abrevegrave :: 16785073
KEY_abrevehook :: 16785075
KEY_abrevetilde :: 16785077
KEY_acircumflex :: 226
KEY_acircumflexacute :: 16785061
KEY_acircumflexbelowdot :: 16785069
KEY_acircumflexgrave :: 16785063
KEY_acircumflexhook :: 16785065
KEY_acircumflextilde :: 16785067
KEY_acute :: 180
KEY_adiaeresis :: 228
KEY_ae :: 230
KEY_agrave :: 224
KEY_ahook :: 16785059
KEY_amacron :: 992
KEY_ampersand :: 38
KEY_aogonek :: 433
KEY_apostrophe :: 39
KEY_approxeq :: 16785992
KEY_approximate :: 2248
KEY_aring :: 229
KEY_asciicircum :: 94
KEY_asciitilde :: 126
KEY_asterisk :: 42
KEY_at :: 64
KEY_atilde :: 227
KEY_b :: 98
KEY_babovedot :: 16784899
KEY_backslash :: 92
KEY_ballotcross :: 2804
KEY_bar :: 124
KEY_because :: 16785973
KEY_blank :: 2527
KEY_botintegral :: 2213
KEY_botleftparens :: 2220
KEY_botleftsqbracket :: 2216
KEY_botleftsummation :: 2226
KEY_botrightparens :: 2222
KEY_botrightsqbracket :: 2218
KEY_botrightsummation :: 2230
KEY_bott :: 2550
KEY_botvertsummationconnector :: 2228
KEY_braceleft :: 123
KEY_braceright :: 125
KEY_bracketleft :: 91
KEY_bracketright :: 93
KEY_braille_blank :: 16787456
KEY_braille_dot_1 :: 65521
KEY_braille_dot_10 :: 65530
KEY_braille_dot_2 :: 65522
KEY_braille_dot_3 :: 65523
KEY_braille_dot_4 :: 65524
KEY_braille_dot_5 :: 65525
KEY_braille_dot_6 :: 65526
KEY_braille_dot_7 :: 65527
KEY_braille_dot_8 :: 65528
KEY_braille_dot_9 :: 65529
KEY_braille_dots_1 :: 16787457
KEY_braille_dots_12 :: 16787459
KEY_braille_dots_123 :: 16787463
KEY_braille_dots_1234 :: 16787471
KEY_braille_dots_12345 :: 16787487
KEY_braille_dots_123456 :: 16787519
KEY_braille_dots_1234567 :: 16787583
KEY_braille_dots_12345678 :: 16787711
KEY_braille_dots_1234568 :: 16787647
KEY_braille_dots_123457 :: 16787551
KEY_braille_dots_1234578 :: 16787679
KEY_braille_dots_123458 :: 16787615
KEY_braille_dots_12346 :: 16787503
KEY_braille_dots_123467 :: 16787567
KEY_braille_dots_1234678 :: 16787695
KEY_braille_dots_123468 :: 16787631
KEY_braille_dots_12347 :: 16787535
KEY_braille_dots_123478 :: 16787663
KEY_braille_dots_12348 :: 16787599
KEY_braille_dots_1235 :: 16787479
KEY_braille_dots_12356 :: 16787511
KEY_braille_dots_123567 :: 16787575
KEY_braille_dots_1235678 :: 16787703
KEY_braille_dots_123568 :: 16787639
KEY_braille_dots_12357 :: 16787543
KEY_braille_dots_123578 :: 16787671
KEY_braille_dots_12358 :: 16787607
KEY_braille_dots_1236 :: 16787495
KEY_braille_dots_12367 :: 16787559
KEY_braille_dots_123678 :: 16787687
KEY_braille_dots_12368 :: 16787623
KEY_braille_dots_1237 :: 16787527
KEY_braille_dots_12378 :: 16787655
KEY_braille_dots_1238 :: 16787591
KEY_braille_dots_124 :: 16787467
KEY_braille_dots_1245 :: 16787483
KEY_braille_dots_12456 :: 16787515
KEY_braille_dots_124567 :: 16787579
KEY_braille_dots_1245678 :: 16787707
KEY_braille_dots_124568 :: 16787643
KEY_braille_dots_12457 :: 16787547
KEY_braille_dots_124578 :: 16787675
KEY_braille_dots_12458 :: 16787611
KEY_braille_dots_1246 :: 16787499
KEY_braille_dots_12467 :: 16787563
KEY_braille_dots_124678 :: 16787691
KEY_braille_dots_12468 :: 16787627
KEY_braille_dots_1247 :: 16787531
KEY_braille_dots_12478 :: 16787659
KEY_braille_dots_1248 :: 16787595
KEY_braille_dots_125 :: 16787475
KEY_braille_dots_1256 :: 16787507
KEY_braille_dots_12567 :: 16787571
KEY_braille_dots_125678 :: 16787699
KEY_braille_dots_12568 :: 16787635
KEY_braille_dots_1257 :: 16787539
KEY_braille_dots_12578 :: 16787667
KEY_braille_dots_1258 :: 16787603
KEY_braille_dots_126 :: 16787491
KEY_braille_dots_1267 :: 16787555
KEY_braille_dots_12678 :: 16787683
KEY_braille_dots_1268 :: 16787619
KEY_braille_dots_127 :: 16787523
KEY_braille_dots_1278 :: 16787651
KEY_braille_dots_128 :: 16787587
KEY_braille_dots_13 :: 16787461
KEY_braille_dots_134 :: 16787469
KEY_braille_dots_1345 :: 16787485
KEY_braille_dots_13456 :: 16787517
KEY_braille_dots_134567 :: 16787581
KEY_braille_dots_1345678 :: 16787709
KEY_braille_dots_134568 :: 16787645
KEY_braille_dots_13457 :: 16787549
KEY_braille_dots_134578 :: 16787677
KEY_braille_dots_13458 :: 16787613
KEY_braille_dots_1346 :: 16787501
KEY_braille_dots_13467 :: 16787565
KEY_braille_dots_134678 :: 16787693
KEY_braille_dots_13468 :: 16787629
KEY_braille_dots_1347 :: 16787533
KEY_braille_dots_13478 :: 16787661
KEY_braille_dots_1348 :: 16787597
KEY_braille_dots_135 :: 16787477
KEY_braille_dots_1356 :: 16787509
KEY_braille_dots_13567 :: 16787573
KEY_braille_dots_135678 :: 16787701
KEY_braille_dots_13568 :: 16787637
KEY_braille_dots_1357 :: 16787541
KEY_braille_dots_13578 :: 16787669
KEY_braille_dots_1358 :: 16787605
KEY_braille_dots_136 :: 16787493
KEY_braille_dots_1367 :: 16787557
KEY_braille_dots_13678 :: 16787685
KEY_braille_dots_1368 :: 16787621
KEY_braille_dots_137 :: 16787525
KEY_braille_dots_1378 :: 16787653
KEY_braille_dots_138 :: 16787589
KEY_braille_dots_14 :: 16787465
KEY_braille_dots_145 :: 16787481
KEY_braille_dots_1456 :: 16787513
KEY_braille_dots_14567 :: 16787577
KEY_braille_dots_145678 :: 16787705
KEY_braille_dots_14568 :: 16787641
KEY_braille_dots_1457 :: 16787545
KEY_braille_dots_14578 :: 16787673
KEY_braille_dots_1458 :: 16787609
KEY_braille_dots_146 :: 16787497
KEY_braille_dots_1467 :: 16787561
KEY_braille_dots_14678 :: 16787689
KEY_braille_dots_1468 :: 16787625
KEY_braille_dots_147 :: 16787529
KEY_braille_dots_1478 :: 16787657
KEY_braille_dots_148 :: 16787593
KEY_braille_dots_15 :: 16787473
KEY_braille_dots_156 :: 16787505
KEY_braille_dots_1567 :: 16787569
KEY_braille_dots_15678 :: 16787697
KEY_braille_dots_1568 :: 16787633
KEY_braille_dots_157 :: 16787537
KEY_braille_dots_1578 :: 16787665
KEY_braille_dots_158 :: 16787601
KEY_braille_dots_16 :: 16787489
KEY_braille_dots_167 :: 16787553
KEY_braille_dots_1678 :: 16787681
KEY_braille_dots_168 :: 16787617
KEY_braille_dots_17 :: 16787521
KEY_braille_dots_178 :: 16787649
KEY_braille_dots_18 :: 16787585
KEY_braille_dots_2 :: 16787458
KEY_braille_dots_23 :: 16787462
KEY_braille_dots_234 :: 16787470
KEY_braille_dots_2345 :: 16787486
KEY_braille_dots_23456 :: 16787518
KEY_braille_dots_234567 :: 16787582
KEY_braille_dots_2345678 :: 16787710
KEY_braille_dots_234568 :: 16787646
KEY_braille_dots_23457 :: 16787550
KEY_braille_dots_234578 :: 16787678
KEY_braille_dots_23458 :: 16787614
KEY_braille_dots_2346 :: 16787502
KEY_braille_dots_23467 :: 16787566
KEY_braille_dots_234678 :: 16787694
KEY_braille_dots_23468 :: 16787630
KEY_braille_dots_2347 :: 16787534
KEY_braille_dots_23478 :: 16787662
KEY_braille_dots_2348 :: 16787598
KEY_braille_dots_235 :: 16787478
KEY_braille_dots_2356 :: 16787510
KEY_braille_dots_23567 :: 16787574
KEY_braille_dots_235678 :: 16787702
KEY_braille_dots_23568 :: 16787638
KEY_braille_dots_2357 :: 16787542
KEY_braille_dots_23578 :: 16787670
KEY_braille_dots_2358 :: 16787606
KEY_braille_dots_236 :: 16787494
KEY_braille_dots_2367 :: 16787558
KEY_braille_dots_23678 :: 16787686
KEY_braille_dots_2368 :: 16787622
KEY_braille_dots_237 :: 16787526
KEY_braille_dots_2378 :: 16787654
KEY_braille_dots_238 :: 16787590
KEY_braille_dots_24 :: 16787466
KEY_braille_dots_245 :: 16787482
KEY_braille_dots_2456 :: 16787514
KEY_braille_dots_24567 :: 16787578
KEY_braille_dots_245678 :: 16787706
KEY_braille_dots_24568 :: 16787642
KEY_braille_dots_2457 :: 16787546
KEY_braille_dots_24578 :: 16787674
KEY_braille_dots_2458 :: 16787610
KEY_braille_dots_246 :: 16787498
KEY_braille_dots_2467 :: 16787562
KEY_braille_dots_24678 :: 16787690
KEY_braille_dots_2468 :: 16787626
KEY_braille_dots_247 :: 16787530
KEY_braille_dots_2478 :: 16787658
KEY_braille_dots_248 :: 16787594
KEY_braille_dots_25 :: 16787474
KEY_braille_dots_256 :: 16787506
KEY_braille_dots_2567 :: 16787570
KEY_braille_dots_25678 :: 16787698
KEY_braille_dots_2568 :: 16787634
KEY_braille_dots_257 :: 16787538
KEY_braille_dots_2578 :: 16787666
KEY_braille_dots_258 :: 16787602
KEY_braille_dots_26 :: 16787490
KEY_braille_dots_267 :: 16787554
KEY_braille_dots_2678 :: 16787682
KEY_braille_dots_268 :: 16787618
KEY_braille_dots_27 :: 16787522
KEY_braille_dots_278 :: 16787650
KEY_braille_dots_28 :: 16787586
KEY_braille_dots_3 :: 16787460
KEY_braille_dots_34 :: 16787468
KEY_braille_dots_345 :: 16787484
KEY_braille_dots_3456 :: 16787516
KEY_braille_dots_34567 :: 16787580
KEY_braille_dots_345678 :: 16787708
KEY_braille_dots_34568 :: 16787644
KEY_braille_dots_3457 :: 16787548
KEY_braille_dots_34578 :: 16787676
KEY_braille_dots_3458 :: 16787612
KEY_braille_dots_346 :: 16787500
KEY_braille_dots_3467 :: 16787564
KEY_braille_dots_34678 :: 16787692
KEY_braille_dots_3468 :: 16787628
KEY_braille_dots_347 :: 16787532
KEY_braille_dots_3478 :: 16787660
KEY_braille_dots_348 :: 16787596
KEY_braille_dots_35 :: 16787476
KEY_braille_dots_356 :: 16787508
KEY_braille_dots_3567 :: 16787572
KEY_braille_dots_35678 :: 16787700
KEY_braille_dots_3568 :: 16787636
KEY_braille_dots_357 :: 16787540
KEY_braille_dots_3578 :: 16787668
KEY_braille_dots_358 :: 16787604
KEY_braille_dots_36 :: 16787492
KEY_braille_dots_367 :: 16787556
KEY_braille_dots_3678 :: 16787684
KEY_braille_dots_368 :: 16787620
KEY_braille_dots_37 :: 16787524
KEY_braille_dots_378 :: 16787652
KEY_braille_dots_38 :: 16787588
KEY_braille_dots_4 :: 16787464
KEY_braille_dots_45 :: 16787480
KEY_braille_dots_456 :: 16787512
KEY_braille_dots_4567 :: 16787576
KEY_braille_dots_45678 :: 16787704
KEY_braille_dots_4568 :: 16787640
KEY_braille_dots_457 :: 16787544
KEY_braille_dots_4578 :: 16787672
KEY_braille_dots_458 :: 16787608
KEY_braille_dots_46 :: 16787496
KEY_braille_dots_467 :: 16787560
KEY_braille_dots_4678 :: 16787688
KEY_braille_dots_468 :: 16787624
KEY_braille_dots_47 :: 16787528
KEY_braille_dots_478 :: 16787656
KEY_braille_dots_48 :: 16787592
KEY_braille_dots_5 :: 16787472
KEY_braille_dots_56 :: 16787504
KEY_braille_dots_567 :: 16787568
KEY_braille_dots_5678 :: 16787696
KEY_braille_dots_568 :: 16787632
KEY_braille_dots_57 :: 16787536
KEY_braille_dots_578 :: 16787664
KEY_braille_dots_58 :: 16787600
KEY_braille_dots_6 :: 16787488
KEY_braille_dots_67 :: 16787552
KEY_braille_dots_678 :: 16787680
KEY_braille_dots_68 :: 16787616
KEY_braille_dots_7 :: 16787520
KEY_braille_dots_78 :: 16787648
KEY_braille_dots_8 :: 16787584
KEY_breve :: 418
KEY_brokenbar :: 166
KEY_c :: 99
KEY_c_h :: 65187
KEY_cabovedot :: 741
KEY_cacute :: 486
KEY_careof :: 2744
KEY_caret :: 2812
KEY_caron :: 439
KEY_ccaron :: 488
KEY_ccedilla :: 231
KEY_ccircumflex :: 742
KEY_cedilla :: 184
KEY_cent :: 162
KEY_ch :: 65184
KEY_checkerboard :: 2529
KEY_checkmark :: 2803
KEY_circle :: 3023
KEY_club :: 2796
KEY_colon :: 58
KEY_combining_acute :: 16777985
KEY_combining_belowdot :: 16778019
KEY_combining_grave :: 16777984
KEY_combining_hook :: 16777993
KEY_combining_tilde :: 16777987
KEY_comma :: 44
KEY_containsas :: 16785931
KEY_copyright :: 169
KEY_cr :: 2532
KEY_crossinglines :: 2542
KEY_cuberoot :: 16785947
KEY_currency :: 164
KEY_cursor :: 2815
KEY_d :: 100
KEY_dabovedot :: 16784907
KEY_dagger :: 2801
KEY_dcaron :: 495
KEY_dead_A :: 65153
KEY_dead_E :: 65155
KEY_dead_I :: 65157
KEY_dead_O :: 65159
KEY_dead_SCHWA :: 65163
KEY_dead_U :: 65161
KEY_dead_a :: 65152
KEY_dead_abovecomma :: 65124
KEY_dead_abovedot :: 65110
KEY_dead_abovereversedcomma :: 65125
KEY_dead_abovering :: 65112
KEY_dead_aboveverticalline :: 65169
KEY_dead_acute :: 65105
KEY_dead_belowbreve :: 65131
KEY_dead_belowcircumflex :: 65129
KEY_dead_belowcomma :: 65134
KEY_dead_belowdiaeresis :: 65132
KEY_dead_belowdot :: 65120
KEY_dead_belowmacron :: 65128
KEY_dead_belowring :: 65127
KEY_dead_belowtilde :: 65130
KEY_dead_belowverticalline :: 65170
KEY_dead_breve :: 65109
KEY_dead_capital_schwa :: 65163
KEY_dead_caron :: 65114
KEY_dead_cedilla :: 65115
KEY_dead_circumflex :: 65106
KEY_dead_currency :: 65135
KEY_dead_dasia :: 65125
KEY_dead_diaeresis :: 65111
KEY_dead_doubleacute :: 65113
KEY_dead_doublegrave :: 65126
KEY_dead_e :: 65154
KEY_dead_grave :: 65104
KEY_dead_greek :: 65164
KEY_dead_hamza :: 65165
KEY_dead_hook :: 65121
KEY_dead_horn :: 65122
KEY_dead_i :: 65156
KEY_dead_invertedbreve :: 65133
KEY_dead_iota :: 65117
KEY_dead_longsolidusoverlay :: 65171
KEY_dead_lowline :: 65168
KEY_dead_macron :: 65108
KEY_dead_o :: 65158
KEY_dead_ogonek :: 65116
KEY_dead_perispomeni :: 65107
KEY_dead_psili :: 65124
KEY_dead_schwa :: 65162
KEY_dead_semivoiced_sound :: 65119
KEY_dead_small_schwa :: 65162
KEY_dead_stroke :: 65123
KEY_dead_tilde :: 65107
KEY_dead_u :: 65160
KEY_dead_voiced_sound :: 65118
KEY_decimalpoint :: 2749
KEY_degree :: 176
KEY_diaeresis :: 168
KEY_diamond :: 2797
KEY_digitspace :: 2725
KEY_dintegral :: 16785964
KEY_division :: 247
KEY_dollar :: 36
KEY_doubbaselinedot :: 2735
KEY_doubleacute :: 445
KEY_doubledagger :: 2802
KEY_doublelowquotemark :: 2814
KEY_downarrow :: 2302
KEY_downcaret :: 2984
KEY_downshoe :: 3030
KEY_downstile :: 3012
KEY_downtack :: 3010
KEY_dstroke :: 496
KEY_e :: 101
KEY_eabovedot :: 1004
KEY_eacute :: 233
KEY_ebelowdot :: 16785081
KEY_ecaron :: 492
KEY_ecircumflex :: 234
KEY_ecircumflexacute :: 16785087
KEY_ecircumflexbelowdot :: 16785095
KEY_ecircumflexgrave :: 16785089
KEY_ecircumflexhook :: 16785091
KEY_ecircumflextilde :: 16785093
KEY_ediaeresis :: 235
KEY_egrave :: 232
KEY_ehook :: 16785083
KEY_eightsubscript :: 16785544
KEY_eightsuperior :: 16785528
KEY_elementof :: 16785928
KEY_ellipsis :: 2734
KEY_em3space :: 2723
KEY_em4space :: 2724
KEY_emacron :: 954
KEY_emdash :: 2729
KEY_emfilledcircle :: 2782
KEY_emfilledrect :: 2783
KEY_emopencircle :: 2766
KEY_emopenrectangle :: 2767
KEY_emptyset :: 16785925
KEY_emspace :: 2721
KEY_endash :: 2730
KEY_enfilledcircbullet :: 2790
KEY_enfilledsqbullet :: 2791
KEY_eng :: 959
KEY_enopencircbullet :: 2784
KEY_enopensquarebullet :: 2785
KEY_enspace :: 2722
KEY_eogonek :: 490
KEY_equal :: 61
KEY_eth :: 240
KEY_etilde :: 16785085
KEY_exclam :: 33
KEY_exclamdown :: 161
KEY_ezh :: 16777874
KEY_f :: 102
KEY_fabovedot :: 16784927
KEY_femalesymbol :: 2808
KEY_ff :: 2531
KEY_figdash :: 2747
KEY_filledlefttribullet :: 2780
KEY_filledrectbullet :: 2779
KEY_filledrighttribullet :: 2781
KEY_filledtribulletdown :: 2793
KEY_filledtribulletup :: 2792
KEY_fiveeighths :: 2757
KEY_fivesixths :: 2743
KEY_fivesubscript :: 16785541
KEY_fivesuperior :: 16785525
KEY_fourfifths :: 2741
KEY_foursubscript :: 16785540
KEY_foursuperior :: 16785524
KEY_fourthroot :: 16785948
KEY_function :: 2294
KEY_g :: 103
KEY_gabovedot :: 757
KEY_gbreve :: 699
KEY_gcaron :: 16777703
KEY_gcedilla :: 955
KEY_gcircumflex :: 760
KEY_grave :: 96
KEY_greater :: 62
KEY_greaterthanequal :: 2238
KEY_guillemetleft :: 171
KEY_guillemetright :: 187
KEY_guillemotleft :: 171
KEY_guillemotright :: 187
KEY_h :: 104
KEY_hairspace :: 2728
KEY_hcircumflex :: 694
KEY_heart :: 2798
KEY_hebrew_aleph :: 3296
KEY_hebrew_ayin :: 3314
KEY_hebrew_bet :: 3297
KEY_hebrew_beth :: 3297
KEY_hebrew_chet :: 3303
KEY_hebrew_dalet :: 3299
KEY_hebrew_daleth :: 3299
KEY_hebrew_doublelowline :: 3295
KEY_hebrew_finalkaph :: 3306
KEY_hebrew_finalmem :: 3309
KEY_hebrew_finalnun :: 3311
KEY_hebrew_finalpe :: 3315
KEY_hebrew_finalzade :: 3317
KEY_hebrew_finalzadi :: 3317
KEY_hebrew_gimel :: 3298
KEY_hebrew_gimmel :: 3298
KEY_hebrew_he :: 3300
KEY_hebrew_het :: 3303
KEY_hebrew_kaph :: 3307
KEY_hebrew_kuf :: 3319
KEY_hebrew_lamed :: 3308
KEY_hebrew_mem :: 3310
KEY_hebrew_nun :: 3312
KEY_hebrew_pe :: 3316
KEY_hebrew_qoph :: 3319
KEY_hebrew_resh :: 3320
KEY_hebrew_samech :: 3313
KEY_hebrew_samekh :: 3313
KEY_hebrew_shin :: 3321
KEY_hebrew_taf :: 3322
KEY_hebrew_taw :: 3322
KEY_hebrew_tet :: 3304
KEY_hebrew_teth :: 3304
KEY_hebrew_waw :: 3301
KEY_hebrew_yod :: 3305
KEY_hebrew_zade :: 3318
KEY_hebrew_zadi :: 3318
KEY_hebrew_zain :: 3302
KEY_hebrew_zayin :: 3302
KEY_hexagram :: 2778
KEY_horizconnector :: 2211
KEY_horizlinescan1 :: 2543
KEY_horizlinescan3 :: 2544
KEY_horizlinescan5 :: 2545
KEY_horizlinescan7 :: 2546
KEY_horizlinescan9 :: 2547
KEY_hstroke :: 689
KEY_ht :: 2530
KEY_hyphen :: 173
KEY_i :: 105
KEY_iTouch :: 269025120
KEY_iacute :: 237
KEY_ibelowdot :: 16785099
KEY_ibreve :: 16777517
KEY_icircumflex :: 238
KEY_identical :: 2255
KEY_idiaeresis :: 239
KEY_idotless :: 697
KEY_ifonlyif :: 2253
KEY_igrave :: 236
KEY_ihook :: 16785097
KEY_imacron :: 1007
KEY_implies :: 2254
KEY_includedin :: 2266
KEY_includes :: 2267
KEY_infinity :: 2242
KEY_integral :: 2239
KEY_intersection :: 2268
KEY_iogonek :: 999
KEY_itilde :: 949
KEY_j :: 106
KEY_jcircumflex :: 700
KEY_jot :: 3018
KEY_k :: 107
KEY_kana_A :: 1201
KEY_kana_CHI :: 1217
KEY_kana_E :: 1204
KEY_kana_FU :: 1228
KEY_kana_HA :: 1226
KEY_kana_HE :: 1229
KEY_kana_HI :: 1227
KEY_kana_HO :: 1230
KEY_kana_HU :: 1228
KEY_kana_I :: 1202
KEY_kana_KA :: 1206
KEY_kana_KE :: 1209
KEY_kana_KI :: 1207
KEY_kana_KO :: 1210
KEY_kana_KU :: 1208
KEY_kana_MA :: 1231
KEY_kana_ME :: 1234
KEY_kana_MI :: 1232
KEY_kana_MO :: 1235
KEY_kana_MU :: 1233
KEY_kana_N :: 1245
KEY_kana_NA :: 1221
KEY_kana_NE :: 1224
KEY_kana_NI :: 1222
KEY_kana_NO :: 1225
KEY_kana_NU :: 1223
KEY_kana_O :: 1205
KEY_kana_RA :: 1239
KEY_kana_RE :: 1242
KEY_kana_RI :: 1240
KEY_kana_RO :: 1243
KEY_kana_RU :: 1241
KEY_kana_SA :: 1211
KEY_kana_SE :: 1214
KEY_kana_SHI :: 1212
KEY_kana_SO :: 1215
KEY_kana_SU :: 1213
KEY_kana_TA :: 1216
KEY_kana_TE :: 1219
KEY_kana_TI :: 1217
KEY_kana_TO :: 1220
KEY_kana_TSU :: 1218
KEY_kana_TU :: 1218
KEY_kana_U :: 1203
KEY_kana_WA :: 1244
KEY_kana_WO :: 1190
KEY_kana_YA :: 1236
KEY_kana_YO :: 1238
KEY_kana_YU :: 1237
KEY_kana_a :: 1191
KEY_kana_closingbracket :: 1187
KEY_kana_comma :: 1188
KEY_kana_conjunctive :: 1189
KEY_kana_e :: 1194
KEY_kana_fullstop :: 1185
KEY_kana_i :: 1192
KEY_kana_middledot :: 1189
KEY_kana_o :: 1195
KEY_kana_openingbracket :: 1186
KEY_kana_switch :: 65406
KEY_kana_tsu :: 1199
KEY_kana_tu :: 1199
KEY_kana_u :: 1193
KEY_kana_ya :: 1196
KEY_kana_yo :: 1198
KEY_kana_yu :: 1197
KEY_kappa :: 930
KEY_kcedilla :: 1011
KEY_kra :: 930
KEY_l :: 108
KEY_lacute :: 485
KEY_latincross :: 2777
KEY_lbelowdot :: 16784951
KEY_lcaron :: 437
KEY_lcedilla :: 950
KEY_leftanglebracket :: 2748
KEY_leftarrow :: 2299
KEY_leftcaret :: 2979
KEY_leftdoublequotemark :: 2770
KEY_leftmiddlecurlybrace :: 2223
KEY_leftopentriangle :: 2764
KEY_leftpointer :: 2794
KEY_leftradical :: 2209
KEY_leftshoe :: 3034
KEY_leftsinglequotemark :: 2768
KEY_leftt :: 2548
KEY_lefttack :: 3036
KEY_less :: 60
KEY_lessthanequal :: 2236
KEY_lf :: 2533
KEY_logicaland :: 2270
KEY_logicalor :: 2271
KEY_lowleftcorner :: 2541
KEY_lowrightcorner :: 2538
KEY_lstroke :: 435
KEY_m :: 109
KEY_mabovedot :: 16784961
KEY_macron :: 175
KEY_malesymbol :: 2807
KEY_maltesecross :: 2800
KEY_marker :: 2751
KEY_masculine :: 186
KEY_minus :: 45
KEY_minutes :: 2774
KEY_mu :: 181
KEY_multiply :: 215
KEY_musicalflat :: 2806
KEY_musicalsharp :: 2805
KEY_n :: 110
KEY_nabla :: 2245
KEY_nacute :: 497
KEY_ncaron :: 498
KEY_ncedilla :: 1009
KEY_ninesubscript :: 16785545
KEY_ninesuperior :: 16785529
KEY_nl :: 2536
KEY_nobreakspace :: 160
KEY_notapproxeq :: 16785991
KEY_notelementof :: 16785929
KEY_notequal :: 2237
KEY_notidentical :: 16786018
KEY_notsign :: 172
KEY_ntilde :: 241
KEY_numbersign :: 35
KEY_numerosign :: 1712
KEY_o :: 111
KEY_oacute :: 243
KEY_obarred :: 16777845
KEY_obelowdot :: 16785101
KEY_ocaron :: 16777682
KEY_ocircumflex :: 244
KEY_ocircumflexacute :: 16785105
KEY_ocircumflexbelowdot :: 16785113
KEY_ocircumflexgrave :: 16785107
KEY_ocircumflexhook :: 16785109
KEY_ocircumflextilde :: 16785111
KEY_odiaeresis :: 246
KEY_odoubleacute :: 501
KEY_oe :: 5053
KEY_ogonek :: 434
KEY_ograve :: 242
KEY_ohook :: 16785103
KEY_ohorn :: 16777633
KEY_ohornacute :: 16785115
KEY_ohornbelowdot :: 16785123
KEY_ohorngrave :: 16785117
KEY_ohornhook :: 16785119
KEY_ohorntilde :: 16785121
KEY_omacron :: 1010
KEY_oneeighth :: 2755
KEY_onefifth :: 2738
KEY_onehalf :: 189
KEY_onequarter :: 188
KEY_onesixth :: 2742
KEY_onesubscript :: 16785537
KEY_onesuperior :: 185
KEY_onethird :: 2736
KEY_ooblique :: 248
KEY_openrectbullet :: 2786
KEY_openstar :: 2789
KEY_opentribulletdown :: 2788
KEY_opentribulletup :: 2787
KEY_ordfeminine :: 170
KEY_ordmasculine :: 186
KEY_oslash :: 248
KEY_otilde :: 245
KEY_overbar :: 3008
KEY_overline :: 1150
KEY_p :: 112
KEY_pabovedot :: 16784983
KEY_paragraph :: 182
KEY_parenleft :: 40
KEY_parenright :: 41
KEY_partdifferential :: 16785922
KEY_partialderivative :: 2287
KEY_percent :: 37
KEY_period :: 46
KEY_periodcentered :: 183
KEY_permille :: 2773
KEY_phonographcopyright :: 2811
KEY_plus :: 43
KEY_plusminus :: 177
KEY_prescription :: 2772
KEY_prolongedsound :: 1200
KEY_punctspace :: 2726
KEY_q :: 113
KEY_quad :: 3020
KEY_question :: 63
KEY_questiondown :: 191
KEY_quotedbl :: 34
KEY_quoteleft :: 96
KEY_quoteright :: 39
KEY_r :: 114
KEY_racute :: 480
KEY_radical :: 2262
KEY_rcaron :: 504
KEY_rcedilla :: 947
KEY_registered :: 174
KEY_rightanglebracket :: 2750
KEY_rightarrow :: 2301
KEY_rightcaret :: 2982
KEY_rightdoublequotemark :: 2771
KEY_rightmiddlecurlybrace :: 2224
KEY_rightmiddlesummation :: 2231
KEY_rightopentriangle :: 2765
KEY_rightpointer :: 2795
KEY_rightshoe :: 3032
KEY_rightsinglequotemark :: 2769
KEY_rightt :: 2549
KEY_righttack :: 3068
KEY_s :: 115
KEY_sabovedot :: 16784993
KEY_sacute :: 438
KEY_scaron :: 441
KEY_scedilla :: 442
KEY_schwa :: 16777817
KEY_scircumflex :: 766
KEY_script_switch :: 65406
KEY_seconds :: 2775
KEY_section :: 167
KEY_semicolon :: 59
KEY_semivoicedsound :: 1247
KEY_seveneighths :: 2758
KEY_sevensubscript :: 16785543
KEY_sevensuperior :: 16785527
KEY_signaturemark :: 2762
KEY_signifblank :: 2732
KEY_similarequal :: 2249
KEY_singlelowquotemark :: 2813
KEY_sixsubscript :: 16785542
KEY_sixsuperior :: 16785526
KEY_slash :: 47
KEY_soliddiamond :: 2528
KEY_space :: 32
KEY_squareroot :: 16785946
KEY_ssharp :: 223
KEY_sterling :: 163
KEY_stricteq :: 16786019
KEY_t :: 116
KEY_tabovedot :: 16785003
KEY_tcaron :: 443
KEY_tcedilla :: 510
KEY_telephone :: 2809
KEY_telephonerecorder :: 2810
KEY_therefore :: 2240
KEY_thinspace :: 2727
KEY_thorn :: 254
KEY_threeeighths :: 2756
KEY_threefifths :: 2740
KEY_threequarters :: 190
KEY_threesubscript :: 16785539
KEY_threesuperior :: 179
KEY_tintegral :: 16785965
KEY_topintegral :: 2212
KEY_topleftparens :: 2219
KEY_topleftradical :: 2210
KEY_topleftsqbracket :: 2215
KEY_topleftsummation :: 2225
KEY_toprightparens :: 2221
KEY_toprightsqbracket :: 2217
KEY_toprightsummation :: 2229
KEY_topt :: 2551
KEY_topvertsummationconnector :: 2227
KEY_trademark :: 2761
KEY_trademarkincircle :: 2763
KEY_tslash :: 956
KEY_twofifths :: 2739
KEY_twosubscript :: 16785538
KEY_twosuperior :: 178
KEY_twothirds :: 2737
KEY_u :: 117
KEY_uacute :: 250
KEY_ubelowdot :: 16785125
KEY_ubreve :: 765
KEY_ucircumflex :: 251
KEY_udiaeresis :: 252
KEY_udoubleacute :: 507
KEY_ugrave :: 249
KEY_uhook :: 16785127
KEY_uhorn :: 16777648
KEY_uhornacute :: 16785129
KEY_uhornbelowdot :: 16785137
KEY_uhorngrave :: 16785131
KEY_uhornhook :: 16785133
KEY_uhorntilde :: 16785135
KEY_umacron :: 1022
KEY_underbar :: 3014
KEY_underscore :: 95
KEY_union :: 2269
KEY_uogonek :: 1017
KEY_uparrow :: 2300
KEY_upcaret :: 2985
KEY_upleftcorner :: 2540
KEY_uprightcorner :: 2539
KEY_upshoe :: 3011
KEY_upstile :: 3027
KEY_uptack :: 3022
KEY_uring :: 505
KEY_utilde :: 1021
KEY_v :: 118
KEY_variation :: 2241
KEY_vertbar :: 2552
KEY_vertconnector :: 2214
KEY_voicedsound :: 1246
KEY_vt :: 2537
KEY_w :: 119
KEY_wacute :: 16785027
KEY_wcircumflex :: 16777589
KEY_wdiaeresis :: 16785029
KEY_wgrave :: 16785025
KEY_x :: 120
KEY_xabovedot :: 16785035
KEY_y :: 121
KEY_yacute :: 253
KEY_ybelowdot :: 16785141
KEY_ycircumflex :: 16777591
KEY_ydiaeresis :: 255
KEY_yen :: 165
KEY_ygrave :: 16785139
KEY_yhook :: 16785143
KEY_ytilde :: 16785145
KEY_z :: 122
KEY_zabovedot :: 447
KEY_zacute :: 444
KEY_zcaron :: 446
KEY_zerosubscript :: 16785536
KEY_zerosuperior :: 16785520
KEY_zstroke :: 16777654
// A mask covering all entries in `GdkModifierType`.
MODIFIER_MASK :: 469769999
// This is the priority that the idle handler processing surface updates
// is given in the main loop.
PRIORITY_REDRAW :: 120

foreign import lib "system:gtk-4"

foreign lib {
	// Draws GL content onto a cairo context.
	//
	// It takes a render buffer ID (@source_type == GL_RENDERBUFFER) or a texture
	// id (@source_type == GL_TEXTURE) and draws it onto @cr with an OVER operation,
	// respecting the current clip. The top left corner of the rectangle specified
	// by @x, @y, @width and @height will be drawn at the current (0,0) position of
	// the `cairo_t`.
	//
	// This will work for *all* `cairo_t`, as long as @surface is realized, but the
	// fallback implementation that reads back the pixels from the buffer may be
	// used in the general case. In the case of direct drawing to a surface with
	// no special effects applied to @cr it will however use a more efficient
	// approach.
	//
	// For GL_RENDERBUFFER the code will always fall back to software for buffers
	// with alpha components, so make sure you use GL_TEXTURE if using alpha.
	//
	// Calling this may change the current GL context.
	@(link_name = "gdk_cairo_draw_from_gl")
	cairo_draw_from_gl :: proc(cr: ^cairo.Context, surface: ^Surface, source: c.int, source_type: c.int, buffer_scale: c.int, x: c.int, y: c.int, width: c.int, height: c.int) ---
	// Adds the given rectangle to the current path of @cr.
	@(link_name = "gdk_cairo_rectangle")
	cairo_rectangle :: proc(cr: ^cairo.Context, rectangle: ^Rectangle) ---
	// Adds the given region to the current path of @cr.
	@(link_name = "gdk_cairo_region")
	cairo_region :: proc(cr: ^cairo.Context, region: ^cairo.Region) ---
	// Creates region that covers the area where the given
	// @surface is more than 50% opaque.
	//
	// This function takes into account device offsets that might be
	// set with cairo_surface_set_device_offset().
	// return transfer: full, nullable: false
	@(link_name = "gdk_cairo_region_create_from_surface")
	cairo_region_create_from_surface :: proc(surface: ^cairo.Surface) -> ^cairo.Region ---
	// Sets the given pixbuf as the source pattern for @cr.
	//
	// The pattern has an extend mode of %CAIRO_EXTEND_NONE and is aligned
	// so that the origin of @pixbuf is @pixbuf_x, @pixbuf_y.
	@(link_name = "gdk_cairo_set_source_pixbuf")
	cairo_set_source_pixbuf :: proc(cr: ^cairo.Context, pixbuf: ^gdkpixbuf.Pixbuf, pixbuf_x: c.double, pixbuf_y: c.double) ---
	// Sets the specified `GdkRGBA` as the source color of @cr.
	@(link_name = "gdk_cairo_set_source_rgba")
	cairo_set_source_rgba :: proc(cr: ^cairo.Context, rgba: ^RGBA) ---
	// Returns the color state object representing the oklab color space.
	//
	// This is a perceptually uniform color state.
	// return transfer: full, nullable: false
	@(link_name = "gdk_color_state_get_oklab")
	color_state_get_oklab :: proc() -> ^ColorState ---
	// Returns the color state object representing the oklch color space.
	//
	// This is the polar variant of oklab, in which the hue is encoded as
	// a polar coordinate.
	// return transfer: full, nullable: false
	@(link_name = "gdk_color_state_get_oklch")
	color_state_get_oklch :: proc() -> ^ColorState ---
	// Returns the color state object representing the linear rec2100 color space.
	//
	// This color state uses the primaries defined by BT.2020-2 and BT.2100-0 and a linear
	// transfer function.
	//
	// It is equivalent to the [Cicp](class.CicpParams.html) tuple 9/8/0/1.
	//
	// See e.g. [the CSS HDR Module](https://drafts.csswg.org/css-color-hdr/#valdef-color-rec2100-linear)
	// for details about this colorstate.
	// return transfer: full, nullable: false
	@(link_name = "gdk_color_state_get_rec2100_linear")
	color_state_get_rec2100_linear :: proc() -> ^ColorState ---
	// Returns the color state object representing the rec2100-pq color space.
	//
	// This color state uses the primaries defined by BT.2020-2 and BT.2100-0 and the transfer
	// function defined by SMPTE ST 2084 and BT.2100-2.
	//
	// It is equivalent to the [Cicp](class.CicpParams.html) tuple 9/16/0/1.
	//
	// See e.g. [the CSS HDR Module](https://drafts.csswg.org/css-color-hdr/#valdef-color-rec2100-pq)
	// for details about this colorstate.
	// return transfer: full, nullable: false
	@(link_name = "gdk_color_state_get_rec2100_pq")
	color_state_get_rec2100_pq :: proc() -> ^ColorState ---
	// Returns the color state object representing the sRGB color space.
	//
	// This color state uses the primaries defined by BT.709-6 and the transfer function
	// defined by IEC 61966-2-1.
	//
	// It is equivalent to the [Cicp](class.CicpParams.html) tuple 1/13/0/1.
	//
	// See e.g. [the CSS Color Module](https://www.w3.org/TR/css-color-4/#predefined-sRGB)
	// for details about this colorstate.
	// return transfer: full, nullable: false
	@(link_name = "gdk_color_state_get_srgb")
	color_state_get_srgb :: proc() -> ^ColorState ---
	// Returns the color state object representing the linearized sRGB color space.
	//
	// This color state uses the primaries defined by BT.709-6 and a linear transfer function.
	//
	// It is equivalent to the [Cicp](class.CicpParams.html) tuple 1/8/0/1.
	//
	// See e.g. [the CSS Color Module](https://www.w3.org/TR/css-color-4/#predefined-sRGB-linear)
	// for details about this colorstate.
	// return transfer: full, nullable: false
	@(link_name = "gdk_color_state_get_srgb_linear")
	color_state_get_srgb_linear :: proc() -> ^ColorState ---
	// Reads content from the given input stream and deserialize it, asynchronously.
	//
	// The default I/O priority is `G_PRIORITY_DEFAULT` (i.e. 0), and lower numbers
	// indicate a higher priority.
	@(link_name = "gdk_content_deserialize_async")
	content_deserialize_async :: proc(stream: ^gio.InputStream, mime_type: cstring, type_: c.size_t, io_priority: c.int, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes a content deserialization operation.
	@(link_name = "gdk_content_deserialize_finish")
	content_deserialize_finish_c :: proc(result: ^gio.AsyncResult, value: ^gobject.Value, error_: ^^glib.Error) -> b32 ---
	// Parses the given @string into `GdkContentFormats` and
	// returns the formats.
	//
	// Strings printed via [method@Gdk.ContentFormats.to_string]
	// can be read in again successfully using this function.
	//
	// If @string does not describe valid content formats, %NULL
	// is returned.
	// return transfer: full, nullable: true
	@(link_name = "gdk_content_formats_parse")
	content_formats_parse :: proc(string_: cstring) -> ^ContentFormats ---
	// Registers a function to deserialize object of a given type.
	//
	// Since 4.20, when looking up a deserializer to use, GTK will
	// use the last registered deserializer for a given mime type,
	// so applications can override the built-in deserializers.
	@(link_name = "gdk_content_register_deserializer")
	content_register_deserializer :: proc(mime_type: cstring, type_: c.size_t, deserialize: ContentDeserializeFunc, data: rawptr, notify: glib.DestroyNotify) ---
	// Registers a function to serialize objects of a given type.
	//
	// Since 4.20, when looking up a serializer to use, GTK will
	// use the last registered serializer for a given mime type,
	// so applications can override the built-in serializers.
	@(link_name = "gdk_content_register_serializer")
	content_register_serializer :: proc(type_: c.size_t, mime_type: cstring, serialize: ContentSerializeFunc, data: rawptr, notify: glib.DestroyNotify) ---
	// Serialize content and write it to the given output stream, asynchronously.
	//
	// The default I/O priority is %G_PRIORITY_DEFAULT (i.e. 0), and lower numbers
	// indicate a higher priority.
	@(link_name = "gdk_content_serialize_async")
	content_serialize_async :: proc(stream: ^gio.OutputStream, mime_type: cstring, value: ^gobject.Value, io_priority: c.int, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes a content serialization operation.
	@(link_name = "gdk_content_serialize_finish")
	content_serialize_finish_c :: proc(result: ^gio.AsyncResult, error_: ^^glib.Error) -> b32 ---
	// Registers an error quark for [class@Gdk.DmabufTexture] errors.
	@(link_name = "gdk_dmabuf_error_quark")
	dmabuf_error_quark :: proc() -> glib.Quark ---
	// Checks if @action represents a single action or includes
	// multiple actions.
	//
	// When @action is `GDK_ACTION_NONE` - ie no action was given, `TRUE`
	// is returned.
	@(link_name = "gdk_drag_action_is_unique")
	drag_action_is_unique :: proc(action: DragAction) -> b32 ---
	// Returns the relative angle from @event1 to @event2.
	//
	// The relative angle is the angle between the X axis and the line
	// through both events' positions. The rotation direction for positive
	// angles is from the positive X axis towards the positive Y axis.
	//
	// This assumes that both events have X/Y information.
	// If not, this function returns %FALSE.
	@(link_name = "gdk_events_get_angle")
	events_get_angle_c :: proc(event1: ^Event, event2: ^Event, angle: ^c.double) -> b32 ---
	// Returns the point halfway between the events' positions.
	//
	// This assumes that both events have X/Y information.
	// If not, this function returns %FALSE.
	@(link_name = "gdk_events_get_center")
	events_get_center_c :: proc(event1: ^Event, event2: ^Event, x: ^c.double, y: ^c.double) -> b32 ---
	// Returns the distance between the event locations.
	//
	// This assumes that both events have X/Y information.
	// If not, this function returns %FALSE.
	@(link_name = "gdk_events_get_distance")
	events_get_distance_c :: proc(event1: ^Event, event2: ^Event, distance: ^c.double) -> b32 ---
	// Registers an error quark for [class@Gdk.GLContext] errors.
	@(link_name = "gdk_gl_error_quark")
	gl_error_quark :: proc() -> glib.Quark ---
	// Canonicalizes the given mime type and interns the result.
	//
	// If @string is not a valid mime type, %NULL is returned instead.
	// See RFC 2048 for the syntax if mime types.
	// return transfer: none, nullable: true
	@(link_name = "gdk_intern_mime_type")
	intern_mime_type :: proc(string_: cstring) -> cstring ---
	// Obtains the upper- and lower-case versions of the keyval @symbol.
	//
	// Examples of keyvals are `GDK_KEY_a`, `GDK_KEY_Enter`, `GDK_KEY_F1`, etc.
	@(link_name = "gdk_keyval_convert_case")
	keyval_convert_case_c :: proc(symbol: c.uint, lower: ^c.uint, upper: ^c.uint) ---
	// Converts a key name to a key value.
	//
	// The names are the same as those in the
	// `gdk/gdkkeysyms.h` header file
	// but without the leading “GDK_KEY_”.
	@(link_name = "gdk_keyval_from_name")
	keyval_from_name :: proc(keyval_name: cstring) -> c.uint ---
	// Gets keyvals that are 'aliases' for @keyval.
	//
	// Aliases are meant to be functionally equivalent and
	// should be treated the same with respect to keyboard
	// shortcuts, etc. An example are keypad keys that are
	// aliases for their normal counterpart, such as
	// `GDK_KEY_KP_Left` and `GDK_KEY_Left`.
	// return transfer: none, nullable: true
	@(link_name = "gdk_keyval_get_aliases")
	keyval_get_aliases_c :: proc(keyval: c.uint, n_aliases: ^c.uint) -> [^]c.uint ---
	// Returns true if the given key value is in lower case.
	@(link_name = "gdk_keyval_is_lower")
	keyval_is_lower :: proc(keyval: c.uint) -> b32 ---
	// Returns true if the given key value is in upper case.
	@(link_name = "gdk_keyval_is_upper")
	keyval_is_upper :: proc(keyval: c.uint) -> b32 ---
	// Converts a key value into a symbolic name.
	//
	// The names are the same as those in the
	// `gdk/gdkkeysyms.h` header file
	// but without the leading “GDK_KEY_”.
	// return transfer: none, nullable: true
	@(link_name = "gdk_keyval_name")
	keyval_name :: proc(keyval: c.uint) -> cstring ---
	// Converts a key value to lower case, if applicable.
	@(link_name = "gdk_keyval_to_lower")
	keyval_to_lower :: proc(keyval: c.uint) -> c.uint ---
	// Converts from a GDK key symbol to the corresponding Unicode
	// character.
	//
	// Note that the conversion does not take the current locale
	// into consideration, which might be expected for particular
	// keyvals, such as `GDK_KEY_KP_Decimal`.
	@(link_name = "gdk_keyval_to_unicode")
	keyval_to_unicode :: proc(keyval: c.uint) -> u32 ---
	// Converts a key value to upper case, if applicable.
	@(link_name = "gdk_keyval_to_upper")
	keyval_to_upper :: proc(keyval: c.uint) -> c.uint ---
	// Returns a paintable that has the given intrinsic size and draws nothing.
	//
	// This is often useful for implementing the
	// [vfunc@Gdk.Paintable.get_current_image] virtual function
	// when the paintable is in an incomplete state (like a
	// [GtkMediaStream](../gtk4/class.MediaStream.html) before receiving
	// the first frame).
	// return transfer: full, nullable: false
	@(link_name = "gdk_paintable_new_empty")
	paintable_new_empty :: proc(intrinsic_width: c.int, intrinsic_height: c.int) -> ^Paintable ---
	// Transfers image data from a `cairo_surface_t` and converts it
	// to a `GdkPixbuf`.
	//
	// This allows you to efficiently read individual pixels from cairo surfaces.
	//
	// This function will create an RGB pixbuf with 8 bits per channel.
	// The pixbuf will contain an alpha channel if the @surface contains one.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_get_from_surface")
	pixbuf_get_from_surface :: proc(surface: ^cairo.Surface, src_x: c.int, src_y: c.int, width: c.int, height: c.int) -> ^gdkpixbuf.Pixbuf ---
	// Creates a new pixbuf from @texture.
	//
	// This should generally not be used in newly written code as later
	// stages will almost certainly convert the pixbuf back into a texture
	// to draw it on screen.
	// return transfer: full, nullable: true
	@(link_name = "gdk_pixbuf_get_from_texture")
	pixbuf_get_from_texture :: proc(texture: ^Texture) -> ^gdkpixbuf.Pixbuf ---
	// Sets a list of backends that GDK should try to use.
	//
	// This can be useful if your application does not
	// work with certain GDK backends.
	//
	// By default, GDK tries all included backends.
	//
	// For example:
	//
	// ```c
	// gdk_set_allowed_backends ("wayland,macos,*");
	// ```
	//
	// instructs GDK to try the Wayland backend first, followed by the
	// MacOs backend, and then all others.
	//
	// If the `GDK_BACKEND` environment variable is set, it determines
	// what backends are tried in what order, while still respecting the
	// set of allowed backends that are specified by this function.
	//
	// The possible backend names are:
	//
	//   - `broadway`
	//   - `macos`
	//   - `wayland`.
	//   - `win32`
	//   - `x11`
	//
	// You can also include a `*` in the list to try all remaining backends.
	//
	// This call must happen prior to functions that open a display, such
	// as [func@Gdk.Display.open], `gtk_init()`, or `gtk_init_check()`
	// in order to take effect.
	@(link_name = "gdk_set_allowed_backends")
	set_allowed_backends :: proc(backends: cstring) ---
	// Registers an error quark for [class@Gdk.Texture] errors.
	@(link_name = "gdk_texture_error_quark")
	texture_error_quark :: proc() -> glib.Quark ---
	// Converts from a Unicode character to a key symbol.
	@(link_name = "gdk_unicode_to_keyval")
	unicode_to_keyval :: proc(wc: u32) -> c.uint ---
	// Registers an error quark for [class@Gdk.VulkanContext] errors.
	@(link_name = "gdk_vulkan_error_quark")
	vulkan_error_quark :: proc() -> glib.Quark ---
	@(link_name = "gdk_axis_use_get_type")
	axis_use_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_cicp_range_get_type")
	cicp_range_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_color_channel_get_type")
	color_channel_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_crossing_mode_get_type")
	crossing_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_device_pad_feature_get_type")
	device_pad_feature_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_device_tool_type_get_type")
	device_tool_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_dmabuf_error_get_type")
	dmabuf_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_drag_cancel_reason_get_type")
	drag_cancel_reason_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_event_type_get_type")
	event_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_frame_result_get_type")
	frame_result_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_fullscreen_mode_get_type")
	fullscreen_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_gl_error_get_type")
	gl_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_gravity_get_type")
	gravity_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_input_source_get_type")
	input_source_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_key_match_get_type")
	key_match_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_memory_format_get_type")
	memory_format_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_notify_type_get_type")
	notify_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_scroll_direction_get_type")
	scroll_direction_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_scroll_relative_direction_get_type")
	scroll_relative_direction_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_scroll_unit_get_type")
	scroll_unit_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_subpixel_layout_get_type")
	subpixel_layout_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_surface_edge_get_type")
	surface_edge_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_texture_error_get_type")
	texture_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_titlebar_gesture_get_type")
	titlebar_gesture_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_touchpad_gesture_phase_get_type")
	touchpad_gesture_phase_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_vulkan_error_get_type")
	vulkan_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_anchor_hints_get_type")
	anchor_hints_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_axis_flags_get_type")
	axis_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_drag_action_get_type")
	drag_action_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_frame_clock_phase_get_type")
	frame_clock_phase_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_gl_api_get_type")
	gl_api_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_modifier_type_get_type")
	modifier_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_paintable_flags_get_type")
	paintable_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_seat_capabilities_get_type")
	seat_capabilities_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_toplevel_capabilities_get_type")
	toplevel_capabilities_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_toplevel_state_get_type")
	toplevel_state_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_color_state_get_type")
	color_state_get_type :: proc() -> c.size_t ---
	// Create a [class@Gdk.CicpParams] representing the colorstate.
	//
	// It is not guaranteed that every `GdkColorState` can be
	// represented with Cicp parameters. If that is the case,
	// this function returns `NULL`.
	// return transfer: full, nullable: true
	@(link_name = "gdk_color_state_create_cicp_params")
	color_state_create_cicp_params :: proc(self: ^ColorState) -> ^CicpParams ---
	// Compares two `GdkColorStates` for equality.
	//
	// Note that this function is not guaranteed to be perfect and two objects
	// describing the same color state may compare not equal. However, different
	// color states will never compare equal.
	@(link_name = "gdk_color_state_equal")
	color_state_equal :: proc(self: ^ColorState, other: ^ColorState) -> b32 ---
	// Compares two `GdkColorStates` for equivalence.
	//
	// Two objects that represent the same color state should be equivalent,
	// even though they may not be equal in the sense of [method@Gdk.ColorState.equal].
	@(link_name = "gdk_color_state_equivalent")
	color_state_equivalent :: proc(self: ^ColorState, other: ^ColorState) -> b32 ---
	// Increase the reference count of @self.
	// return transfer: full, nullable: false
	@(link_name = "gdk_color_state_ref")
	color_state_ref :: proc(self: ^ColorState) -> ^ColorState ---
	// Decrease the reference count of @self.
	//
	// Unless @self is static, it will be freed
	// when the reference count reaches zero.
	@(link_name = "gdk_color_state_unref")
	color_state_unref :: proc(self: ^ColorState) ---
	@(link_name = "gdk_content_formats_get_type")
	content_formats_get_type :: proc() -> c.size_t ---
	// Creates a new `GdkContentFormats` from an array of mime types.
	//
	// The mime types must be valid and different from each other or the
	// behavior of the return value is undefined. If you cannot guarantee
	// this, use [struct@Gdk.ContentFormatsBuilder] instead.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_formats_new")
	content_formats_new_c :: proc(mime_types: [^]cstring, n_mime_types: c.uint) -> ^ContentFormats ---
	// Creates a new `GdkContentFormats` for a given `GType`.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_formats_new_for_gtype")
	content_formats_new_for_gtype :: proc(type_: c.size_t) -> ^ContentFormats ---
	// Checks if a given `GType` is part of the given @formats.
	@(link_name = "gdk_content_formats_contain_gtype")
	content_formats_contain_gtype :: proc(formats: ^ContentFormats, type_: c.size_t) -> b32 ---
	// Checks if a given mime type is part of the given @formats.
	@(link_name = "gdk_content_formats_contain_mime_type")
	content_formats_contain_mime_type :: proc(formats: ^ContentFormats, mime_type: cstring) -> b32 ---
	// Gets the `GType`s included in @formats.
	//
	// Note that @formats may not contain any `GType`s, in particular when
	// they are empty. In that case %NULL will be returned.
	// return transfer: none, nullable: true
	@(link_name = "gdk_content_formats_get_gtypes")
	content_formats_get_gtypes_c :: proc(formats: ^ContentFormats, n_gtypes: ^c.size_t) -> [^]c.size_t ---
	// Gets the mime types included in @formats.
	//
	// Note that @formats may not contain any mime types, in particular
	// when they are empty. In that case %NULL will be returned.
	// return transfer: none, nullable: true
	@(link_name = "gdk_content_formats_get_mime_types")
	content_formats_get_mime_types_c :: proc(formats: ^ContentFormats, n_mime_types: ^c.size_t) -> [^]cstring ---
	// Returns whether the content formats contain any formats.
	@(link_name = "gdk_content_formats_is_empty")
	content_formats_is_empty :: proc(formats: ^ContentFormats) -> b32 ---
	// Checks if @first and @second have any matching formats.
	@(link_name = "gdk_content_formats_match")
	content_formats_match :: proc(first: ^ContentFormats, second: ^ContentFormats) -> b32 ---
	// Finds the first `GType` from @first that is also contained
	// in @second.
	//
	// If no matching `GType` is found, %G_TYPE_INVALID is returned.
	@(link_name = "gdk_content_formats_match_gtype")
	content_formats_match_gtype :: proc(first: ^ContentFormats, second: ^ContentFormats) -> c.size_t ---
	// Finds the first mime type from @first that is also contained
	// in @second.
	//
	// If no matching mime type is found, %NULL is returned.
	// return transfer: none, nullable: true
	@(link_name = "gdk_content_formats_match_mime_type")
	content_formats_match_mime_type :: proc(first: ^ContentFormats, second: ^ContentFormats) -> cstring ---
	// Prints the given @formats into a string for human consumption.
	//
	// The result of this function can later be parsed with
	// [func@Gdk.ContentFormats.parse].
	@(link_name = "gdk_content_formats_print")
	content_formats_print :: proc(formats: ^ContentFormats, string_: ^glib.String) ---
	// Increases the reference count of a `GdkContentFormats` by one.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_formats_ref")
	content_formats_ref :: proc(formats: ^ContentFormats) -> ^ContentFormats ---
	// Prints the given @formats into a human-readable string.
	//
	// The resulting string can be parsed with [func@Gdk.ContentFormats.parse].
	//
	// This is a small wrapper around [method@Gdk.ContentFormats.print]
	// to help when debugging.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_formats_to_string")
	content_formats_to_string :: proc(formats: ^ContentFormats) -> cstring ---
	// Append all missing types from @second to @first, in the order
	// they had in @second.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_formats_union")
	content_formats_union :: proc(first: ^ContentFormats, second: ^ContentFormats) -> ^ContentFormats ---
	// Add GTypes for mime types in @formats for which deserializers are
	// registered.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_formats_union_deserialize_gtypes")
	content_formats_union_deserialize_gtypes :: proc(formats: ^ContentFormats) -> ^ContentFormats ---
	// Add mime types for GTypes in @formats for which deserializers are
	// registered.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_formats_union_deserialize_mime_types")
	content_formats_union_deserialize_mime_types :: proc(formats: ^ContentFormats) -> ^ContentFormats ---
	// Add GTypes for the mime types in @formats for which serializers are
	// registered.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_formats_union_serialize_gtypes")
	content_formats_union_serialize_gtypes :: proc(formats: ^ContentFormats) -> ^ContentFormats ---
	// Add mime types for GTypes in @formats for which serializers are
	// registered.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_formats_union_serialize_mime_types")
	content_formats_union_serialize_mime_types :: proc(formats: ^ContentFormats) -> ^ContentFormats ---
	// Decreases the reference count of a `GdkContentFormats` by one.
	//
	// If the resulting reference count is zero, frees the formats.
	@(link_name = "gdk_content_formats_unref")
	content_formats_unref :: proc(formats: ^ContentFormats) ---
	@(link_name = "gdk_content_formats_builder_get_type")
	content_formats_builder_get_type :: proc() -> c.size_t ---
	// Create a new `GdkContentFormatsBuilder` object.
	//
	// The resulting builder would create an empty `GdkContentFormats`.
	// Use addition functions to add types to it.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_formats_builder_new")
	content_formats_builder_new :: proc() -> ^ContentFormatsBuilder ---
	// Appends all formats from @formats to @builder, skipping those that
	// already exist.
	@(link_name = "gdk_content_formats_builder_add_formats")
	content_formats_builder_add_formats :: proc(builder: ^ContentFormatsBuilder, formats: ^ContentFormats) ---
	// Appends @type to @builder if it has not already been added.
	@(link_name = "gdk_content_formats_builder_add_gtype")
	content_formats_builder_add_gtype :: proc(builder: ^ContentFormatsBuilder, type_: c.size_t) ---
	// Appends @mime_type to @builder if it has not already been added.
	@(link_name = "gdk_content_formats_builder_add_mime_type")
	content_formats_builder_add_mime_type :: proc(builder: ^ContentFormatsBuilder, mime_type: cstring) ---
	// Acquires a reference on the given @builder.
	//
	// This function is intended primarily for bindings.
	// `GdkContentFormatsBuilder` objects should not be kept around.
	@(link_name = "gdk_content_formats_builder_ref")
	content_formats_builder_ref :: proc(builder: ^ContentFormatsBuilder) -> ^ContentFormatsBuilder ---
	// Creates a new `GdkContentFormats` from the given @builder.
	//
	// The given `GdkContentFormatsBuilder` is reset once this function returns;
	// you cannot call this function multiple times on the same @builder instance.
	//
	// This function is intended primarily for bindings. C code should use
	// [method@Gdk.ContentFormatsBuilder.free_to_formats].
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_formats_builder_to_formats")
	content_formats_builder_to_formats :: proc(builder: ^ContentFormatsBuilder) -> ^ContentFormats ---
	// Releases a reference on the given @builder.
	@(link_name = "gdk_content_formats_builder_unref")
	content_formats_builder_unref :: proc(builder: ^ContentFormatsBuilder) ---
	@(link_name = "gdk_dmabuf_formats_get_type")
	dmabuf_formats_get_type :: proc() -> c.size_t ---
	// Returns whether a given format is contained in @formats.
	@(link_name = "gdk_dmabuf_formats_contains")
	dmabuf_formats_contains :: proc(formats: ^DmabufFormats, fourcc: u32, modifier: u64) -> b32 ---
	// Returns whether @formats1 and @formats2 contain the
	// same dmabuf formats, in the same order.
	@(link_name = "gdk_dmabuf_formats_equal")
	dmabuf_formats_equal :: proc(formats1: ^DmabufFormats, formats2: ^DmabufFormats) -> b32 ---
	// Gets the fourcc code and modifier for a format
	// that is contained in @formats.
	@(link_name = "gdk_dmabuf_formats_get_format")
	dmabuf_formats_get_format_c :: proc(formats: ^DmabufFormats, idx: c.size_t, fourcc: ^u32, modifier: ^u64) ---
	// Returns the number of formats that the @formats object
	// contains.
	//
	// Note that DMA buffers are a Linux concept, so on other
	// platforms, [method@Gdk.DmabufFormats.get_n_formats] will
	// always return zero.
	@(link_name = "gdk_dmabuf_formats_get_n_formats")
	dmabuf_formats_get_n_formats :: proc(formats: ^DmabufFormats) -> c.size_t ---
	// Increases the reference count of @formats.
	// return transfer: full, nullable: false
	@(link_name = "gdk_dmabuf_formats_ref")
	dmabuf_formats_ref :: proc(formats: ^DmabufFormats) -> ^DmabufFormats ---
	// Decreases the reference count of @formats.
	//
	// When the reference count reaches zero,
	// the object is freed.
	@(link_name = "gdk_dmabuf_formats_unref")
	dmabuf_formats_unref :: proc(formats: ^DmabufFormats) ---
	@(link_name = "gdk_drag_surface_size_get_type")
	drag_surface_size_get_type :: proc() -> c.size_t ---
	// Sets the size the drag surface prefers to be resized to.
	@(link_name = "gdk_drag_surface_size_set_size")
	drag_surface_size_set_size :: proc(size: ^DragSurfaceSize, width: c.int, height: c.int) ---
	@(link_name = "gdk_event_sequence_get_type")
	event_sequence_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_file_list_get_type")
	file_list_get_type :: proc() -> c.size_t ---
	// Creates a new `GdkFileList` for the given array of files.
	//
	// This function is meant to be used by language bindings.
	// return transfer: full, nullable: false
	@(link_name = "gdk_file_list_new_from_array")
	file_list_new_from_array_c :: proc(files: [^]^gio.File, n_files: c.size_t) -> ^FileList ---
	// Creates a new files list container from a singly linked list of
	// `GFile` instances.
	//
	// This function is meant to be used by language bindings
	// return transfer: full, nullable: false
	@(link_name = "gdk_file_list_new_from_list")
	file_list_new_from_list :: proc(files: ^glib.SList) -> ^FileList ---
	// Retrieves the list of files inside a `GdkFileList`.
	//
	// This function is meant for language bindings.
	// return transfer: container, nullable: false
	@(link_name = "gdk_file_list_get_files")
	file_list_get_files :: proc(file_list: ^FileList) -> ^glib.SList ---
	@(link_name = "gdk_frame_timings_get_type")
	frame_timings_get_type :: proc() -> c.size_t ---
	// Returns whether @timings are complete.
	//
	// The timing information in a `GdkFrameTimings` is filled in
	// incrementally as the frame as drawn and passed off to the
	// window system for processing and display to the user. The
	// accessor functions for `GdkFrameTimings` can return 0 to
	// indicate an unavailable value for two reasons: either because
	// the information is not yet available, or because it isn't
	// available at all.
	//
	// Once this function returns %TRUE for a frame, you can be
	// certain that no further values will become available and be
	// stored in the `GdkFrameTimings`.
	@(link_name = "gdk_frame_timings_get_complete")
	frame_timings_get_complete :: proc(timings: ^FrameTimings) -> b32 ---
	// Gets the frame counter value of the `GdkFrameClock` when
	// this frame was drawn.
	@(link_name = "gdk_frame_timings_get_frame_counter")
	frame_timings_get_frame_counter :: proc(timings: ^FrameTimings) -> i64 ---
	// Returns the frame time for the frame.
	//
	// This is the time value that is typically used to time
	// animations for the frame. See [method@Gdk.FrameClock.get_frame_time].
	@(link_name = "gdk_frame_timings_get_frame_time")
	frame_timings_get_frame_time :: proc(timings: ^FrameTimings) -> i64 ---
	// Gets the predicted time at which this frame will be displayed.
	//
	// Although no predicted time may be available, if one is available,
	// it will be available while the frame is being generated, in contrast
	// to [method@Gdk.FrameTimings.get_presentation_time], which is only
	// available after the frame has been presented.
	//
	// In general, if you are simply animating, you should use
	// [method@Gdk.FrameClock.get_frame_time] rather than this function,
	// but this function is useful for applications that want exact control
	// over latency. For example, a movie player may want this information
	// for Audio/Video synchronization.
	@(link_name = "gdk_frame_timings_get_predicted_presentation_time")
	frame_timings_get_predicted_presentation_time :: proc(timings: ^FrameTimings) -> i64 ---
	// Reurns the presentation time.
	//
	// This is the time at which the frame became visible to the user.
	@(link_name = "gdk_frame_timings_get_presentation_time")
	frame_timings_get_presentation_time :: proc(timings: ^FrameTimings) -> i64 ---
	// Gets the natural interval between presentation times for
	// the display that this frame was displayed on.
	//
	// Frame presentation usually happens during the “vertical
	// blanking interval”.
	@(link_name = "gdk_frame_timings_get_refresh_interval")
	frame_timings_get_refresh_interval :: proc(timings: ^FrameTimings) -> i64 ---
	// Gets the result of the frame cycle that recorded these timings.
	//
	// The timing information in a `GdkFrameTimings` is filled in
	// incrementally as the frame as drawn and passed off to the
	// window system for processing and display to the user. The
	// accessor functions for `GdkFrameTimings` can return 0 to
	// indicate an unavailable value for two reasons: either because
	// the information is not yet available, or because it isn't
	// available at all. Looking at the result of the timings gives
	// an explanation for why a value is not available.
	@(link_name = "gdk_frame_timings_get_result")
	frame_timings_get_result :: proc(timings: ^FrameTimings) -> FrameResult ---
	// Increases the reference count of @timings.
	// return transfer: full, nullable: false
	@(link_name = "gdk_frame_timings_ref")
	frame_timings_ref :: proc(timings: ^FrameTimings) -> ^FrameTimings ---
	// Decreases the reference count of @timings.
	//
	// If @timings is no longer referenced, it will be freed.
	@(link_name = "gdk_frame_timings_unref")
	frame_timings_unref :: proc(timings: ^FrameTimings) ---
	@(link_name = "gdk_popup_layout_get_type")
	popup_layout_get_type :: proc() -> c.size_t ---
	// Create a popup layout description.
	//
	// Used together with [method@Gdk.Popup.present] to describe how a popup
	// surface should be placed and behave on-screen.
	//
	// @anchor_rect is relative to the top-left corner of the surface's parent.
	// @rect_anchor and @surface_anchor determine anchor points on @anchor_rect
	// and surface to pin together.
	//
	// The position of @anchor_rect's anchor point can optionally be offset using
	// [method@Gdk.PopupLayout.set_offset], which is equivalent to offsetting the
	// position of surface.
	// return transfer: full, nullable: false
	@(link_name = "gdk_popup_layout_new")
	popup_layout_new :: proc(anchor_rect: ^Rectangle, rect_anchor: Gravity, surface_anchor: Gravity) -> ^PopupLayout ---
	// Makes a copy of @layout.
	// return transfer: full, nullable: false
	@(link_name = "gdk_popup_layout_copy")
	popup_layout_copy :: proc(layout: ^PopupLayout) -> ^PopupLayout ---
	// Check whether @layout and @other has identical layout properties.
	@(link_name = "gdk_popup_layout_equal")
	popup_layout_equal :: proc(layout: ^PopupLayout, other: ^PopupLayout) -> b32 ---
	// Get the anchor hints.
	@(link_name = "gdk_popup_layout_get_anchor_hints")
	popup_layout_get_anchor_hints :: proc(layout: ^PopupLayout) -> AnchorHints ---
	// Get the anchor rectangle.
	@(link_name = "gdk_popup_layout_get_anchor_rect")
	popup_layout_get_anchor_rect :: proc(layout: ^PopupLayout) -> ^Rectangle ---
	// Retrieves the offset for the anchor rectangle.
	@(link_name = "gdk_popup_layout_get_offset")
	popup_layout_get_offset_c :: proc(layout: ^PopupLayout, dx: ^c.int, dy: ^c.int) ---
	// Returns the anchor position on the anchor rectangle.
	@(link_name = "gdk_popup_layout_get_rect_anchor")
	popup_layout_get_rect_anchor :: proc(layout: ^PopupLayout) -> Gravity ---
	// Obtains the shadow widths of this layout.
	@(link_name = "gdk_popup_layout_get_shadow_width")
	popup_layout_get_shadow_width_c :: proc(layout: ^PopupLayout, left: ^c.int, right: ^c.int, top: ^c.int, bottom: ^c.int) ---
	// Returns the anchor position on the popup surface.
	@(link_name = "gdk_popup_layout_get_surface_anchor")
	popup_layout_get_surface_anchor :: proc(layout: ^PopupLayout) -> Gravity ---
	// Increases the reference count of @value.
	// return transfer: full, nullable: false
	@(link_name = "gdk_popup_layout_ref")
	popup_layout_ref :: proc(layout: ^PopupLayout) -> ^PopupLayout ---
	// Set new anchor hints.
	//
	// The set @anchor_hints determines how @surface will be moved
	// if the anchor points cause it to move off-screen. For example,
	// `GDK_ANCHOR_FLIP_X` will replace `GDK_GRAVITY_NORTH_WEST` with
	// `GDK_GRAVITY_NORTH_EAST` and vice versa if @surface extends
	// beyond the left or right edges of the monitor.
	@(link_name = "gdk_popup_layout_set_anchor_hints")
	popup_layout_set_anchor_hints :: proc(layout: ^PopupLayout, anchor_hints: AnchorHints) ---
	// Set the anchor rectangle.
	@(link_name = "gdk_popup_layout_set_anchor_rect")
	popup_layout_set_anchor_rect :: proc(layout: ^PopupLayout, anchor_rect: ^Rectangle) ---
	// Offset the position of the anchor rectangle with the given delta.
	@(link_name = "gdk_popup_layout_set_offset")
	popup_layout_set_offset :: proc(layout: ^PopupLayout, dx: c.int, dy: c.int) ---
	// Set the anchor on the anchor rectangle.
	@(link_name = "gdk_popup_layout_set_rect_anchor")
	popup_layout_set_rect_anchor :: proc(layout: ^PopupLayout, anchor: Gravity) ---
	// Sets the shadow width of the popup.
	//
	// The shadow width corresponds to the part of the computed
	// surface size that would consist of the shadow margin
	// surrounding the window, would there be any.
	@(link_name = "gdk_popup_layout_set_shadow_width")
	popup_layout_set_shadow_width :: proc(layout: ^PopupLayout, left: c.int, right: c.int, top: c.int, bottom: c.int) ---
	// Set the anchor on the popup surface.
	@(link_name = "gdk_popup_layout_set_surface_anchor")
	popup_layout_set_surface_anchor :: proc(layout: ^PopupLayout, anchor: Gravity) ---
	// Decreases the reference count of @value.
	@(link_name = "gdk_popup_layout_unref")
	popup_layout_unref :: proc(layout: ^PopupLayout) ---
	@(link_name = "gdk_rgba_get_type")
	rgba_get_type :: proc() -> c.size_t ---
	// Makes a copy of a `GdkRGBA`.
	//
	// The result must be freed through [method@Gdk.RGBA.free].
	// return transfer: full, nullable: false
	@(link_name = "gdk_rgba_copy")
	rgba_copy :: proc(rgba: ^RGBA) -> ^RGBA ---
	// Compares two `GdkRGBA` colors.
	@(link_name = "gdk_rgba_equal")
	rgba_equal :: proc(p1: ^RGBA, p2: ^RGBA) -> b32 ---
	// Frees a `GdkRGBA`.
	@(link_name = "gdk_rgba_free")
	rgba_free :: proc(rgba: ^RGBA) ---
	// A hash function suitable for using for a hash
	// table that stores `GdkRGBA`s.
	@(link_name = "gdk_rgba_hash")
	rgba_hash :: proc(p: ^RGBA) -> c.uint ---
	// Checks if an @rgba value is transparent.
	//
	// That is, drawing with the value would not produce any change.
	@(link_name = "gdk_rgba_is_clear")
	rgba_is_clear :: proc(rgba: ^RGBA) -> b32 ---
	// Checks if an @rgba value is opaque.
	//
	// That is, drawing with the value will not retain any results
	// from previous contents.
	@(link_name = "gdk_rgba_is_opaque")
	rgba_is_opaque :: proc(rgba: ^RGBA) -> b32 ---
	// Parses a textual representation of a color.
	//
	// The string can be either one of:
	//
	// - A standard name (Taken from the CSS specification).
	// - A hexadecimal value in the form “\#rgb”, “\#rrggbb”,
	//   “\#rrrgggbbb” or ”\#rrrrggggbbbb”
	// - A hexadecimal value in the form “\#rgba”, “\#rrggbbaa”,
	//   or ”\#rrrrggggbbbbaaaa”
	// - A RGB color in the form “rgb(r,g,b)” (In this case the color
	//   will have full opacity)
	// - A RGBA color in the form “rgba(r,g,b,a)”
	// - A HSL color in the form “hsl(h,s,l)”
	// - A HSLA color in the form “hsla(h,s,l,a)”
	//
	// Where “r”, “g”, “b” and “a” are respectively the red, green,
	// blue and alpha color values. In the last two cases, “r”, “g”,
	// and “b” are either integers in the range 0 to 255 or percentage
	// values in the range 0% to 100%, and a is a floating point value
	// in the range 0 to 1. The range for “h” is 0 to 360, and
	// “s”, “l” can be either numbers in the range 0 to 100 or
	// percentages.
	@(link_name = "gdk_rgba_parse")
	rgba_parse :: proc(rgba: ^RGBA, spec: cstring) -> b32 ---
	// Appends a representation of @rgba to @string.
	// return transfer: full, nullable: false
	@(link_name = "gdk_rgba_print")
	rgba_print :: proc(rgba: ^RGBA, string_: ^glib.String) -> ^glib.String ---
	// Returns a textual specification of @rgba in the form
	// `rgb(r,g,b)` or `rgba(r,g,b,a)`, where “r”, “g”, “b” and
	// “a” represent the red, green, blue and alpha values
	// respectively. “r”, “g”, and “b” are represented as integers
	// in the range 0 to 255, and “a” is represented as a floating
	// point value in the range 0 to 1.
	//
	// These string forms are string forms that are supported by
	// the CSS3 colors module, and can be parsed by [method@Gdk.RGBA.parse].
	//
	// Note that this string representation may lose some precision,
	// since “r”, “g” and “b” are represented as 8-bit integers. If
	// this is a concern, you should use a different representation.
	// return transfer: full, nullable: false
	@(link_name = "gdk_rgba_to_string")
	rgba_to_string :: proc(rgba: ^RGBA) -> cstring ---
	@(link_name = "gdk_rectangle_get_type")
	rectangle_get_type :: proc() -> c.size_t ---
	// Returns %TRUE if @rect contains the point described by @x and @y.
	@(link_name = "gdk_rectangle_contains_point")
	rectangle_contains_point :: proc(rect: ^Rectangle, x: c.int, y: c.int) -> b32 ---
	// Checks if the two given rectangles are equal.
	@(link_name = "gdk_rectangle_equal")
	rectangle_equal :: proc(rect1: ^Rectangle, rect2: ^Rectangle) -> b32 ---
	// Calculates the intersection of two rectangles.
	//
	// It is allowed for @dest to be the same as either @src1 or @src2.
	// If the rectangles do not intersect, @dest’s width and height is set
	// to 0 and its x and y values are undefined. If you are only interested
	// in whether the rectangles intersect, but not in the intersecting area
	// itself, pass %NULL for @dest.
	@(link_name = "gdk_rectangle_intersect")
	rectangle_intersect_c :: proc(src1: ^Rectangle, src2: ^Rectangle, dest: ^Rectangle) -> b32 ---
	// Calculates the union of two rectangles.
	//
	// The union of rectangles @src1 and @src2 is the smallest rectangle which
	// includes both @src1 and @src2 within it. It is allowed for @dest to be
	// the same as either @src1 or @src2.
	//
	// Note that this function does not ignore 'empty' rectangles (ie. with
	// zero width or height).
	@(link_name = "gdk_rectangle_union")
	rectangle_union_c :: proc(src1: ^Rectangle, src2: ^Rectangle, dest: ^Rectangle) ---
	@(link_name = "gdk_texture_downloader_get_type")
	texture_downloader_get_type :: proc() -> c.size_t ---
	// Creates a new texture downloader for @texture.
	//
	// By default, the downloader will convert the data to
	// the default memory format, and to the sRGB color state.
	// return transfer: full, nullable: false
	@(link_name = "gdk_texture_downloader_new")
	texture_downloader_new :: proc(texture: ^Texture) -> ^TextureDownloader ---
	// Creates a copy of the downloader.
	//
	// This function is meant for language bindings.
	// return transfer: full, nullable: false
	@(link_name = "gdk_texture_downloader_copy")
	texture_downloader_copy :: proc(self: ^TextureDownloader) -> ^TextureDownloader ---
	// Downloads the given texture pixels into a `GBytes`. The rowstride will
	// be stored in the stride value.
	//
	// This function will abort if it tries to download a large texture and
	// fails to allocate memory. If you think that may happen, you should handle
	// memory allocation yourself and use [method@Gdk.TextureDownloader.download_into]
	// once allocation succeeded.
	//
	// This function cannot be used with a multiplanar format. Use
	// [method@Gdk.TextureDownloader.download_bytes_with_planes] for that purpose.
	// return transfer: full, nullable: false
	@(link_name = "gdk_texture_downloader_download_bytes")
	texture_downloader_download_bytes_c :: proc(self: ^TextureDownloader, out_stride: ^c.size_t) -> ^glib.Bytes ---
	// Downloads the given texture pixels into a `GBytes`. The offsets and
	// strides of the resulting buffer will be stored in the respective values.
	//
	// If the format does have less than 4 planes, the remaining offsets and strides will be
	// set to `0`.
	// return transfer: full, nullable: false
	@(link_name = "gdk_texture_downloader_download_bytes_with_planes")
	texture_downloader_download_bytes_with_planes :: proc(self: ^TextureDownloader, out_offsets: ^[4]c.size_t, out_strides: ^[4]c.size_t) -> ^glib.Bytes ---
	// Downloads the @texture into local memory.
	//
	// This function cannot be used with a multiplanar format.
	@(link_name = "gdk_texture_downloader_download_into")
	texture_downloader_download_into :: proc(self: ^TextureDownloader, data: [^]u8, stride: c.size_t) ---
	// Frees the given downloader and all its associated resources.
	@(link_name = "gdk_texture_downloader_free")
	texture_downloader_free :: proc(self: ^TextureDownloader) ---
	// Gets the color state that the data will be downloaded in.
	// return transfer: full, nullable: false
	@(link_name = "gdk_texture_downloader_get_color_state")
	texture_downloader_get_color_state :: proc(self: ^TextureDownloader) -> ^ColorState ---
	// Gets the format that the data will be downloaded in.
	@(link_name = "gdk_texture_downloader_get_format")
	texture_downloader_get_format :: proc(self: ^TextureDownloader) -> MemoryFormat ---
	// Gets the texture that the downloader will download.
	@(link_name = "gdk_texture_downloader_get_texture")
	texture_downloader_get_texture :: proc(self: ^TextureDownloader) -> ^Texture ---
	// Sets the color state the downloader will convert the data to.
	//
	// By default, the sRGB colorstate returned by [func@ColorState.get_srgb]
	// is used.
	@(link_name = "gdk_texture_downloader_set_color_state")
	texture_downloader_set_color_state :: proc(self: ^TextureDownloader, color_state: ^ColorState) ---
	// Sets the format the downloader will download.
	//
	// By default, GDK_MEMORY_DEFAULT is set.
	@(link_name = "gdk_texture_downloader_set_format")
	texture_downloader_set_format :: proc(self: ^TextureDownloader, format: MemoryFormat) ---
	// Changes the texture the downloader will download.
	@(link_name = "gdk_texture_downloader_set_texture")
	texture_downloader_set_texture :: proc(self: ^TextureDownloader, texture: ^Texture) ---
	@(link_name = "gdk_toplevel_layout_get_type")
	toplevel_layout_get_type :: proc() -> c.size_t ---
	// Create a toplevel layout description.
	//
	// Used together with [method@Gdk.Toplevel.present] to describe
	// how a toplevel surface should be placed and behave on-screen.
	//
	// The size is in ”application pixels”, not
	// ”device pixels” (see [method@Gdk.Surface.get_scale]).
	// return transfer: full, nullable: false
	@(link_name = "gdk_toplevel_layout_new")
	toplevel_layout_new :: proc() -> ^ToplevelLayout ---
	// Create a new `GdkToplevelLayout` and copy the contents of @layout into it.
	// return transfer: full, nullable: false
	@(link_name = "gdk_toplevel_layout_copy")
	toplevel_layout_copy :: proc(layout: ^ToplevelLayout) -> ^ToplevelLayout ---
	// Check whether @layout and @other has identical layout properties.
	@(link_name = "gdk_toplevel_layout_equal")
	toplevel_layout_equal :: proc(layout: ^ToplevelLayout, other: ^ToplevelLayout) -> b32 ---
	// If the layout specifies whether to the toplevel should go fullscreen,
	// the value pointed to by @fullscreen is set to true if it should go
	// fullscreen, or false, if it should go unfullscreen.
	@(link_name = "gdk_toplevel_layout_get_fullscreen")
	toplevel_layout_get_fullscreen_c :: proc(layout: ^ToplevelLayout, fullscreen: ^b32) -> b32 ---
	// Returns the monitor that the layout is fullscreening
	// the surface on.
	// return transfer: none, nullable: true
	@(link_name = "gdk_toplevel_layout_get_fullscreen_monitor")
	toplevel_layout_get_fullscreen_monitor :: proc(layout: ^ToplevelLayout) -> ^Monitor ---
	// If the layout specifies whether to the toplevel should go maximized,
	// the value pointed to by @maximized is set to true if it should go
	// maximized, or false, if it should go unmaximized.
	@(link_name = "gdk_toplevel_layout_get_maximized")
	toplevel_layout_get_maximized_c :: proc(layout: ^ToplevelLayout, maximized: ^b32) -> b32 ---
	// Returns whether the layout should allow the user
	// to resize the surface.
	@(link_name = "gdk_toplevel_layout_get_resizable")
	toplevel_layout_get_resizable :: proc(layout: ^ToplevelLayout) -> b32 ---
	// Increases the reference count of @layout.
	// return transfer: full, nullable: false
	@(link_name = "gdk_toplevel_layout_ref")
	toplevel_layout_ref :: proc(layout: ^ToplevelLayout) -> ^ToplevelLayout ---
	// Sets whether the layout should cause the surface
	// to be fullscreen when presented.
	@(link_name = "gdk_toplevel_layout_set_fullscreen")
	toplevel_layout_set_fullscreen :: proc(layout: ^ToplevelLayout, fullscreen: b32, monitor: ^Monitor) ---
	// Sets whether the layout should cause the surface
	// to be maximized when presented.
	@(link_name = "gdk_toplevel_layout_set_maximized")
	toplevel_layout_set_maximized :: proc(layout: ^ToplevelLayout, maximized: b32) ---
	// Sets whether the layout should allow the user
	// to resize the surface after it has been presented.
	@(link_name = "gdk_toplevel_layout_set_resizable")
	toplevel_layout_set_resizable :: proc(layout: ^ToplevelLayout, resizable: b32) ---
	// Decreases the reference count of @layout.
	@(link_name = "gdk_toplevel_layout_unref")
	toplevel_layout_unref :: proc(layout: ^ToplevelLayout) ---
	@(link_name = "gdk_toplevel_size_get_type")
	toplevel_size_get_type :: proc() -> c.size_t ---
	// Retrieves the bounds the toplevel is placed within.
	//
	// The bounds represent the largest size a toplevel may have while still being
	// able to fit within some type of boundary. Depending on the backend, this may
	// be equivalent to the dimensions of the work area or the monitor on which the
	// window is being presented on, or something else that limits the way a
	// toplevel can be presented.
	@(link_name = "gdk_toplevel_size_get_bounds")
	toplevel_size_get_bounds_c :: proc(size: ^ToplevelSize, bounds_width: ^c.int, bounds_height: ^c.int) ---
	// Sets the minimum size of the toplevel.
	//
	// The minimum size corresponds to the limitations the toplevel can be shrunk
	// to, without resulting in incorrect painting. A user of a `GdkToplevel` should
	// calculate these given both the existing size, and the bounds retrieved from
	// the `GdkToplevelSize` object.
	//
	// The minimum size should be within the bounds (see
	// [method@Gdk.ToplevelSize.get_bounds]).
	@(link_name = "gdk_toplevel_size_set_min_size")
	toplevel_size_set_min_size :: proc(size: ^ToplevelSize, min_width: c.int, min_height: c.int) ---
	// Sets the shadows size of the toplevel.
	//
	// The shadow width corresponds to the part of the computed surface size
	// that would consist of the shadow margin surrounding the window, would
	// there be any.
	//
	// Shadow width should only be set if
	// [method@Gtk.Display.supports_shadow_width] is %TRUE.
	@(link_name = "gdk_toplevel_size_set_shadow_width")
	toplevel_size_set_shadow_width :: proc(size: ^ToplevelSize, left: c.int, right: c.int, top: c.int, bottom: c.int) ---
	// Sets the size the toplevel prefers to be resized to.
	//
	// The size should be within the bounds (see
	// [method@Gdk.ToplevelSize.get_bounds]). The set size should
	// be considered as a hint, and should not be assumed to be
	// respected by the windowing system, or backend.
	@(link_name = "gdk_toplevel_size_set_size")
	toplevel_size_set_size :: proc(size: ^ToplevelSize, width: c.int, height: c.int) ---
	@(link_name = "gdk_app_launch_context_get_type")
	app_launch_context_get_type :: proc() -> c.size_t ---
	// Gets the `GdkDisplay` that @context is for.
	@(link_name = "gdk_app_launch_context_get_display")
	app_launch_context_get_display :: proc(context_: ^AppLaunchContext) -> ^Display ---
	// Sets the workspace on which applications will be launched.
	//
	// This only works when running under a window manager that
	// supports multiple workspaces, as described in the
	// [Extended Window Manager Hints](https://specifications.freedesktop.org/wm/latest/).
	// Specifically this sets the `_NET_WM_DESKTOP` property described
	// in that spec.
	//
	// This only works when using the X11 backend.
	//
	// When the workspace is not specified or @desktop is set to -1,
	// it is up to the window manager to pick one, typically it will
	// be the current workspace.
	@(link_name = "gdk_app_launch_context_set_desktop")
	app_launch_context_set_desktop :: proc(context_: ^AppLaunchContext, desktop: c.int) ---
	// Sets the icon for applications that are launched with this
	// context.
	//
	// Window Managers can use this information when displaying startup
	// notification.
	//
	// See also [method@Gdk.AppLaunchContext.set_icon_name].
	@(link_name = "gdk_app_launch_context_set_icon")
	app_launch_context_set_icon :: proc(context_: ^AppLaunchContext, icon: ^gio.Icon) ---
	// Sets the icon for applications that are launched with this context.
	//
	// The @icon_name will be interpreted in the same way as the Icon field
	// in desktop files. See also [method@Gdk.AppLaunchContext.set_icon].
	//
	// If both @icon and @icon_name are set, the @icon_name takes priority.
	// If neither @icon or @icon_name is set, the icon is taken from either
	// the file that is passed to launched application or from the `GAppInfo`
	// for the launched application itself.
	@(link_name = "gdk_app_launch_context_set_icon_name")
	app_launch_context_set_icon_name :: proc(context_: ^AppLaunchContext, icon_name: cstring) ---
	// Sets the timestamp of @context.
	//
	// The timestamp should ideally be taken from the event that
	// triggered the launch.
	//
	// Window managers can use this information to avoid moving the
	// focus to the newly launched application when the user is busy
	// typing in another window. This is also known as 'focus stealing
	// prevention'.
	@(link_name = "gdk_app_launch_context_set_timestamp")
	app_launch_context_set_timestamp :: proc(context_: ^AppLaunchContext, timestamp: u32) ---
	@(link_name = "gdk_button_event_get_type")
	button_event_get_type :: proc() -> c.size_t ---
	// Extract the button number from a button event.
	@(link_name = "gdk_button_event_get_button")
	button_event_get_button :: proc(event: ^ButtonEvent) -> c.uint ---
	@(link_name = "gdk_cairo_context_get_type")
	cairo_context_get_type :: proc() -> c.size_t ---
	// Retrieves a Cairo context to be used to draw on the `GdkSurface`
	// of @context.
	//
	// A call to [method@Gdk.DrawContext.begin_frame] with this
	// @context must have been done or this function will return %NULL.
	//
	// The returned context is guaranteed to be valid until
	// [method@Gdk.DrawContext.end_frame] is called.
	// return transfer: full, nullable: true
	@(link_name = "gdk_cairo_context_cairo_create")
	cairo_context_cairo_create :: proc(self: ^CairoContext) -> ^cairo.Context ---
	@(link_name = "gdk_cicp_params_get_type")
	cicp_params_get_type :: proc() -> c.size_t ---
	// Creates a new `GdkCicpParams` object.
	//
	// The initial values of the properties are the values for "undefined"
	// and need to be set before a color state object can be built.
	// return transfer: full, nullable: false
	@(link_name = "gdk_cicp_params_new")
	cicp_params_new :: proc() -> ^CicpParams ---
	// Creates a new `GdkColorState` object for the cicp parameters in @self.
	//
	// Note that this may fail if the cicp parameters in @self are not
	// supported by GTK. In that case, `NULL` is returned, and @error is set
	// with an error message that can be presented to the user.
	// return transfer: full, nullable: false
	@(link_name = "gdk_cicp_params_build_color_state")
	cicp_params_build_color_state_c :: proc(self: ^CicpParams, error_: ^^glib.Error) -> ^ColorState ---
	// Returns the value of the color-primaries property
	// of @self.
	@(link_name = "gdk_cicp_params_get_color_primaries")
	cicp_params_get_color_primaries :: proc(self: ^CicpParams) -> c.uint ---
	// Gets the matrix-coefficients property of @self.
	@(link_name = "gdk_cicp_params_get_matrix_coefficients")
	cicp_params_get_matrix_coefficients :: proc(self: ^CicpParams) -> c.uint ---
	// Gets the range property of @self.
	@(link_name = "gdk_cicp_params_get_range")
	cicp_params_get_range :: proc(self: ^CicpParams) -> CicpRange ---
	// Gets the transfer-function property of @self.
	@(link_name = "gdk_cicp_params_get_transfer_function")
	cicp_params_get_transfer_function :: proc(self: ^CicpParams) -> c.uint ---
	// Sets the color-primaries property of @self.
	@(link_name = "gdk_cicp_params_set_color_primaries")
	cicp_params_set_color_primaries :: proc(self: ^CicpParams, color_primaries: c.uint) ---
	// @self a `GdkCicpParams`
	// Sets the matrix-coefficients property of @self.
	@(link_name = "gdk_cicp_params_set_matrix_coefficients")
	cicp_params_set_matrix_coefficients :: proc(self: ^CicpParams, matrix_coefficients: c.uint) ---
	// Sets the range property of @self
	@(link_name = "gdk_cicp_params_set_range")
	cicp_params_set_range :: proc(self: ^CicpParams, range: CicpRange) ---
	// Sets the transfer-function property of @self.
	@(link_name = "gdk_cicp_params_set_transfer_function")
	cicp_params_set_transfer_function :: proc(self: ^CicpParams, transfer_function: c.uint) ---
	@(link_name = "gdk_clipboard_get_type")
	clipboard_get_type :: proc() -> c.size_t ---
	// Returns the `GdkContentProvider` currently set on @clipboard.
	//
	// If the @clipboard is empty or its contents are not owned by the
	// current process, %NULL will be returned.
	// return transfer: none, nullable: true
	@(link_name = "gdk_clipboard_get_content")
	clipboard_get_content :: proc(clipboard: ^Clipboard) -> ^ContentProvider ---
	// Gets the `GdkDisplay` that the clipboard was created for.
	@(link_name = "gdk_clipboard_get_display")
	clipboard_get_display :: proc(clipboard: ^Clipboard) -> ^Display ---
	// Gets the formats that the clipboard can provide its current contents in.
	@(link_name = "gdk_clipboard_get_formats")
	clipboard_get_formats :: proc(clipboard: ^Clipboard) -> ^ContentFormats ---
	// Returns if the clipboard is local.
	//
	// A clipboard is considered local if it was last claimed
	// by the running application.
	//
	// Note that [method@Gdk.Clipboard.get_content] may return %NULL
	// even on a local clipboard. In this case the clipboard is empty.
	@(link_name = "gdk_clipboard_is_local")
	clipboard_is_local :: proc(clipboard: ^Clipboard) -> b32 ---
	// Asynchronously requests an input stream to read the @clipboard's
	// contents from.
	//
	// The clipboard will choose the most suitable mime type from the given list
	// to fulfill the request, preferring the ones listed first.
	@(link_name = "gdk_clipboard_read_async")
	clipboard_read_async_c :: proc(clipboard: ^Clipboard, mime_types: [^]cstring, io_priority: c.int, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes an asynchronous clipboard read.
	//
	// See [method@Gdk.Clipboard.read_async].
	// return transfer: full, nullable: true
	@(link_name = "gdk_clipboard_read_finish")
	clipboard_read_finish_c :: proc(clipboard: ^Clipboard, result: ^gio.AsyncResult, out_mime_type: ^cstring, error_: ^^glib.Error) -> ^gio.InputStream ---
	// Asynchronously request the @clipboard contents converted to a string.
	//
	// This is a simple wrapper around [method@Gdk.Clipboard.read_value_async].
	// Use that function or [method@Gdk.Clipboard.read_async] directly if you
	// need more control over the operation.
	@(link_name = "gdk_clipboard_read_text_async")
	clipboard_read_text_async :: proc(clipboard: ^Clipboard, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes an asynchronous clipboard read.
	//
	// See [method@Gdk.Clipboard.read_text_async].
	// return transfer: full, nullable: true
	@(link_name = "gdk_clipboard_read_text_finish")
	clipboard_read_text_finish_c :: proc(clipboard: ^Clipboard, result: ^gio.AsyncResult, error_: ^^glib.Error) -> cstring ---
	// Asynchronously request the @clipboard contents converted to a `GdkPixbuf`.
	//
	// This is a simple wrapper around [method@Gdk.Clipboard.read_value_async].
	// Use that function or [method@Gdk.Clipboard.read_async] directly if you
	// need more control over the operation.
	@(link_name = "gdk_clipboard_read_texture_async")
	clipboard_read_texture_async :: proc(clipboard: ^Clipboard, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes an asynchronous clipboard read.
	//
	// See [method@Gdk.Clipboard.read_texture_async].
	// return transfer: full, nullable: true
	@(link_name = "gdk_clipboard_read_texture_finish")
	clipboard_read_texture_finish_c :: proc(clipboard: ^Clipboard, result: ^gio.AsyncResult, error_: ^^glib.Error) -> ^Texture ---
	// Asynchronously request the @clipboard contents converted to the given
	// @type.
	//
	// For local clipboard contents that are available in the given `GType`,
	// the value will be copied directly. Otherwise, GDK will try to use
	// [func@content_deserialize_async] to convert the clipboard's data.
	@(link_name = "gdk_clipboard_read_value_async")
	clipboard_read_value_async :: proc(clipboard: ^Clipboard, type_: c.size_t, io_priority: c.int, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes an asynchronous clipboard read.
	//
	// See [method@Gdk.Clipboard.read_value_async].
	@(link_name = "gdk_clipboard_read_value_finish")
	clipboard_read_value_finish_c :: proc(clipboard: ^Clipboard, result: ^gio.AsyncResult, error_: ^^glib.Error) -> ^gobject.Value ---
	// Sets a new content provider on @clipboard.
	//
	// The clipboard will claim the `GdkDisplay`'s resources and advertise
	// these new contents to other applications.
	//
	// In the rare case of a failure, this function will return %FALSE. The
	// clipboard will then continue reporting its old contents and ignore
	// @provider.
	//
	// If the contents are read by either an external application or the
	// @clipboard's read functions, @clipboard will select the best format to
	// transfer the contents and then request that format from @provider.
	@(link_name = "gdk_clipboard_set_content")
	clipboard_set_content :: proc(clipboard: ^Clipboard, provider: ^ContentProvider) -> b32 ---
	// Sets the @clipboard to contain the given @value.
	@(link_name = "gdk_clipboard_set_value")
	clipboard_set_value :: proc(clipboard: ^Clipboard, value: ^gobject.Value) ---
	// Asynchronously instructs the @clipboard to store its contents remotely.
	//
	// If the clipboard is not local, this function does nothing but report success.
	//
	// The purpose of this call is to preserve clipboard contents beyond the
	// lifetime of an application, so this function is typically called on
	// exit. Depending on the platform, the functionality may not be available
	// unless a "clipboard manager" is running.
	//
	// This function is called automatically when a
	// [GtkApplication](../gtk4/class.Application.html)
	// is shut down, so you likely don't need to call it.
	@(link_name = "gdk_clipboard_store_async")
	clipboard_store_async :: proc(clipboard: ^Clipboard, io_priority: c.int, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes an asynchronous clipboard store.
	//
	// See [method@Gdk.Clipboard.store_async].
	@(link_name = "gdk_clipboard_store_finish")
	clipboard_store_finish_c :: proc(clipboard: ^Clipboard, result: ^gio.AsyncResult, error_: ^^glib.Error) -> b32 ---
	@(link_name = "gdk_content_deserializer_get_type")
	content_deserializer_get_type :: proc() -> c.size_t ---
	// Gets the cancellable for the current operation.
	//
	// This is the `GCancellable` that was passed to [func@Gdk.content_deserialize_async].
	// return transfer: none, nullable: true
	@(link_name = "gdk_content_deserializer_get_cancellable")
	content_deserializer_get_cancellable :: proc(deserializer: ^ContentDeserializer) -> ^gio.Cancellable ---
	// Gets the `GType` to create an instance of.
	@(link_name = "gdk_content_deserializer_get_gtype")
	content_deserializer_get_gtype :: proc(deserializer: ^ContentDeserializer) -> c.size_t ---
	// Gets the input stream for the current operation.
	//
	// This is the stream that was passed to [func@Gdk.content_deserialize_async].
	@(link_name = "gdk_content_deserializer_get_input_stream")
	content_deserializer_get_input_stream :: proc(deserializer: ^ContentDeserializer) -> ^gio.InputStream ---
	// Gets the mime type to deserialize from.
	@(link_name = "gdk_content_deserializer_get_mime_type")
	content_deserializer_get_mime_type :: proc(deserializer: ^ContentDeserializer) -> cstring ---
	// Gets the I/O priority for the current operation.
	//
	// This is the priority that was passed to [func@Gdk.content_deserialize_async].
	@(link_name = "gdk_content_deserializer_get_priority")
	content_deserializer_get_priority :: proc(deserializer: ^ContentDeserializer) -> c.int ---
	// Gets the data that was associated with the current operation.
	//
	// See [method@Gdk.ContentDeserializer.set_task_data].
	// return transfer: none, nullable: true
	@(link_name = "gdk_content_deserializer_get_task_data")
	content_deserializer_get_task_data :: proc(deserializer: ^ContentDeserializer) -> rawptr ---
	// Gets the user data that was passed when the deserializer was registered.
	// return transfer: none, nullable: true
	@(link_name = "gdk_content_deserializer_get_user_data")
	content_deserializer_get_user_data :: proc(deserializer: ^ContentDeserializer) -> rawptr ---
	// Gets the `GValue` to store the deserialized object in.
	@(link_name = "gdk_content_deserializer_get_value")
	content_deserializer_get_value :: proc(deserializer: ^ContentDeserializer) -> ^gobject.Value ---
	// Indicate that the deserialization has ended with an error.
	//
	// This function consumes @error.
	@(link_name = "gdk_content_deserializer_return_error")
	content_deserializer_return_error :: proc(deserializer: ^ContentDeserializer, error_: ^glib.Error) ---
	// Indicate that the deserialization has been successfully completed.
	@(link_name = "gdk_content_deserializer_return_success")
	content_deserializer_return_success :: proc(deserializer: ^ContentDeserializer) ---
	// Associate data with the current deserialization operation.
	@(link_name = "gdk_content_deserializer_set_task_data")
	content_deserializer_set_task_data :: proc(deserializer: ^ContentDeserializer, data: rawptr, notify: glib.DestroyNotify) ---
	@(link_name = "gdk_content_provider_get_type")
	content_provider_get_type :: proc() -> c.size_t ---
	// Create a content provider that provides the given @bytes as data for
	// the given @mime_type.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_provider_new_for_bytes")
	content_provider_new_for_bytes :: proc(mime_type: cstring, bytes: ^glib.Bytes) -> ^ContentProvider ---
	// Create a content provider that provides the given @value.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_provider_new_for_value")
	content_provider_new_for_value :: proc(value: ^gobject.Value) -> ^ContentProvider ---
	// Creates a content provider that represents all the given @providers.
	//
	// Whenever data needs to be written, the union provider will try the given
	// @providers in the given order and the first one supporting a format will
	// be chosen to provide it.
	//
	// This allows an easy way to support providing data in different formats.
	// For example, an image may be provided by its file and by the image
	// contents with a call such as
	// ```c
	// gdk_content_provider_new_union ((GdkContentProvider *[2]) {
	//                                   gdk_content_provider_new_typed (G_TYPE_FILE, file),
	//                                   gdk_content_provider_new_typed (GDK_TYPE_TEXTURE, texture)
	//                                 }, 2);
	// ```
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_provider_new_union")
	content_provider_new_union_c :: proc(providers: [^]^ContentProvider, n_providers: c.size_t) -> ^ContentProvider ---
	// Emits the ::content-changed signal.
	@(link_name = "gdk_content_provider_content_changed")
	content_provider_content_changed :: proc(provider: ^ContentProvider) ---
	// Gets the contents of @provider stored in @value.
	//
	// The @value will have been initialized to the `GType` the value should be
	// provided in. This given `GType` does not need to be listed in the formats
	// returned by [method@Gdk.ContentProvider.ref_formats]. However, if the
	// given `GType` is not supported, this operation can fail and
	// `G_IO_ERROR_NOT_SUPPORTED` will be reported.
	@(link_name = "gdk_content_provider_get_value")
	content_provider_get_value_c :: proc(provider: ^ContentProvider, value: ^gobject.Value, error_: ^^glib.Error) -> b32 ---
	// Gets the formats that the provider can provide its current contents in.
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_provider_ref_formats")
	content_provider_ref_formats :: proc(provider: ^ContentProvider) -> ^ContentFormats ---
	// Gets the formats that the provider suggests other applications to store
	// the data in.
	//
	// An example of such an application would be a clipboard manager.
	//
	// This can be assumed to be a subset of [method@Gdk.ContentProvider.ref_formats].
	// return transfer: full, nullable: false
	@(link_name = "gdk_content_provider_ref_storable_formats")
	content_provider_ref_storable_formats :: proc(provider: ^ContentProvider) -> ^ContentFormats ---
	// Asynchronously writes the contents of @provider to @stream in the given
	// @mime_type.
	//
	// The given mime type does not need to be listed in the formats returned by
	// [method@Gdk.ContentProvider.ref_formats]. However, if the given `GType` is
	// not supported, `G_IO_ERROR_NOT_SUPPORTED` will be reported.
	//
	// The given @stream will not be closed.
	@(link_name = "gdk_content_provider_write_mime_type_async")
	content_provider_write_mime_type_async :: proc(provider: ^ContentProvider, mime_type: cstring, stream: ^gio.OutputStream, io_priority: c.int, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes an asynchronous write operation.
	//
	// See [method@Gdk.ContentProvider.write_mime_type_async].
	@(link_name = "gdk_content_provider_write_mime_type_finish")
	content_provider_write_mime_type_finish_c :: proc(provider: ^ContentProvider, result: ^gio.AsyncResult, error_: ^^glib.Error) -> b32 ---
	@(link_name = "gdk_content_serializer_get_type")
	content_serializer_get_type :: proc() -> c.size_t ---
	// Gets the cancellable for the current operation.
	//
	// This is the `GCancellable` that was passed to [func@content_serialize_async].
	// return transfer: none, nullable: true
	@(link_name = "gdk_content_serializer_get_cancellable")
	content_serializer_get_cancellable :: proc(serializer: ^ContentSerializer) -> ^gio.Cancellable ---
	// Gets the `GType` to of the object to serialize.
	@(link_name = "gdk_content_serializer_get_gtype")
	content_serializer_get_gtype :: proc(serializer: ^ContentSerializer) -> c.size_t ---
	// Gets the mime type to serialize to.
	@(link_name = "gdk_content_serializer_get_mime_type")
	content_serializer_get_mime_type :: proc(serializer: ^ContentSerializer) -> cstring ---
	// Gets the output stream for the current operation.
	//
	// This is the stream that was passed to [func@content_serialize_async].
	@(link_name = "gdk_content_serializer_get_output_stream")
	content_serializer_get_output_stream :: proc(serializer: ^ContentSerializer) -> ^gio.OutputStream ---
	// Gets the I/O priority for the current operation.
	//
	// This is the priority that was passed to [func@content_serialize_async].
	@(link_name = "gdk_content_serializer_get_priority")
	content_serializer_get_priority :: proc(serializer: ^ContentSerializer) -> c.int ---
	// Gets the data that was associated with the current operation.
	//
	// See [method@Gdk.ContentSerializer.set_task_data].
	// return transfer: none, nullable: true
	@(link_name = "gdk_content_serializer_get_task_data")
	content_serializer_get_task_data :: proc(serializer: ^ContentSerializer) -> rawptr ---
	// Gets the user data that was passed when the serializer was registered.
	// return transfer: none, nullable: true
	@(link_name = "gdk_content_serializer_get_user_data")
	content_serializer_get_user_data :: proc(serializer: ^ContentSerializer) -> rawptr ---
	// Gets the `GValue` to read the object to serialize from.
	@(link_name = "gdk_content_serializer_get_value")
	content_serializer_get_value :: proc(serializer: ^ContentSerializer) -> ^gobject.Value ---
	// Indicate that the serialization has ended with an error.
	//
	// This function consumes @error.
	@(link_name = "gdk_content_serializer_return_error")
	content_serializer_return_error :: proc(serializer: ^ContentSerializer, error_: ^glib.Error) ---
	// Indicate that the serialization has been successfully completed.
	@(link_name = "gdk_content_serializer_return_success")
	content_serializer_return_success :: proc(serializer: ^ContentSerializer) ---
	// Associate data with the current serialization operation.
	@(link_name = "gdk_content_serializer_set_task_data")
	content_serializer_set_task_data :: proc(serializer: ^ContentSerializer, data: rawptr, notify: glib.DestroyNotify) ---
	@(link_name = "gdk_crossing_event_get_type")
	crossing_event_get_type :: proc() -> c.size_t ---
	// Extracts the notify detail from a crossing event.
	@(link_name = "gdk_crossing_event_get_detail")
	crossing_event_get_detail :: proc(event: ^CrossingEvent) -> NotifyType ---
	// Checks if the @event surface is the focus surface.
	@(link_name = "gdk_crossing_event_get_focus")
	crossing_event_get_focus :: proc(event: ^CrossingEvent) -> b32 ---
	// Extracts the crossing mode from a crossing event.
	@(link_name = "gdk_crossing_event_get_mode")
	crossing_event_get_mode :: proc(event: ^CrossingEvent) -> CrossingMode ---
	@(link_name = "gdk_cursor_get_type")
	cursor_get_type :: proc() -> c.size_t ---
	// Creates a new callback-based cursor object.
	//
	// Cursors of this kind produce textures for the cursor
	// image on demand, when the @callback is called.
	// return transfer: full, nullable: true
	@(link_name = "gdk_cursor_new_from_callback")
	cursor_new_from_callback :: proc(callback: CursorGetTextureCallback, data: rawptr, destroy: glib.DestroyNotify, fallback: ^Cursor) -> ^Cursor ---
	// Creates a new cursor by looking up @name in the current cursor
	// theme.
	//
	// A recommended set of cursor names that will work across different
	// platforms can be found in the CSS specification:
	//
	// | | | |
	// | --- | --- | --- |
	// |                               | "none"          | No cursor |
	// | ![](default_cursor.png)       | "default"       | The default cursor |
	// | ![](help_cursor.png)          | "help"          | Help is available |
	// | ![](pointer_cursor.png)       | "pointer"       | Indicates a link or interactive element |
	// | ![](context_menu_cursor.png)  |"context-menu"   | A context menu is available |
	// | ![](progress_cursor.png)      | "progress"      | Progress indicator |
	// | ![](wait_cursor.png)          | "wait"          | Busy cursor |
	// | ![](cell_cursor.png)          | "cell"          | Cell(s) may be selected |
	// | ![](crosshair_cursor.png)     | "crosshair"     | Simple crosshair |
	// | ![](text_cursor.png)          | "text"          | Text may be selected |
	// | ![](vertical_text_cursor.png) | "vertical-text" | Vertical text may be selected |
	// | ![](alias_cursor.png)         | "alias"         | DND: Something will be linked |
	// | ![](copy_cursor.png)          | "copy"          | DND: Something will be copied |
	// | ![](move_cursor.png)          | "move"          | DND: Something will be moved |
	// | ![](dnd_ask_cursor.png)       | "dnd-ask"       | DND: User can choose action to be carried out |
	// | ![](no_drop_cursor.png)       | "no-drop"       | DND: Can't drop here |
	// | ![](not_allowed_cursor.png)   | "not-allowed"   | DND: Action will not be carried out |
	// | ![](grab_cursor.png)          | "grab"          | DND: Something can be grabbed |
	// | ![](grabbing_cursor.png)      | "grabbing"      | DND: Something is being grabbed |
	// | ![](n_resize_cursor.png)      | "n-resize"      | Resizing: Move north border |
	// | ![](e_resize_cursor.png)      | "e-resize"      | Resizing: Move east border |
	// | ![](s_resize_cursor.png)      | "s-resize"      | Resizing: Move south border |
	// | ![](w_resize_cursor.png)      | "w-resize"      | Resizing: Move west border |
	// | ![](ne_resize_cursor.png)     | "ne-resize"     | Resizing: Move north-east corner |
	// | ![](nw_resize_cursor.png)     | "nw-resize"     | Resizing: Move north-west corner |
	// | ![](sw_resize_cursor.png)     | "sw-resize"     | Resizing: Move south-west corner |
	// | ![](se_resize_cursor.png)     | "se-resize"     | Resizing: Move south-east corner |
	// | ![](col_resize_cursor.png)    | "col-resize"    | Resizing: Move an item or border horizontally |
	// | ![](row_resize_cursor.png)    | "row-resize"    | Resizing: Move an item or border vertically |
	// | ![](ew_resize_cursor.png)     | "ew-resize"     | Moving: Something can be moved horizontally |
	// | ![](ns_resize_cursor.png)     | "ns-resize"     | Moving: Something can be moved vertically |
	// | ![](nesw_resize_cursor.png)   | "nesw-resize"   | Moving: Something can be moved diagonally, north-east to south-west |
	// | ![](nwse_resize_cursor.png)   | "nwse-resize"   | Moving: something can be moved diagonally, north-west to south-east |
	// | ![](all_resize_cursor.png)    | "all-resize"    | Moving: Something can be moved in any direction |
	// | ![](all_scroll_cursor.png)    | "all-scroll"    | Can scroll in any direction |
	// | ![](zoom_in_cursor.png)       | "zoom-in"       | Zoom in |
	// | ![](zoom_out_cursor.png)      | "zoom-out"      | Zoom out |
	// return transfer: full, nullable: true
	@(link_name = "gdk_cursor_new_from_name")
	cursor_new_from_name :: proc(name: cstring, fallback: ^Cursor) -> ^Cursor ---
	// Creates a new cursor from a `GdkTexture`.
	// return transfer: full, nullable: false
	@(link_name = "gdk_cursor_new_from_texture")
	cursor_new_from_texture :: proc(texture: ^Texture, hotspot_x: c.int, hotspot_y: c.int, fallback: ^Cursor) -> ^Cursor ---
	// Returns the fallback for this @cursor.
	//
	// The fallback will be used if this cursor is not available on a given
	// `GdkDisplay`. For named cursors, this can happen when using nonstandard
	// names or when using an incomplete cursor theme. For textured cursors,
	// this can happen when the texture is too large or when the `GdkDisplay`
	// it is used on does not support textured cursors.
	// return transfer: none, nullable: true
	@(link_name = "gdk_cursor_get_fallback")
	cursor_get_fallback :: proc(cursor: ^Cursor) -> ^Cursor ---
	// Returns the horizontal offset of the hotspot.
	//
	// The hotspot indicates the pixel that will be directly above the cursor.
	//
	// Note that named cursors may have a nonzero hotspot, but this function
	// will only return the hotspot position for cursors created with
	// [ctor@Gdk.Cursor.new_from_texture].
	@(link_name = "gdk_cursor_get_hotspot_x")
	cursor_get_hotspot_x :: proc(cursor: ^Cursor) -> c.int ---
	// Returns the vertical offset of the hotspot.
	//
	// The hotspot indicates the pixel that will be directly above the cursor.
	//
	// Note that named cursors may have a nonzero hotspot, but this function
	// will only return the hotspot position for cursors created with
	// [ctor@Gdk.Cursor.new_from_texture].
	@(link_name = "gdk_cursor_get_hotspot_y")
	cursor_get_hotspot_y :: proc(cursor: ^Cursor) -> c.int ---
	// Returns the name of the cursor.
	//
	// If the cursor is not a named cursor, %NULL will be returned.
	// return transfer: none, nullable: true
	@(link_name = "gdk_cursor_get_name")
	cursor_get_name :: proc(cursor: ^Cursor) -> cstring ---
	// Returns the texture for the cursor.
	//
	// If the cursor is a named cursor, %NULL will be returned.
	// return transfer: none, nullable: true
	@(link_name = "gdk_cursor_get_texture")
	cursor_get_texture :: proc(cursor: ^Cursor) -> ^Texture ---
	@(link_name = "gdk_dnd_event_get_type")
	dnd_event_get_type :: proc() -> c.size_t ---
	// Gets the `GdkDrop` object from a DND event.
	// return transfer: none, nullable: true
	@(link_name = "gdk_dnd_event_get_drop")
	dnd_event_get_drop :: proc(event: ^DNDEvent) -> ^Drop ---
	@(link_name = "gdk_delete_event_get_type")
	delete_event_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_device_get_type")
	device_get_type :: proc() -> c.size_t ---
	// Retrieves the index of the active layout of the keyboard.
	//
	// If there is no valid active layout for the `GdkDevice`, this function will
	// return -1;
	//
	// This is only relevant for keyboard devices.
	@(link_name = "gdk_device_get_active_layout_index")
	device_get_active_layout_index :: proc(device: ^Device) -> c.int ---
	// Retrieves whether the Caps Lock modifier of the keyboard is locked.
	//
	// This is only relevant for keyboard devices.
	@(link_name = "gdk_device_get_caps_lock_state")
	device_get_caps_lock_state :: proc(device: ^Device) -> b32 ---
	// Retrieves the current tool for @device.
	// return transfer: none, nullable: true
	@(link_name = "gdk_device_get_device_tool")
	device_get_device_tool :: proc(device: ^Device) -> ^DeviceTool ---
	// Returns the direction of effective layout of the keyboard.
	//
	// This is only relevant for keyboard devices.
	//
	// The direction of a layout is the direction of the majority
	// of its symbols. See [func@Pango.unichar_direction].
	@(link_name = "gdk_device_get_direction")
	device_get_direction :: proc(device: ^Device) -> pango.Direction ---
	// Returns the `GdkDisplay` to which @device pertains.
	@(link_name = "gdk_device_get_display")
	device_get_display :: proc(device: ^Device) -> ^Display ---
	// Determines whether the pointer follows device motion.
	//
	// This is not meaningful for keyboard devices, which
	// don't have a pointer.
	@(link_name = "gdk_device_get_has_cursor")
	device_get_has_cursor :: proc(device: ^Device) -> b32 ---
	// Retrieves the names of the layouts of the keyboard.
	//
	// This is only relevant for keyboard devices.
	// return transfer: full, nullable: true
	@(link_name = "gdk_device_get_layout_names")
	device_get_layout_names :: proc(device: ^Device) -> [^]cstring ---
	// Retrieves the current modifier state of the keyboard.
	//
	// This is only relevant for keyboard devices.
	@(link_name = "gdk_device_get_modifier_state")
	device_get_modifier_state :: proc(device: ^Device) -> ModifierType ---
	// The name of the device, suitable for showing in a user interface.
	@(link_name = "gdk_device_get_name")
	device_get_name :: proc(device: ^Device) -> cstring ---
	// Retrieves whether the Num Lock modifier of the keyboard is locked.
	//
	// This is only relevant for keyboard devices.
	@(link_name = "gdk_device_get_num_lock_state")
	device_get_num_lock_state :: proc(device: ^Device) -> b32 ---
	// Retrieves the number of touch points associated to @device.
	@(link_name = "gdk_device_get_num_touches")
	device_get_num_touches :: proc(device: ^Device) -> c.uint ---
	// Returns the product ID of this device.
	//
	// This ID is retrieved from the device, and does not change.
	// See [method@Gdk.Device.get_vendor_id] for more information.
	// return transfer: none, nullable: true
	@(link_name = "gdk_device_get_product_id")
	device_get_product_id :: proc(device: ^Device) -> cstring ---
	// Retrieves whether the Scroll Lock modifier of the keyboard is locked.
	//
	// This is only relevant for keyboard devices.
	@(link_name = "gdk_device_get_scroll_lock_state")
	device_get_scroll_lock_state :: proc(device: ^Device) -> b32 ---
	// Returns the `GdkSeat` the device belongs to.
	@(link_name = "gdk_device_get_seat")
	device_get_seat :: proc(device: ^Device) -> ^Seat ---
	// Determines the type of the device.
	@(link_name = "gdk_device_get_source")
	device_get_source :: proc(device: ^Device) -> InputSource ---
	// Obtains the surface underneath @device, returning the location of the
	// device in @win_x and @win_y.
	//
	// Returns %NULL if the surface tree under @device is not known to GDK
	// (for example, belongs to another application).
	// return transfer: none, nullable: true
	@(link_name = "gdk_device_get_surface_at_position")
	device_get_surface_at_position_c :: proc(device: ^Device, win_x: ^c.double, win_y: ^c.double) -> ^Surface ---
	// Returns the timestamp of the last activity for this device.
	//
	// In practice, this means the timestamp of the last event that was
	// received from the OS for this device. (GTK may occasionally produce
	// events for a device that are not received from the OS, and will not
	// update the timestamp).
	@(link_name = "gdk_device_get_timestamp")
	device_get_timestamp :: proc(device: ^Device) -> u32 ---
	// Returns the vendor ID of this device.
	//
	// This ID is retrieved from the device, and does not change.
	//
	// This function, together with [method@Gdk.Device.get_product_id],
	// can be used to eg. compose `GSettings` paths to store settings
	// for this device.
	//
	// ```c
	//  static GSettings *
	//  get_device_settings (GdkDevice *device)
	//  {
	//    const char *vendor, *product;
	//    GSettings *settings;
	//    GdkDevice *device;
	//    char *path;
	//
	//    vendor = gdk_device_get_vendor_id (device);
	//    product = gdk_device_get_product_id (device);
	//
	//    path = g_strdup_printf ("/org/example/app/devices/%s:%s/", vendor, product);
	//    settings = g_settings_new_with_path (DEVICE_SCHEMA, path);
	//    g_free (path);
	//
	//    return settings;
	//  }
	// ```
	// return transfer: none, nullable: true
	@(link_name = "gdk_device_get_vendor_id")
	device_get_vendor_id :: proc(device: ^Device) -> cstring ---
	// Determines if layouts for both right-to-left and
	// left-to-right languages are in use on the keyboard.
	//
	// This is only relevant for keyboard devices.
	@(link_name = "gdk_device_has_bidi_layouts")
	device_has_bidi_layouts :: proc(device: ^Device) -> b32 ---
	@(link_name = "gdk_device_tool_get_type")
	device_tool_get_type :: proc() -> c.size_t ---
	// Gets the axes of the tool.
	@(link_name = "gdk_device_tool_get_axes")
	device_tool_get_axes :: proc(tool: ^DeviceTool) -> AxisFlags ---
	// Gets the hardware ID of this tool, or 0 if it's not known.
	//
	// When non-zero, the identifier is unique for the given tool model,
	// meaning that two identical tools will share the same @hardware_id,
	// but will have different serial numbers (see
	// [method@Gdk.DeviceTool.get_serial]).
	//
	// This is a more concrete (and device specific) method to identify
	// a `GdkDeviceTool` than [method@Gdk.DeviceTool.get_tool_type],
	// as a tablet may support multiple devices with the same
	// `GdkDeviceToolType`, but different hardware identifiers.
	@(link_name = "gdk_device_tool_get_hardware_id")
	device_tool_get_hardware_id :: proc(tool: ^DeviceTool) -> u64 ---
	// Gets the serial number of this tool.
	//
	// This value can be used to identify a physical tool
	// (eg. a tablet pen) across program executions.
	@(link_name = "gdk_device_tool_get_serial")
	device_tool_get_serial :: proc(tool: ^DeviceTool) -> u64 ---
	// Gets the `GdkDeviceToolType` of the tool.
	@(link_name = "gdk_device_tool_get_tool_type")
	device_tool_get_tool_type :: proc(tool: ^DeviceTool) -> DeviceToolType ---
	@(link_name = "gdk_display_get_type")
	display_get_type :: proc() -> c.size_t ---
	// Emits a short beep on @display
	@(link_name = "gdk_display_beep")
	display_beep :: proc(display: ^Display) ---
	// Closes the connection to the windowing system for the given display.
	//
	// This cleans up associated resources.
	@(link_name = "gdk_display_close")
	display_close :: proc(display: ^Display) ---
	// Creates a new `GdkGLContext` for the `GdkDisplay`.
	//
	// The context is disconnected from any particular surface or surface
	// and cannot be used to draw to any surface. It can only be used to
	// draw to non-surface framebuffers like textures.
	//
	// If the creation of the `GdkGLContext` failed, @error will be set.
	// Before using the returned `GdkGLContext`, you will need to
	// call [method@Gdk.GLContext.make_current] or [method@Gdk.GLContext.realize].
	// return transfer: full, nullable: false
	@(link_name = "gdk_display_create_gl_context")
	display_create_gl_context_c :: proc(self: ^Display, error_: ^^glib.Error) -> ^GLContext ---
	// Returns %TRUE if there is an ongoing grab on @device for @display.
	@(link_name = "gdk_display_device_is_grabbed")
	display_device_is_grabbed :: proc(display: ^Display, device: ^Device) -> b32 ---
	// Flushes any requests queued for the windowing system.
	//
	// This happens automatically when the main loop blocks waiting for new events,
	// but if your application is drawing without returning control to the main loop,
	// you may need to call this function explicitly. A common case where this function
	// needs to be called is when an application is executing drawing commands
	// from a thread other than the thread where the main loop is running.
	//
	// This is most useful for X11. On windowing systems where requests are
	// handled synchronously, this function will do nothing.
	@(link_name = "gdk_display_flush")
	display_flush :: proc(display: ^Display) ---
	// Returns a `GdkAppLaunchContext` suitable for launching
	// applications on the given display.
	// return transfer: full, nullable: false
	@(link_name = "gdk_display_get_app_launch_context")
	display_get_app_launch_context :: proc(display: ^Display) -> ^AppLaunchContext ---
	// Gets the clipboard used for copy/paste operations.
	@(link_name = "gdk_display_get_clipboard")
	display_get_clipboard :: proc(display: ^Display) -> ^Clipboard ---
	// Returns the default `GdkSeat` for this display.
	//
	// Note that a display may not have a seat. In this case,
	// this function will return %NULL.
	// return transfer: none, nullable: true
	@(link_name = "gdk_display_get_default_seat")
	display_get_default_seat :: proc(display: ^Display) -> ^Seat ---
	// Returns the dma-buf formats that are supported on this display.
	//
	// GTK may use OpenGL or Vulkan to support some formats.
	// Calling this function will then initialize them if they aren't yet.
	//
	// The formats returned by this function can be used for negotiating
	// buffer formats with producers such as v4l, pipewire or GStreamer.
	//
	// To learn more about dma-bufs, see [class@Gdk.DmabufTextureBuilder].
	//
	// This function is threadsafe. It can be called from any thread.
	@(link_name = "gdk_display_get_dmabuf_formats")
	display_get_dmabuf_formats :: proc(display: ^Display) -> ^DmabufFormats ---
	// Gets the monitor in which the largest area of @surface
	// resides.
	// return transfer: none, nullable: true
	@(link_name = "gdk_display_get_monitor_at_surface")
	display_get_monitor_at_surface :: proc(display: ^Display, surface: ^Surface) -> ^Monitor ---
	// Gets the list of monitors associated with this display.
	//
	// Subsequent calls to this function will always return the
	// same list for the same display.
	//
	// You can listen to the GListModel::items-changed signal on
	// this list to monitor changes to the monitor of this display.
	@(link_name = "gdk_display_get_monitors")
	display_get_monitors :: proc(self: ^Display) -> ^gio.ListModel ---
	// Gets the name of the display.
	@(link_name = "gdk_display_get_name")
	display_get_name :: proc(display: ^Display) -> cstring ---
	// Gets the clipboard used for the primary selection.
	//
	// On backends where the primary clipboard is not supported natively,
	// GDK emulates this clipboard locally.
	@(link_name = "gdk_display_get_primary_clipboard")
	display_get_primary_clipboard :: proc(display: ^Display) -> ^Clipboard ---
	// Retrieves a desktop-wide setting such as double-click time
	// for the @display.
	@(link_name = "gdk_display_get_setting")
	display_get_setting :: proc(display: ^Display, name: cstring, value: ^gobject.Value) -> b32 ---
	// Gets the startup notification ID for a Wayland display, or %NULL
	// if no ID has been defined.
	// return transfer: none, nullable: true
	@(link_name = "gdk_display_get_startup_notification_id")
	display_get_startup_notification_id :: proc(display: ^Display) -> cstring ---
	// Finds out if the display has been closed.
	@(link_name = "gdk_display_is_closed")
	display_is_closed :: proc(display: ^Display) -> b32 ---
	// Returns whether surfaces can reasonably be expected to have
	// their alpha channel drawn correctly on the screen.
	//
	// Check [method@Gdk.Display.is_rgba] for whether the display
	// supports an alpha channel.
	//
	// On X11 this function returns whether a compositing manager is
	// compositing on @display.
	//
	// On modern displays, this value is always %TRUE.
	@(link_name = "gdk_display_is_composited")
	display_is_composited :: proc(display: ^Display) -> b32 ---
	// Returns whether surfaces on this @display are created with an
	// alpha channel.
	//
	// Even if a %TRUE is returned, it is possible that the
	// surface’s alpha channel won’t be honored when displaying the
	// surface on the screen: in particular, for X an appropriate
	// windowing manager and compositing manager must be running to
	// provide appropriate display. Use [method@Gdk.Display.is_composited]
	// to check if that is the case.
	//
	// On modern displays, this value is always %TRUE.
	@(link_name = "gdk_display_is_rgba")
	display_is_rgba :: proc(display: ^Display) -> b32 ---
	// Returns the list of seats known to @display.
	// return transfer: container, nullable: false
	@(link_name = "gdk_display_list_seats")
	display_list_seats :: proc(display: ^Display) -> ^glib.List ---
	// Returns the keyvals bound to @keycode.
	//
	// The Nth `GdkKeymapKey` in @keys is bound to the Nth keyval in @keyvals.
	//
	// When a keycode is pressed by the user, the keyval from
	// this list of entries is selected by considering the effective
	// keyboard group and level.
	//
	// Free the returned arrays with g_free().
	@(link_name = "gdk_display_map_keycode")
	display_map_keycode :: proc(display: ^Display, keycode: c.uint, keys: [^]^KeymapKey, keyvals: [^]^c.uint, n_entries: ^c.int) -> b32 ---
	// Obtains a list of keycode/group/level combinations that will
	// generate @keyval.
	//
	// Groups and levels are two kinds of keyboard mode; in general, the level
	// determines whether the top or bottom symbol on a key is used, and the
	// group determines whether the left or right symbol is used.
	//
	// On US keyboards, the shift key changes the keyboard level, and there
	// are no groups. A group switch key might convert a keyboard between
	// Hebrew to English modes, for example.
	//
	// `GdkEventKey` contains a %group field that indicates the active
	// keyboard group. The level is computed from the modifier mask.
	//
	// The returned array should be freed with g_free().
	@(link_name = "gdk_display_map_keyval")
	display_map_keyval :: proc(display: ^Display, keyval: c.uint, keys: [^]^KeymapKey, n_keys: ^c.int) -> b32 ---
	// Indicates to the GUI environment that the application has
	// finished loading, using a given identifier.
	//
	// GTK will call this function automatically for [GtkWindow](../gtk4/class.Window.html)
	// with custom startup-notification identifier unless
	// [gtk_window_set_auto_startup_notification()](../gtk4/method.Window.set_auto_startup_notification.html)
	// is called to disable that feature.
	@(link_name = "gdk_display_notify_startup_complete")
	display_notify_startup_complete :: proc(display: ^Display, startup_id: cstring) ---
	// Checks that OpenGL is available for @self and ensures that it is
	// properly initialized.
	// When this fails, an @error will be set describing the error and this
	// function returns %FALSE.
	//
	// Note that even if this function succeeds, creating a `GdkGLContext`
	// may still fail.
	//
	// This function is idempotent. Calling it multiple times will just
	// return the same value or error.
	//
	// You never need to call this function, GDK will call it automatically
	// as needed. But you can use it as a check when setting up code that
	// might make use of OpenGL.
	@(link_name = "gdk_display_prepare_gl")
	display_prepare_gl_c :: proc(self: ^Display, error_: ^^glib.Error) -> b32 ---
	// Adds the given event to the event queue for @display.
	@(link_name = "gdk_display_put_event")
	display_put_event :: proc(display: ^Display, event: ^Event) ---
	// Returns %TRUE if the display supports input shapes.
	//
	// This means that [method@Gdk.Surface.set_input_region] can
	// be used to modify the input shape of surfaces on @display.
	//
	// On modern displays, this value is always %TRUE.
	@(link_name = "gdk_display_supports_input_shapes")
	display_supports_input_shapes :: proc(display: ^Display) -> b32 ---
	// Returns whether it's possible for a surface to draw outside of the window area.
	//
	// If %TRUE is returned the application decides if it wants to draw shadows.
	// If %FALSE is returned, the compositor decides if it wants to draw shadows.
	@(link_name = "gdk_display_supports_shadow_width")
	display_supports_shadow_width :: proc(display: ^Display) -> b32 ---
	// Flushes any requests queued for the windowing system and waits until all
	// requests have been handled.
	//
	// This is often used for making sure that the display is synchronized
	// with the current state of the program. Calling [method@Gdk.Display.sync]
	// before [method@GdkX11.Display.error_trap_pop] makes sure that any errors
	// generated from earlier requests are handled before the error trap is removed.
	//
	// This is most useful for X11. On windowing systems where requests are
	// handled synchronously, this function will do nothing.
	@(link_name = "gdk_display_sync")
	display_sync :: proc(display: ^Display) ---
	// Translates the contents of a `GdkEventKey` into a keyval, effective group,
	// and level.
	//
	// Modifiers that affected the translation and are thus unavailable for
	// application use are returned in @consumed_modifiers.
	//
	// The @effective_group is the group that was actually used for the
	// translation; some keys such as Enter are not affected by the active
	// keyboard group. The @level is derived from @state.
	//
	// @consumed_modifiers gives modifiers that should be masked out
	// from @state when comparing this key press to a keyboard shortcut.
	// For instance, on a US keyboard, the `plus` symbol is shifted, so
	// when comparing a key press to a `<Control>plus` accelerator `<Shift>`
	// should be masked out.
	//
	// This function should rarely be needed, since `GdkEventKey` already
	// contains the translated keyval. It is exported for the benefit of
	// virtualized test environments.
	@(link_name = "gdk_display_translate_key")
	display_translate_key_c :: proc(display: ^Display, keycode: c.uint, state: ModifierType, group: c.int, keyval: ^c.uint, effective_group: ^c.int, level: ^c.int, consumed: ^ModifierType) -> b32 ---
	// Gets the default `GdkDisplay`.
	//
	// This is a convenience function for:
	//
	//     gdk_display_manager_get_default_display (gdk_display_manager_get ())
	// return transfer: none, nullable: true
	@(link_name = "gdk_display_get_default")
	display_get_default :: proc() -> ^Display ---
	// Opens a display.
	//
	// If opening the display fails, `NULL` is returned.
	// return transfer: none, nullable: true
	@(link_name = "gdk_display_open")
	display_open :: proc(display_name: cstring) -> ^Display ---
	@(link_name = "gdk_display_manager_get_type")
	display_manager_get_type :: proc() -> c.size_t ---
	// Gets the default `GdkDisplay`.
	// return transfer: none, nullable: true
	@(link_name = "gdk_display_manager_get_default_display")
	display_manager_get_default_display :: proc(manager: ^DisplayManager) -> ^Display ---
	// List all currently open displays.
	// return transfer: container, nullable: false
	@(link_name = "gdk_display_manager_list_displays")
	display_manager_list_displays :: proc(manager: ^DisplayManager) -> ^glib.SList ---
	// Opens a display.
	// return transfer: none, nullable: true
	@(link_name = "gdk_display_manager_open_display")
	display_manager_open_display :: proc(manager: ^DisplayManager, name: cstring) -> ^Display ---
	// Sets @display as the default display.
	@(link_name = "gdk_display_manager_set_default_display")
	display_manager_set_default_display :: proc(manager: ^DisplayManager, display: ^Display) ---
	// Gets the singleton `GdkDisplayManager` object.
	//
	// When called for the first time, this function consults the
	// `GDK_BACKEND` environment variable to find out which of the
	// supported GDK backends to use (in case GDK has been compiled
	// with multiple backends).
	//
	// Applications can use [func@set_allowed_backends] to limit what
	// backends will be used.
	@(link_name = "gdk_display_manager_get")
	display_manager_get :: proc() -> ^DisplayManager ---
	@(link_name = "gdk_dmabuf_texture_get_type")
	dmabuf_texture_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_dmabuf_texture_builder_get_type")
	dmabuf_texture_builder_get_type :: proc() -> c.size_t ---
	// Creates a new texture builder.
	// return transfer: full, nullable: false
	@(link_name = "gdk_dmabuf_texture_builder_new")
	dmabuf_texture_builder_new :: proc() -> ^DmabufTextureBuilder ---
	// Builds a new `GdkTexture` with the values set up in the builder.
	//
	// It is a programming error to call this function if any mandatory property has not been set.
	//
	// Not all formats defined in the `drm_fourcc.h` header are supported. You can use
	// [method@Gdk.Display.get_dmabuf_formats] to get a list of supported formats. If the
	// format is not supported by GTK, %NULL will be returned and @error will be set.
	//
	// The `destroy` function gets called when the returned texture gets released.
	//
	// It is the responsibility of the caller to keep the file descriptors for the planes
	// open until the created texture is no longer used, and close them afterwards (possibly
	// using the @destroy notify).
	//
	// It is possible to call this function multiple times to create multiple textures,
	// possibly with changing properties in between.
	// return transfer: full, nullable: true
	@(link_name = "gdk_dmabuf_texture_builder_build")
	dmabuf_texture_builder_build_c :: proc(self: ^DmabufTextureBuilder, destroy: glib.DestroyNotify, data: rawptr, error_: ^^glib.Error) -> ^Texture ---
	// Gets the color state previously set via gdk_dmabuf_texture_builder_set_color_state().
	// return transfer: none, nullable: true
	@(link_name = "gdk_dmabuf_texture_builder_get_color_state")
	dmabuf_texture_builder_get_color_state :: proc(self: ^DmabufTextureBuilder) -> ^ColorState ---
	// Returns the display that this texture builder is
	// associated with.
	@(link_name = "gdk_dmabuf_texture_builder_get_display")
	dmabuf_texture_builder_get_display :: proc(self: ^DmabufTextureBuilder) -> ^Display ---
	// Gets the file descriptor for a plane or -1 if none.
	@(link_name = "gdk_dmabuf_texture_builder_get_fd")
	dmabuf_texture_builder_get_fd :: proc(self: ^DmabufTextureBuilder, plane: c.uint) -> c.int ---
	// Gets the format previously set via gdk_dmabuf_texture_builder_set_fourcc()
	// or 0 if the format wasn't set.
	//
	// The format is specified as a fourcc code.
	@(link_name = "gdk_dmabuf_texture_builder_get_fourcc")
	dmabuf_texture_builder_get_fourcc :: proc(self: ^DmabufTextureBuilder) -> u32 ---
	// Gets the height previously set via gdk_dmabuf_texture_builder_set_height() or
	// 0 if the height wasn't set.
	@(link_name = "gdk_dmabuf_texture_builder_get_height")
	dmabuf_texture_builder_get_height :: proc(self: ^DmabufTextureBuilder) -> c.uint ---
	// Gets the modifier value.
	@(link_name = "gdk_dmabuf_texture_builder_get_modifier")
	dmabuf_texture_builder_get_modifier :: proc(self: ^DmabufTextureBuilder) -> u64 ---
	// Gets the number of planes.
	@(link_name = "gdk_dmabuf_texture_builder_get_n_planes")
	dmabuf_texture_builder_get_n_planes :: proc(self: ^DmabufTextureBuilder) -> c.uint ---
	// Gets the offset value for a plane.
	@(link_name = "gdk_dmabuf_texture_builder_get_offset")
	dmabuf_texture_builder_get_offset :: proc(self: ^DmabufTextureBuilder, plane: c.uint) -> c.uint ---
	// Whether the data is premultiplied.
	@(link_name = "gdk_dmabuf_texture_builder_get_premultiplied")
	dmabuf_texture_builder_get_premultiplied :: proc(self: ^DmabufTextureBuilder) -> b32 ---
	// Gets the stride value for a plane.
	@(link_name = "gdk_dmabuf_texture_builder_get_stride")
	dmabuf_texture_builder_get_stride :: proc(self: ^DmabufTextureBuilder, plane: c.uint) -> c.uint ---
	// Gets the region previously set via gdk_dmabuf_texture_builder_set_update_region() or
	// %NULL if none was set.
	// return transfer: none, nullable: true
	@(link_name = "gdk_dmabuf_texture_builder_get_update_region")
	dmabuf_texture_builder_get_update_region :: proc(self: ^DmabufTextureBuilder) -> ^cairo.Region ---
	// Gets the texture previously set via gdk_dmabuf_texture_builder_set_update_texture() or
	// %NULL if none was set.
	// return transfer: none, nullable: true
	@(link_name = "gdk_dmabuf_texture_builder_get_update_texture")
	dmabuf_texture_builder_get_update_texture :: proc(self: ^DmabufTextureBuilder) -> ^Texture ---
	// Gets the width previously set via gdk_dmabuf_texture_builder_set_width() or
	// 0 if the width wasn't set.
	@(link_name = "gdk_dmabuf_texture_builder_get_width")
	dmabuf_texture_builder_get_width :: proc(self: ^DmabufTextureBuilder) -> c.uint ---
	// Sets the color state for the texture.
	//
	// By default, the colorstate is `NULL`. In that case, GTK will choose the
	// correct colorstate based on the format.
	// If you don't know what colorstates are, this is probably the right thing.
	@(link_name = "gdk_dmabuf_texture_builder_set_color_state")
	dmabuf_texture_builder_set_color_state :: proc(self: ^DmabufTextureBuilder, color_state: ^ColorState) ---
	// Sets the display that this texture builder is
	// associated with.
	//
	// The display is used to determine the supported
	// dma-buf formats.
	@(link_name = "gdk_dmabuf_texture_builder_set_display")
	dmabuf_texture_builder_set_display :: proc(self: ^DmabufTextureBuilder, display: ^Display) ---
	// Sets the file descriptor for a plane or to -1 to unset it.
	@(link_name = "gdk_dmabuf_texture_builder_set_fd")
	dmabuf_texture_builder_set_fd :: proc(self: ^DmabufTextureBuilder, plane: c.uint, fd: c.int) ---
	// Sets the format of the texture.
	//
	// The format is specified as a fourcc code.
	//
	// The format must be set before calling [method@Gdk.DmabufTextureBuilder.build].
	@(link_name = "gdk_dmabuf_texture_builder_set_fourcc")
	dmabuf_texture_builder_set_fourcc :: proc(self: ^DmabufTextureBuilder, fourcc: u32) ---
	// Sets the height of the texture.
	//
	// The height must be set before calling [method@Gdk.DmabufTextureBuilder.build].
	@(link_name = "gdk_dmabuf_texture_builder_set_height")
	dmabuf_texture_builder_set_height :: proc(self: ^DmabufTextureBuilder, height: c.uint) ---
	// Sets the modifier.
	@(link_name = "gdk_dmabuf_texture_builder_set_modifier")
	dmabuf_texture_builder_set_modifier :: proc(self: ^DmabufTextureBuilder, modifier: u64) ---
	// Sets the number of planes of the texture.
	@(link_name = "gdk_dmabuf_texture_builder_set_n_planes")
	dmabuf_texture_builder_set_n_planes :: proc(self: ^DmabufTextureBuilder, n_planes: c.uint) ---
	// Sets the offset for a plane.
	@(link_name = "gdk_dmabuf_texture_builder_set_offset")
	dmabuf_texture_builder_set_offset :: proc(self: ^DmabufTextureBuilder, plane: c.uint, offset: c.uint) ---
	// Sets whether the data is premultiplied.
	//
	// Unless otherwise specified, all formats including alpha channels are assumed
	// to be premultiplied.
	@(link_name = "gdk_dmabuf_texture_builder_set_premultiplied")
	dmabuf_texture_builder_set_premultiplied :: proc(self: ^DmabufTextureBuilder, premultiplied: b32) ---
	// Sets the stride for a plane.
	//
	// The stride must be set for all planes before calling [method@Gdk.DmabufTextureBuilder.build].
	@(link_name = "gdk_dmabuf_texture_builder_set_stride")
	dmabuf_texture_builder_set_stride :: proc(self: ^DmabufTextureBuilder, plane: c.uint, stride: c.uint) ---
	// Sets the region to be updated by this texture. Together with
	// [property@Gdk.DmabufTextureBuilder:update-texture] this describes an
	// update of a previous texture.
	//
	// When rendering animations of large textures, it is possible that
	// consecutive textures are only updating contents in parts of the texture.
	// It is then possible to describe this update via these two properties,
	// so that GTK can avoid rerendering parts that did not change.
	//
	// An example would be a screen recording where only the mouse pointer moves.
	@(link_name = "gdk_dmabuf_texture_builder_set_update_region")
	dmabuf_texture_builder_set_update_region :: proc(self: ^DmabufTextureBuilder, region: ^cairo.Region) ---
	// Sets the texture to be updated by this texture. See
	// [method@Gdk.DmabufTextureBuilder.set_update_region] for an explanation.
	@(link_name = "gdk_dmabuf_texture_builder_set_update_texture")
	dmabuf_texture_builder_set_update_texture :: proc(self: ^DmabufTextureBuilder, texture: ^Texture) ---
	// Sets the width of the texture.
	//
	// The width must be set before calling [method@Gdk.DmabufTextureBuilder.build].
	@(link_name = "gdk_dmabuf_texture_builder_set_width")
	dmabuf_texture_builder_set_width :: proc(self: ^DmabufTextureBuilder, width: c.uint) ---
	@(link_name = "gdk_drag_get_type")
	drag_get_type :: proc() -> c.size_t ---
	// Informs GDK that the drop ended.
	//
	// Passing %FALSE for @success may trigger a drag cancellation
	// animation.
	//
	// This function is called by the drag source, and should be the
	// last call before dropping the reference to the @drag.
	//
	// The `GdkDrag` will only take the first [method@Gdk.Drag.drop_done]
	// call as effective, if this function is called multiple times,
	// all subsequent calls will be ignored.
	@(link_name = "gdk_drag_drop_done")
	drag_drop_done :: proc(drag: ^Drag, success: b32) ---
	// Determines the bitmask of possible actions proposed by the source.
	@(link_name = "gdk_drag_get_actions")
	drag_get_actions :: proc(drag: ^Drag) -> DragAction ---
	// Returns the `GdkContentProvider` associated to the `GdkDrag` object.
	@(link_name = "gdk_drag_get_content")
	drag_get_content :: proc(drag: ^Drag) -> ^ContentProvider ---
	// Returns the `GdkDevice` associated to the `GdkDrag` object.
	@(link_name = "gdk_drag_get_device")
	drag_get_device :: proc(drag: ^Drag) -> ^Device ---
	// Gets the `GdkDisplay` that the drag object was created for.
	@(link_name = "gdk_drag_get_display")
	drag_get_display :: proc(drag: ^Drag) -> ^Display ---
	// Returns the surface on which the drag icon should be rendered
	// during the drag operation.
	//
	// Note that the surface may not be available until the drag operation
	// has begun. GDK will move the surface in accordance with the ongoing
	// drag operation. The surface is owned by @drag and will be destroyed
	// when the drag operation is over.
	// return transfer: none, nullable: true
	@(link_name = "gdk_drag_get_drag_surface")
	drag_get_drag_surface :: proc(drag: ^Drag) -> ^Surface ---
	// Retrieves the formats supported by this `GdkDrag` object.
	@(link_name = "gdk_drag_get_formats")
	drag_get_formats :: proc(drag: ^Drag) -> ^ContentFormats ---
	// Determines the action chosen by the drag destination.
	@(link_name = "gdk_drag_get_selected_action")
	drag_get_selected_action :: proc(drag: ^Drag) -> DragAction ---
	// Returns the `GdkSurface` where the drag originates.
	@(link_name = "gdk_drag_get_surface")
	drag_get_surface :: proc(drag: ^Drag) -> ^Surface ---
	// Sets the position of the drag surface that will be kept
	// under the cursor hotspot.
	//
	// Initially, the hotspot is at the top left corner of the drag surface.
	@(link_name = "gdk_drag_set_hotspot")
	drag_set_hotspot :: proc(drag: ^Drag, hot_x: c.int, hot_y: c.int) ---
	// Starts a drag and creates a new drag context for it.
	//
	// This function is called by the drag source. After this call, you
	// probably want to set up the drag icon using the surface returned
	// by [method@Gdk.Drag.get_drag_surface].
	//
	// This function returns a reference to the [class@Gdk.Drag] object,
	// but GTK keeps its own reference as well, as long as the DND operation
	// is going on.
	//
	// Note: if @actions include %GDK_ACTION_MOVE, you need to listen for
	// the [signal@Gdk.Drag::dnd-finished] signal and delete the data at
	// the source if [method@Gdk.Drag.get_selected_action] returns
	// %GDK_ACTION_MOVE.
	// return transfer: full, nullable: true
	@(link_name = "gdk_drag_begin")
	drag_begin :: proc(surface: ^Surface, device: ^Device, content: ^ContentProvider, actions: DragAction, dx: c.double, dy: c.double) -> ^Drag ---
	@(link_name = "gdk_draw_context_get_type")
	draw_context_get_type :: proc() -> c.size_t ---
	// Indicates that you are beginning the process of redrawing @region
	// on the @context's surface.
	//
	// Calling this function begins a drawing operation using @context on the
	// surface that @context was created from. The actual requirements and
	// guarantees for the drawing operation vary for different implementations
	// of drawing, so a [class@Gdk.CairoContext] and a [class@Gdk.GLContext]
	// need to be treated differently.
	//
	// A call to this function is a requirement for drawing and must be
	// followed by a call to [method@Gdk.DrawContext.end_frame], which will
	// complete the drawing operation and ensure the contents become visible
	// on screen.
	//
	// Note that the @region passed to this function is the minimum region that
	// needs to be drawn and depending on implementation, windowing system and
	// hardware in use, it might be necessary to draw a larger region. Drawing
	// implementation must use [method@Gdk.DrawContext.get_frame_region] to
	// query the region that must be drawn.
	//
	// When using GTK, the widget system automatically places calls to
	// gdk_draw_context_begin_frame() and gdk_draw_context_end_frame() via the
	// use of [GskRenderer](../gsk4/class.Renderer.html)s, so application code
	// does not need to call these functions explicitly.
	@(link_name = "gdk_draw_context_begin_frame")
	draw_context_begin_frame :: proc(context_: ^DrawContext, region: ^cairo.Region) ---
	// Ends a drawing operation started with gdk_draw_context_begin_frame().
	//
	// This makes the drawing available on screen.
	// See [method@Gdk.DrawContext.begin_frame] for more details about drawing.
	//
	// When using a [class@Gdk.GLContext], this function may call `glFlush()`
	// implicitly before returning; it is not recommended to call `glFlush()`
	// explicitly before calling this function.
	@(link_name = "gdk_draw_context_end_frame")
	draw_context_end_frame :: proc(context_: ^DrawContext) ---
	// Retrieves the `GdkDisplay` the @context is created for
	// return transfer: none, nullable: true
	@(link_name = "gdk_draw_context_get_display")
	draw_context_get_display :: proc(context_: ^DrawContext) -> ^Display ---
	// Retrieves the region that is currently being repainted.
	//
	// After a call to [method@Gdk.DrawContext.begin_frame] this function will
	// return a union of the region passed to that function and the area of the
	// surface that the @context determined needs to be repainted.
	//
	// If @context is not in between calls to [method@Gdk.DrawContext.begin_frame]
	// and [method@Gdk.DrawContext.end_frame], %NULL will be returned.
	// return transfer: none, nullable: true
	@(link_name = "gdk_draw_context_get_frame_region")
	draw_context_get_frame_region :: proc(context_: ^DrawContext) -> ^cairo.Region ---
	// Retrieves the surface that @context is bound to.
	// return transfer: none, nullable: true
	@(link_name = "gdk_draw_context_get_surface")
	draw_context_get_surface :: proc(context_: ^DrawContext) -> ^Surface ---
	// Returns %TRUE if @context is in the process of drawing to its surface.
	//
	// This is the case between calls to [method@Gdk.DrawContext.begin_frame]
	// and [method@Gdk.DrawContext.end_frame]. In this situation, drawing commands
	// may be effecting the contents of the @context's surface.
	@(link_name = "gdk_draw_context_is_in_frame")
	draw_context_is_in_frame :: proc(context_: ^DrawContext) -> b32 ---
	@(link_name = "gdk_drop_get_type")
	drop_get_type :: proc() -> c.size_t ---
	// Ends the drag operation after a drop.
	//
	// The @action must be a single action selected from the actions
	// available via [method@Gdk.Drop.get_actions].
	@(link_name = "gdk_drop_finish")
	drop_finish :: proc(self: ^Drop, action: DragAction) ---
	// Returns the possible actions for this `GdkDrop`.
	//
	// If this value contains multiple actions - i.e.
	// [func@Gdk.DragAction.is_unique] returns false for the result -
	// [method@Gdk.Drop.finish] must choose the action to use when
	// accepting the drop. This will only happen if you passed
	// `GDK_ACTION_ASK` as one of the possible actions in
	// [method@Gdk.Drop.status]. `GDK_ACTION_ASK` itself will not
	// be included in the actions returned by this function.
	//
	// This value may change over the lifetime of the [class@Gdk.Drop]
	// both as a response to source side actions as well as to calls to
	// [method@Gdk.Drop.status] or [method@Gdk.Drop.finish]. The source
	// side will not change this value anymore once a drop has started.
	@(link_name = "gdk_drop_get_actions")
	drop_get_actions :: proc(self: ^Drop) -> DragAction ---
	// Returns the `GdkDevice` performing the drop.
	@(link_name = "gdk_drop_get_device")
	drop_get_device :: proc(self: ^Drop) -> ^Device ---
	// Gets the `GdkDisplay` that @self was created for.
	@(link_name = "gdk_drop_get_display")
	drop_get_display :: proc(self: ^Drop) -> ^Display ---
	// If this is an in-app drag-and-drop operation, returns the `GdkDrag`
	// that corresponds to this drop.
	//
	// If it is not, `NULL` is returned.
	// return transfer: none, nullable: true
	@(link_name = "gdk_drop_get_drag")
	drop_get_drag :: proc(self: ^Drop) -> ^Drag ---
	// Returns the `GdkContentFormats` that the drop offers the data
	// to be read in.
	@(link_name = "gdk_drop_get_formats")
	drop_get_formats :: proc(self: ^Drop) -> ^ContentFormats ---
	// Returns the `GdkSurface` performing the drop.
	@(link_name = "gdk_drop_get_surface")
	drop_get_surface :: proc(self: ^Drop) -> ^Surface ---
	// Asynchronously read the dropped data from a `GdkDrop`
	// in a format that complies with one of the mime types.
	@(link_name = "gdk_drop_read_async")
	drop_read_async_c :: proc(self: ^Drop, mime_types: [^]cstring, io_priority: c.int, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes an async drop read operation.
	//
	// Note that you must not use blocking read calls on the returned stream
	// in the GTK thread, since some platforms might require communication with
	// GTK to complete the data transfer. You can use async APIs such as
	// g_input_stream_read_bytes_async().
	//
	// See [method@Gdk.Drop.read_async].
	// return transfer: full, nullable: true
	@(link_name = "gdk_drop_read_finish")
	drop_read_finish_c :: proc(self: ^Drop, result: ^gio.AsyncResult, out_mime_type: ^cstring, error_: ^^glib.Error) -> ^gio.InputStream ---
	// Asynchronously request the drag operation's contents converted
	// to the given @type.
	//
	// For local drag-and-drop operations that are available in the given
	// `GType`, the value will be copied directly. Otherwise, GDK will
	// try to use [func@Gdk.content_deserialize_async] to convert the data.
	@(link_name = "gdk_drop_read_value_async")
	drop_read_value_async :: proc(self: ^Drop, type_: c.size_t, io_priority: c.int, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes an async drop read.
	//
	// See [method@Gdk.Drop.read_value_async].
	@(link_name = "gdk_drop_read_value_finish")
	drop_read_value_finish_c :: proc(self: ^Drop, result: ^gio.AsyncResult, error_: ^^glib.Error) -> ^gobject.Value ---
	// Selects all actions that are potentially supported by the destination.
	//
	// When calling this function, do not restrict the passed in actions to
	// the ones provided by [method@Gdk.Drop.get_actions]. Those actions may
	// change in the future, even depending on the actions you provide here.
	//
	// The @preferred action is a hint to the drag-and-drop mechanism about which
	// action to use when multiple actions are possible.
	//
	// This function should be called by drag destinations in response to
	// `GDK_DRAG_ENTER` or `GDK_DRAG_MOTION` events. If the destination does
	// not yet know the exact actions it supports, it should set any possible
	// actions first and then later call this function again.
	@(link_name = "gdk_drop_status")
	drop_status :: proc(self: ^Drop, actions: DragAction, preferred: DragAction) ---
	@(link_name = "gdk_event_get_type")
	event_get_type :: proc() -> c.size_t ---
	// Extracts all axis values from an event.
	//
	// To find out which axes are used, use [method@Gdk.DeviceTool.get_axes]
	// on the device tool returned by [method@Gdk.Event.get_device_tool].
	@(link_name = "gdk_event_get_axes")
	event_get_axes :: proc(event: ^Event, axes: [^]^c.double, n_axes: ^c.uint) -> b32 ---
	// Extract the axis value for a particular axis use from
	// an event structure.
	//
	// To find out which axes are used, use [method@Gdk.DeviceTool.get_axes]
	// on the device tool returned by [method@Gdk.Event.get_device_tool].
	@(link_name = "gdk_event_get_axis")
	event_get_axis_c :: proc(event: ^Event, axis_use: AxisUse, value: ^c.double) -> b32 ---
	// Returns the device of an event.
	// return transfer: none, nullable: true
	@(link_name = "gdk_event_get_device")
	event_get_device :: proc(event: ^Event) -> ^Device ---
	// Returns a `GdkDeviceTool` representing the tool that
	// caused the event.
	//
	// If the was not generated by a device that supports
	// different tools (such as a tablet), this function will
	// return %NULL.
	//
	// Note: the `GdkDeviceTool` will be constant during
	// the application lifetime, if settings must be stored
	// persistently across runs, see [method@Gdk.DeviceTool.get_serial].
	// return transfer: none, nullable: true
	@(link_name = "gdk_event_get_device_tool")
	event_get_device_tool :: proc(event: ^Event) -> ^DeviceTool ---
	// Retrieves the display associated to the @event.
	// return transfer: none, nullable: true
	@(link_name = "gdk_event_get_display")
	event_get_display :: proc(event: ^Event) -> ^Display ---
	// Returns the event sequence to which the event belongs.
	//
	// Related touch events are connected in a sequence. Other
	// events typically don't have event sequence information.
	@(link_name = "gdk_event_get_event_sequence")
	event_get_event_sequence :: proc(event: ^Event) -> ^EventSequence ---
	// Retrieves the type of the event.
	@(link_name = "gdk_event_get_event_type")
	event_get_event_type :: proc(event: ^Event) -> EventType ---
	// Retrieves the history of the device that @event is for, as a list of
	// time and coordinates.
	//
	// The history includes positions that are not delivered as separate events
	// to the application because they occurred in the same frame as @event.
	//
	// Note that only motion and scroll events record history, and motion
	// events do it only if one of the mouse buttons is down, or the device
	// has a tool.
	// return transfer: container, nullable: true
	@(link_name = "gdk_event_get_history")
	event_get_history_c :: proc(event: ^Event, out_n_coords: ^c.uint) -> [^]TimeCoord ---
	// Returns the modifier state field of an event.
	@(link_name = "gdk_event_get_modifier_state")
	event_get_modifier_state :: proc(event: ^Event) -> ModifierType ---
	// Returns whether this event is an 'emulated' pointer event.
	//
	// Emulated pointer events typically originate from a touch events.
	@(link_name = "gdk_event_get_pointer_emulated")
	event_get_pointer_emulated :: proc(event: ^Event) -> b32 ---
	// Extract the event surface relative x/y coordinates from an event.
	//
	// This position is in [surface coordinates](coordinates.html).
	@(link_name = "gdk_event_get_position")
	event_get_position_c :: proc(event: ^Event, x: ^c.double, y: ^c.double) -> b32 ---
	// Returns the seat that originated the event.
	// return transfer: none, nullable: true
	@(link_name = "gdk_event_get_seat")
	event_get_seat :: proc(event: ^Event) -> ^Seat ---
	// Extracts the surface associated with an event.
	// return transfer: none, nullable: true
	@(link_name = "gdk_event_get_surface")
	event_get_surface :: proc(event: ^Event) -> ^Surface ---
	// Returns the timestamp of @event.
	//
	// Not all events have timestamps. In that case, this function
	// returns %GDK_CURRENT_TIME.
	@(link_name = "gdk_event_get_time")
	event_get_time :: proc(event: ^Event) -> u32 ---
	// Increase the ref count of @event.
	// return transfer: full, nullable: false
	@(link_name = "gdk_event_ref")
	event_ref :: proc(event: ^Event) -> ^Event ---
	// Returns whether a `GdkEvent` should trigger a context menu,
	// according to platform conventions.
	//
	// The right mouse button typically triggers context menus.
	// On macOS, Control+left mouse button also triggers.
	//
	// This function should always be used instead of simply checking for
	//
	// ```c
	// event->button == GDK_BUTTON_SECONDARY
	// ```
	@(link_name = "gdk_event_triggers_context_menu")
	event_triggers_context_menu :: proc(event: ^Event) -> b32 ---
	// Decrease the ref count of @event.
	//
	// If the last reference is dropped, the structure is freed.
	@(link_name = "gdk_event_unref")
	event_unref :: proc(event: ^Event) ---
	@(link_name = "gdk_focus_event_get_type")
	focus_event_get_type :: proc() -> c.size_t ---
	// Extracts whether this event is about focus entering or
	// leaving the surface.
	@(link_name = "gdk_focus_event_get_in")
	focus_event_get_in :: proc(event: ^FocusEvent) -> b32 ---
	@(link_name = "gdk_frame_clock_get_type")
	frame_clock_get_type :: proc() -> c.size_t ---
	// Starts updates for an animation.
	//
	// Until a matching call to [method@Gdk.FrameClock.end_updating] is made,
	// the frame clock will continually request a new frame with the
	// %GDK_FRAME_CLOCK_PHASE_UPDATE phase. This function may be called multiple
	// times and frames will be requested until gdk_frame_clock_end_updating()
	// is called the same number of times.
	@(link_name = "gdk_frame_clock_begin_updating")
	frame_clock_begin_updating :: proc(self: ^FrameClock) ---
	// Stops updates for an animation.
	//
	// See the documentation for [method@Gdk.FrameClock.begin_updating].
	@(link_name = "gdk_frame_clock_end_updating")
	frame_clock_end_updating :: proc(self: ^FrameClock) ---
	// Gets the frame timings for the current frame.
	// return transfer: none, nullable: true
	@(link_name = "gdk_frame_clock_get_current_timings")
	frame_clock_get_current_timings :: proc(frame_clock: ^FrameClock) -> ^FrameTimings ---
	// Calculates the current frames-per-second, based on the
	// frame timings of @frame_clock.
	@(link_name = "gdk_frame_clock_get_fps")
	frame_clock_get_fps :: proc(frame_clock: ^FrameClock) -> c.double ---
	// `GdkFrameClock` maintains a 64-bit counter that increments for
	// each frame drawn.
	@(link_name = "gdk_frame_clock_get_frame_counter")
	frame_clock_get_frame_counter :: proc(frame_clock: ^FrameClock) -> i64 ---
	// Gets the time that should currently be used for animations.
	//
	// Inside the processing of a frame, it’s the time used to compute the
	// animation position of everything in a frame. Outside of a frame, it's
	// the time of the conceptual “previous frame,” which may be either
	// the actual previous frame time, or if that’s too old, an updated
	// time.
	@(link_name = "gdk_frame_clock_get_frame_time")
	frame_clock_get_frame_time :: proc(self: ^FrameClock) -> i64 ---
	// Returns the frame counter for the oldest frame available in history.
	//
	// `GdkFrameClock` internally keeps a history of `GdkFrameTimings`
	// objects for recent frames that can be retrieved with
	// [method@Gdk.FrameClock.get_timings]. The set of stored frames
	// is the set from the counter values given by
	// [method@Gdk.FrameClock.get_history_start] and
	// [method@Gdk.FrameClock.get_frame_counter], inclusive.
	@(link_name = "gdk_frame_clock_get_history_start")
	frame_clock_get_history_start :: proc(frame_clock: ^FrameClock) -> i64 ---
	// Predicts a presentation time, based on history.
	//
	// Using the frame history stored in the frame clock, finds the last
	// known presentation time and refresh interval, and assuming that
	// presentation times are separated by the refresh interval,
	// predicts a presentation time that is a multiple of the refresh
	// interval after the last presentation time, and later than @base_time.
	@(link_name = "gdk_frame_clock_get_refresh_info")
	frame_clock_get_refresh_info_c :: proc(frame_clock: ^FrameClock, base_time: i64, refresh_interval_return: ^i64, presentation_time_return: ^i64) ---
	// Retrieves a `GdkFrameTimings` object holding timing information
	// for the current frame or a recent frame.
	//
	// The `GdkFrameTimings` object may not yet be complete: see
	// [method@Gdk.FrameTimings.get_complete] and
	// [method@Gdk.FrameClock.get_history_start].
	// return transfer: none, nullable: true
	@(link_name = "gdk_frame_clock_get_timings")
	frame_clock_get_timings :: proc(frame_clock: ^FrameClock, frame_counter: i64) -> ^FrameTimings ---
	// Asks the frame clock to run a particular phase.
	//
	// The signal corresponding the requested phase will be emitted the next
	// time the frame clock processes. Multiple calls to
	// gdk_frame_clock_request_phase() will be combined together
	// and only one frame processed. If you are displaying animated
	// content and want to continually request the
	// %GDK_FRAME_CLOCK_PHASE_UPDATE phase for a period of time,
	// you should use [method@Gdk.FrameClock.begin_updating] instead,
	// since this allows GTK to adjust system parameters to get maximally
	// smooth animations.
	@(link_name = "gdk_frame_clock_request_phase")
	frame_clock_request_phase :: proc(self: ^FrameClock, phase: FrameClockPhase) ---
	@(link_name = "gdk_gl_context_get_type")
	gl_context_get_type :: proc() -> c.size_t ---
	// Gets the allowed APIs set via gdk_gl_context_set_allowed_apis().
	@(link_name = "gdk_gl_context_get_allowed_apis")
	gl_context_get_allowed_apis :: proc(self: ^GLContext) -> GLAPI ---
	// Gets the API currently in use.
	//
	// If the renderer has not been realized yet, 0 is returned.
	@(link_name = "gdk_gl_context_get_api")
	gl_context_get_api :: proc(self: ^GLContext) -> GLAPI ---
	// Retrieves whether the context is doing extra validations and runtime checking.
	//
	// See [method@Gdk.GLContext.set_debug_enabled].
	@(link_name = "gdk_gl_context_get_debug_enabled")
	gl_context_get_debug_enabled :: proc(context_: ^GLContext) -> b32 ---
	// Retrieves the display the @context is created for
	// return transfer: none, nullable: true
	@(link_name = "gdk_gl_context_get_display")
	gl_context_get_display :: proc(context_: ^GLContext) -> ^Display ---
	// Retrieves whether the context is forward-compatible.
	//
	// See [method@Gdk.GLContext.set_forward_compatible].
	@(link_name = "gdk_gl_context_get_forward_compatible")
	gl_context_get_forward_compatible :: proc(context_: ^GLContext) -> b32 ---
	// Retrieves required OpenGL version set as a requirement for the @context
	// realization. It will not change even if a greater OpenGL version is supported
	// and used after the @context is realized. See
	// [method@Gdk.GLContext.get_version] for the real version in use.
	//
	// See [method@Gdk.GLContext.set_required_version].
	@(link_name = "gdk_gl_context_get_required_version")
	gl_context_get_required_version_c :: proc(context_: ^GLContext, major: ^c.int, minor: ^c.int) ---
	// Used to retrieves the `GdkGLContext` that this @context share data with.
	//
	// As many contexts can share data now and no single shared context exists
	// anymore, this function has been deprecated and now always returns %NULL.
	// return transfer: none, nullable: true
	@(link_name = "gdk_gl_context_get_shared_context")
	gl_context_get_shared_context :: proc(context_: ^GLContext) -> ^GLContext ---
	// Retrieves the surface used by the @context.
	// return transfer: none, nullable: true
	@(link_name = "gdk_gl_context_get_surface")
	gl_context_get_surface :: proc(context_: ^GLContext) -> ^Surface ---
	// Checks whether the @context is using an OpenGL or OpenGL ES profile.
	@(link_name = "gdk_gl_context_get_use_es")
	gl_context_get_use_es :: proc(context_: ^GLContext) -> b32 ---
	// Retrieves the OpenGL version of the @context.
	//
	// The @context must be realized prior to calling this function.
	@(link_name = "gdk_gl_context_get_version")
	gl_context_get_version_c :: proc(context_: ^GLContext, major: ^c.int, minor: ^c.int) ---
	// Whether the `GdkGLContext` is in legacy mode or not.
	//
	// The `GdkGLContext` must be realized before calling this function.
	//
	// When realizing a GL context, GDK will try to use the OpenGL 3.2 core
	// profile; this profile removes all the OpenGL API that was deprecated
	// prior to the 3.2 version of the specification. If the realization is
	// successful, this function will return %FALSE.
	//
	// If the underlying OpenGL implementation does not support core profiles,
	// GDK will fall back to a pre-3.2 compatibility profile, and this function
	// will return %TRUE.
	//
	// You can use the value returned by this function to decide which kind
	// of OpenGL API to use, or whether to do extension discovery, or what
	// kind of shader programs to load.
	@(link_name = "gdk_gl_context_is_legacy")
	gl_context_is_legacy :: proc(context_: ^GLContext) -> b32 ---
	// Checks if the two GL contexts can share resources.
	//
	// When they can, the texture IDs from @other can be used in @self. This
	// is particularly useful when passing `GdkGLTexture` objects between
	// different contexts.
	//
	// Contexts created for the same display with the same properties will
	// always be compatible, even if they are created for different surfaces.
	// For other contexts it depends on the GL backend.
	//
	// Both contexts must be realized for this check to succeed. If either one
	// is not, this function will return %FALSE.
	@(link_name = "gdk_gl_context_is_shared")
	gl_context_is_shared :: proc(self: ^GLContext, other: ^GLContext) -> b32 ---
	// Makes the @context the current one.
	@(link_name = "gdk_gl_context_make_current")
	gl_context_make_current :: proc(context_: ^GLContext) ---
	// Realizes the given `GdkGLContext`.
	//
	// It is safe to call this function on a realized `GdkGLContext`.
	@(link_name = "gdk_gl_context_realize")
	gl_context_realize_c :: proc(context_: ^GLContext, error_: ^^glib.Error) -> b32 ---
	// Sets the allowed APIs. When gdk_gl_context_realize() is called, only the
	// allowed APIs will be tried. If you set this to 0, realizing will always fail.
	//
	// If you set it on a realized context, the property will not have any effect.
	// It is only relevant during gdk_gl_context_realize().
	//
	// By default, all APIs are allowed.
	@(link_name = "gdk_gl_context_set_allowed_apis")
	gl_context_set_allowed_apis :: proc(self: ^GLContext, apis: GLAPI) ---
	// Sets whether the `GdkGLContext` should perform extra validations and
	// runtime checking.
	//
	// This is useful during development, but has additional overhead.
	//
	// The `GdkGLContext` must not be realized or made current prior to
	// calling this function.
	@(link_name = "gdk_gl_context_set_debug_enabled")
	gl_context_set_debug_enabled :: proc(context_: ^GLContext, enabled: b32) ---
	// Sets whether the `GdkGLContext` should be forward-compatible.
	//
	// Forward-compatible contexts must not support OpenGL functionality that
	// has been marked as deprecated in the requested version; non-forward
	// compatible contexts, on the other hand, must support both deprecated and
	// non deprecated functionality.
	//
	// The `GdkGLContext` must not be realized or made current prior to calling
	// this function.
	@(link_name = "gdk_gl_context_set_forward_compatible")
	gl_context_set_forward_compatible :: proc(context_: ^GLContext, compatible: b32) ---
	// Sets the major and minor version of OpenGL to request.
	//
	// Setting @major and @minor to zero will use the default values.
	//
	// Setting @major and @minor lower than the minimum versions required
	// by GTK will result in the context choosing the minimum version.
	//
	// The @context must not be realized or made current prior to calling
	// this function.
	@(link_name = "gdk_gl_context_set_required_version")
	gl_context_set_required_version :: proc(context_: ^GLContext, major: c.int, minor: c.int) ---
	// Requests that GDK create an OpenGL ES context instead of an OpenGL one.
	//
	// Not all platforms support OpenGL ES.
	//
	// The @context must not have been realized.
	//
	// By default, GDK will attempt to automatically detect whether the
	// underlying GL implementation is OpenGL or OpenGL ES once the @context
	// is realized.
	//
	// You should check the return value of [method@Gdk.GLContext.get_use_es]
	// after calling [method@Gdk.GLContext.realize] to decide whether to use
	// the OpenGL or OpenGL ES API, extensions, or shaders.
	@(link_name = "gdk_gl_context_set_use_es")
	gl_context_set_use_es :: proc(context_: ^GLContext, use_es: c.int) ---
	// Clears the current `GdkGLContext`.
	//
	// Any OpenGL call after this function returns will be ignored
	// until [method@Gdk.GLContext.make_current] is called.
	@(link_name = "gdk_gl_context_clear_current")
	gl_context_clear_current :: proc() ---
	// Retrieves the current `GdkGLContext`.
	// return transfer: none, nullable: true
	@(link_name = "gdk_gl_context_get_current")
	gl_context_get_current :: proc() -> ^GLContext ---
	@(link_name = "gdk_gl_texture_get_type")
	gl_texture_get_type :: proc() -> c.size_t ---
	// Creates a new texture for an existing GL texture.
	//
	// Note that the GL texture must not be modified until @destroy is called,
	// which will happen when the GdkTexture object is finalized, or due to
	// an explicit call of [method@Gdk.GLTexture.release].
	// return transfer: full, nullable: false
	@(link_name = "gdk_gl_texture_new")
	gl_texture_new :: proc(context_: ^GLContext, id: c.uint, width: c.int, height: c.int, destroy: glib.DestroyNotify, data: rawptr) -> ^GLTexture ---
	// Releases the GL resources held by a `GdkGLTexture`.
	//
	// The texture contents are still available via the
	// [method@Gdk.Texture.download] function, after this
	// function has been called.
	@(link_name = "gdk_gl_texture_release")
	gl_texture_release :: proc(self: ^GLTexture) ---
	@(link_name = "gdk_gl_texture_builder_get_type")
	gl_texture_builder_get_type :: proc() -> c.size_t ---
	// Creates a new texture builder.
	// return transfer: full, nullable: false
	@(link_name = "gdk_gl_texture_builder_new")
	gl_texture_builder_new :: proc() -> ^GLTextureBuilder ---
	// Builds a new `GdkTexture` with the values set up in the builder.
	//
	// The `destroy` function gets called when the returned texture gets released;
	// either when the texture is finalized or by an explicit call to
	// [method@Gdk.GLTexture.release]. It should release all GL resources associated
	// with the texture, such as the [property@Gdk.GLTextureBuilder:id] and the
	// [property@Gdk.GLTextureBuilder:sync].
	//
	// Note that it is a programming error to call this function if any mandatory
	// property has not been set.
	//
	// It is possible to call this function multiple times to create multiple textures,
	// possibly with changing properties in between.
	// return transfer: full, nullable: false
	@(link_name = "gdk_gl_texture_builder_build")
	gl_texture_builder_build :: proc(self: ^GLTextureBuilder, destroy: glib.DestroyNotify, data: rawptr) -> ^Texture ---
	// Gets the color state previously set via gdk_gl_texture_builder_set_color_state().
	@(link_name = "gdk_gl_texture_builder_get_color_state")
	gl_texture_builder_get_color_state :: proc(self: ^GLTextureBuilder) -> ^ColorState ---
	// Gets the context previously set via gdk_gl_texture_builder_set_context() or
	// %NULL if none was set.
	// return transfer: none, nullable: true
	@(link_name = "gdk_gl_texture_builder_get_context")
	gl_texture_builder_get_context :: proc(self: ^GLTextureBuilder) -> ^GLContext ---
	// Gets the format previously set via gdk_gl_texture_builder_set_format().
	@(link_name = "gdk_gl_texture_builder_get_format")
	gl_texture_builder_get_format :: proc(self: ^GLTextureBuilder) -> MemoryFormat ---
	// Gets whether the texture has a mipmap.
	@(link_name = "gdk_gl_texture_builder_get_has_mipmap")
	gl_texture_builder_get_has_mipmap :: proc(self: ^GLTextureBuilder) -> b32 ---
	// Gets the height previously set via gdk_gl_texture_builder_set_height() or
	// 0 if the height wasn't set.
	@(link_name = "gdk_gl_texture_builder_get_height")
	gl_texture_builder_get_height :: proc(self: ^GLTextureBuilder) -> c.int ---
	// Gets the texture id previously set via gdk_gl_texture_builder_set_id() or
	// 0 if the id wasn't set.
	@(link_name = "gdk_gl_texture_builder_get_id")
	gl_texture_builder_get_id :: proc(self: ^GLTextureBuilder) -> c.uint ---
	// Gets the `GLsync` previously set via gdk_gl_texture_builder_set_sync().
	// return transfer: none, nullable: true
	@(link_name = "gdk_gl_texture_builder_get_sync")
	gl_texture_builder_get_sync :: proc(self: ^GLTextureBuilder) -> rawptr ---
	// Gets the region previously set via gdk_gl_texture_builder_set_update_region() or
	// %NULL if none was set.
	// return transfer: none, nullable: true
	@(link_name = "gdk_gl_texture_builder_get_update_region")
	gl_texture_builder_get_update_region :: proc(self: ^GLTextureBuilder) -> ^cairo.Region ---
	// Gets the texture previously set via gdk_gl_texture_builder_set_update_texture() or
	// %NULL if none was set.
	// return transfer: none, nullable: true
	@(link_name = "gdk_gl_texture_builder_get_update_texture")
	gl_texture_builder_get_update_texture :: proc(self: ^GLTextureBuilder) -> ^Texture ---
	// Gets the width previously set via gdk_gl_texture_builder_set_width() or
	// 0 if the width wasn't set.
	@(link_name = "gdk_gl_texture_builder_get_width")
	gl_texture_builder_get_width :: proc(self: ^GLTextureBuilder) -> c.int ---
	// Sets the color state for the texture.
	//
	// By default, the sRGB colorstate is used. If you don't know what
	// colorstates are, this is probably the right thing.
	@(link_name = "gdk_gl_texture_builder_set_color_state")
	gl_texture_builder_set_color_state :: proc(self: ^GLTextureBuilder, color_state: ^ColorState) ---
	// Sets the context to be used for the texture. This is the context that owns
	// the texture.
	//
	// The context must be set before calling [method@Gdk.GLTextureBuilder.build].
	@(link_name = "gdk_gl_texture_builder_set_context")
	gl_texture_builder_set_context :: proc(self: ^GLTextureBuilder, context_: ^GLContext) ---
	// Sets the format of the texture. The default is `GDK_MEMORY_R8G8B8A8_PREMULTIPLIED`.
	//
	// The format is the preferred format the texture data should be downloaded to. The
	// format must be supported by the GL version of [property@Gdk.GLTextureBuilder:context].
	//
	// GDK's texture download code assumes that the format corresponds to the storage
	// parameters of the GL texture in an obvious way. For example, a format of
	// `GDK_MEMORY_R16G16B16A16_PREMULTIPLIED` is expected to be stored as `GL_RGBA16`
	// texture, and `GDK_MEMORY_G8A8` is expected to be stored as `GL_RG8` texture.
	//
	// Setting the right format is particularly useful when using high bit depth textures
	// to preserve the bit depth, to set the correct value for unpremultiplied textures
	// and to make sure opaque textures are treated as such.
	//
	// Non-RGBA textures need to have swizzling parameters set up properly to be usable
	// in GSK's shaders.
	@(link_name = "gdk_gl_texture_builder_set_format")
	gl_texture_builder_set_format :: proc(self: ^GLTextureBuilder, format: MemoryFormat) ---
	// Sets whether the texture has a mipmap. This allows the renderer and other users of the
	// generated texture to use a higher quality downscaling.
	//
	// Typically, the `glGenerateMipmap` function is used to generate a mimap.
	@(link_name = "gdk_gl_texture_builder_set_has_mipmap")
	gl_texture_builder_set_has_mipmap :: proc(self: ^GLTextureBuilder, has_mipmap: b32) ---
	// Sets the height of the texture.
	//
	// The height must be set before calling [method@Gdk.GLTextureBuilder.build].
	@(link_name = "gdk_gl_texture_builder_set_height")
	gl_texture_builder_set_height :: proc(self: ^GLTextureBuilder, height: c.int) ---
	// Sets the texture id of the texture. The texture id must remain unmodified
	// until the texture was finalized. See [method@Gdk.GLTextureBuilder.build]
	// for a longer discussion.
	//
	// The id must be set before calling [method@Gdk.GLTextureBuilder.build].
	@(link_name = "gdk_gl_texture_builder_set_id")
	gl_texture_builder_set_id :: proc(self: ^GLTextureBuilder, id: c.uint) ---
	// Sets the GLSync object to use for the texture.
	//
	// GTK will wait on this object before using the created `GdkTexture`.
	//
	// The `destroy` function that is passed to [method@Gdk.GLTextureBuilder.build]
	// is responsible for freeing the sync object when it is no longer needed.
	// The texture builder does not destroy it and it is the callers
	// responsibility to make sure it doesn't leak.
	@(link_name = "gdk_gl_texture_builder_set_sync")
	gl_texture_builder_set_sync :: proc(self: ^GLTextureBuilder, sync: rawptr) ---
	// Sets the region to be updated by this texture. Together with
	// [property@Gdk.GLTextureBuilder:update-texture] this describes an
	// update of a previous texture.
	//
	// When rendering animations of large textures, it is possible that
	// consecutive textures are only updating contents in parts of the texture.
	// It is then possible to describe this update via these two properties,
	// so that GTK can avoid rerendering parts that did not change.
	//
	// An example would be a screen recording where only the mouse pointer moves.
	@(link_name = "gdk_gl_texture_builder_set_update_region")
	gl_texture_builder_set_update_region :: proc(self: ^GLTextureBuilder, region: ^cairo.Region) ---
	// Sets the texture to be updated by this texture. See
	// [method@Gdk.GLTextureBuilder.set_update_region] for an explanation.
	@(link_name = "gdk_gl_texture_builder_set_update_texture")
	gl_texture_builder_set_update_texture :: proc(self: ^GLTextureBuilder, texture: ^Texture) ---
	// Sets the width of the texture.
	//
	// The width must be set before calling [method@Gdk.GLTextureBuilder.build].
	@(link_name = "gdk_gl_texture_builder_set_width")
	gl_texture_builder_set_width :: proc(self: ^GLTextureBuilder, width: c.int) ---
	@(link_name = "gdk_grab_broken_event_get_type")
	grab_broken_event_get_type :: proc() -> c.size_t ---
	// Extracts the grab surface from a grab broken event.
	@(link_name = "gdk_grab_broken_event_get_grab_surface")
	grab_broken_event_get_grab_surface :: proc(event: ^GrabBrokenEvent) -> ^Surface ---
	// Checks whether the grab broken event is for an implicit grab.
	@(link_name = "gdk_grab_broken_event_get_implicit")
	grab_broken_event_get_implicit :: proc(event: ^GrabBrokenEvent) -> b32 ---
	@(link_name = "gdk_key_event_get_type")
	key_event_get_type :: proc() -> c.size_t ---
	// Extracts the consumed modifiers from a key event.
	@(link_name = "gdk_key_event_get_consumed_modifiers")
	key_event_get_consumed_modifiers :: proc(event: ^KeyEvent) -> ModifierType ---
	// Extracts the keycode from a key event.
	@(link_name = "gdk_key_event_get_keycode")
	key_event_get_keycode :: proc(event: ^KeyEvent) -> c.uint ---
	// Extracts the keyval from a key event.
	@(link_name = "gdk_key_event_get_keyval")
	key_event_get_keyval :: proc(event: ^KeyEvent) -> c.uint ---
	// Extracts the layout from a key event.
	@(link_name = "gdk_key_event_get_layout")
	key_event_get_layout :: proc(event: ^KeyEvent) -> c.uint ---
	// Extracts the shift level from a key event.
	@(link_name = "gdk_key_event_get_level")
	key_event_get_level :: proc(event: ^KeyEvent) -> c.uint ---
	// Gets a keyval and modifier combination that will match
	// the event.
	//
	// See [method@Gdk.KeyEvent.matches].
	@(link_name = "gdk_key_event_get_match")
	key_event_get_match_c :: proc(event: ^KeyEvent, keyval: ^c.uint, modifiers: ^ModifierType) -> b32 ---
	// Extracts whether the key event is for a modifier key.
	@(link_name = "gdk_key_event_is_modifier")
	key_event_is_modifier :: proc(event: ^KeyEvent) -> b32 ---
	// Matches a key event against a keyval and modifiers.
	//
	// This is typically used to trigger keyboard shortcuts such as Ctrl-C.
	//
	// Partial matches are possible where the combination matches
	// if the currently active group is ignored.
	//
	// Note that we ignore Caps Lock for matching.
	@(link_name = "gdk_key_event_matches")
	key_event_matches :: proc(event: ^KeyEvent, keyval: c.uint, modifiers: ModifierType) -> KeyMatch ---
	@(link_name = "gdk_memory_texture_get_type")
	memory_texture_get_type :: proc() -> c.size_t ---
	// Creates a new texture for a blob of image data.
	//
	// The `GBytes` must contain @stride × @height pixels
	// in the given format.
	// return transfer: full, nullable: false
	@(link_name = "gdk_memory_texture_new")
	memory_texture_new :: proc(width: c.int, height: c.int, format: MemoryFormat, bytes: ^glib.Bytes, stride: c.size_t) -> ^MemoryTexture ---
	@(link_name = "gdk_memory_texture_builder_get_type")
	memory_texture_builder_get_type :: proc() -> c.size_t ---
	// Creates a new texture builder.
	// return transfer: full, nullable: false
	@(link_name = "gdk_memory_texture_builder_new")
	memory_texture_builder_new :: proc() -> ^MemoryTextureBuilder ---
	// Builds a new `GdkTexture` with the values set up in the builder.
	//
	// Note that it is a programming error to call this function if any mandatory
	// property has not been set.
	//
	// It is possible to call this function multiple times to create multiple textures,
	// possibly with changing properties in between.
	// return transfer: full, nullable: false
	@(link_name = "gdk_memory_texture_builder_build")
	memory_texture_builder_build :: proc(self: ^MemoryTextureBuilder) -> ^Texture ---
	// Gets the bytes previously set via gdk_memory_texture_builder_set_bytes()
	// or %NULL if none was set.
	// return transfer: none, nullable: true
	@(link_name = "gdk_memory_texture_builder_get_bytes")
	memory_texture_builder_get_bytes :: proc(self: ^MemoryTextureBuilder) -> ^glib.Bytes ---
	// Gets the colorstate previously set via gdk_memory_texture_builder_set_color_state().
	@(link_name = "gdk_memory_texture_builder_get_color_state")
	memory_texture_builder_get_color_state :: proc(self: ^MemoryTextureBuilder) -> ^ColorState ---
	// Gets the format previously set via gdk_memory_texture_builder_set_format().
	@(link_name = "gdk_memory_texture_builder_get_format")
	memory_texture_builder_get_format :: proc(self: ^MemoryTextureBuilder) -> MemoryFormat ---
	// Gets the height previously set via gdk_memory_texture_builder_set_height()
	// or 0 if the height wasn't set.
	@(link_name = "gdk_memory_texture_builder_get_height")
	memory_texture_builder_get_height :: proc(self: ^MemoryTextureBuilder) -> c.int ---
	// Gets the offset previously set via gdk_memory_texture_builder_set_offset().
	@(link_name = "gdk_memory_texture_builder_get_offset")
	memory_texture_builder_get_offset :: proc(self: ^MemoryTextureBuilder, plane: c.uint) -> c.size_t ---
	// Gets the stride previously set via gdk_memory_texture_builder_set_stride().
	@(link_name = "gdk_memory_texture_builder_get_stride")
	memory_texture_builder_get_stride :: proc(self: ^MemoryTextureBuilder) -> c.size_t ---
	// Gets the stride previously set via gdk_memory_texture_builder_set_stride_for_plane().
	@(link_name = "gdk_memory_texture_builder_get_stride_for_plane")
	memory_texture_builder_get_stride_for_plane :: proc(self: ^MemoryTextureBuilder, plane: c.uint) -> c.size_t ---
	// Gets the region previously set via gdk_memory_texture_builder_set_update_region()
	// or %NULL if none was set.
	// return transfer: none, nullable: true
	@(link_name = "gdk_memory_texture_builder_get_update_region")
	memory_texture_builder_get_update_region :: proc(self: ^MemoryTextureBuilder) -> ^cairo.Region ---
	// Gets the texture previously set via gdk_memory_texture_builder_set_update_texture()
	// or %NULL if none was set.
	// return transfer: none, nullable: true
	@(link_name = "gdk_memory_texture_builder_get_update_texture")
	memory_texture_builder_get_update_texture :: proc(self: ^MemoryTextureBuilder) -> ^Texture ---
	// Gets the width previously set via gdk_memory_texture_builder_set_width()
	// or 0 if the width wasn't set.
	@(link_name = "gdk_memory_texture_builder_get_width")
	memory_texture_builder_get_width :: proc(self: ^MemoryTextureBuilder) -> c.int ---
	// Sets the data to be shown but the texture.
	//
	// The bytes must be set before calling [method@Gdk.MemoryTextureBuilder.build].
	@(link_name = "gdk_memory_texture_builder_set_bytes")
	memory_texture_builder_set_bytes :: proc(self: ^MemoryTextureBuilder, bytes: ^glib.Bytes) ---
	// Sets the colorstate describing the data.
	//
	// By default, the sRGB colorstate is used. If you don't know
	// what colorstates are, this is probably the right thing.
	@(link_name = "gdk_memory_texture_builder_set_color_state")
	memory_texture_builder_set_color_state :: proc(self: ^MemoryTextureBuilder, color_state: ^ColorState) ---
	// Sets the format of the bytes.
	//
	// The default is `GDK_MEMORY_R8G8B8A8_PREMULTIPLIED`.
	@(link_name = "gdk_memory_texture_builder_set_format")
	memory_texture_builder_set_format :: proc(self: ^MemoryTextureBuilder, format: MemoryFormat) ---
	// Sets the height of the texture.
	//
	// The height must be set before calling [method@Gdk.MemoryTextureBuilder.build]
	// and conform to size requirements of the provided format.
	@(link_name = "gdk_memory_texture_builder_set_height")
	memory_texture_builder_set_height :: proc(self: ^MemoryTextureBuilder, height: c.int) ---
	// Sets the offset of the texture for @plane.
	@(link_name = "gdk_memory_texture_builder_set_offset")
	memory_texture_builder_set_offset :: proc(self: ^MemoryTextureBuilder, plane: c.uint, offset: c.size_t) ---
	// Sets the rowstride of the bytes used.
	//
	// The rowstride must be set before calling [method@Gdk.MemoryTextureBuilder.build].
	@(link_name = "gdk_memory_texture_builder_set_stride")
	memory_texture_builder_set_stride :: proc(self: ^MemoryTextureBuilder, stride: c.size_t) ---
	// Sets the stride of the texture for @plane.
	@(link_name = "gdk_memory_texture_builder_set_stride_for_plane")
	memory_texture_builder_set_stride_for_plane :: proc(self: ^MemoryTextureBuilder, plane: c.uint, stride: c.size_t) ---
	// Sets the region to be updated by this texture.
	//
	// Together with [property@Gdk.MemoryTextureBuilder:update-texture],
	// this describes an update of a previous texture.
	//
	// When rendering animations of large textures, it is possible that
	// consecutive textures are only updating contents in parts of the texture.
	// It is then possible to describe this update via these two properties,
	// so that GTK can avoid rerendering parts that did not change.
	//
	// An example would be a screen recording where only the mouse pointer moves.
	@(link_name = "gdk_memory_texture_builder_set_update_region")
	memory_texture_builder_set_update_region :: proc(self: ^MemoryTextureBuilder, region: ^cairo.Region) ---
	// Sets the texture to be updated by this texture.
	//
	// See [method@Gdk.MemoryTextureBuilder.set_update_region] for an explanation.
	@(link_name = "gdk_memory_texture_builder_set_update_texture")
	memory_texture_builder_set_update_texture :: proc(self: ^MemoryTextureBuilder, texture: ^Texture) ---
	// Sets the width of the texture.
	//
	// The width must be set before calling [method@Gdk.MemoryTextureBuilder.build]
	// and conform to size requirements of the provided format.
	@(link_name = "gdk_memory_texture_builder_set_width")
	memory_texture_builder_set_width :: proc(self: ^MemoryTextureBuilder, width: c.int) ---
	@(link_name = "gdk_monitor_get_type")
	monitor_get_type :: proc() -> c.size_t ---
	// Gets the name of the monitor's connector, if available.
	//
	// These are strings such as "eDP-1", or "HDMI-2". They depend
	// on software and hardware configuration, and should not be
	// relied on as stable identifiers of a specific monitor.
	// return transfer: none, nullable: true
	@(link_name = "gdk_monitor_get_connector")
	monitor_get_connector :: proc(monitor: ^Monitor) -> cstring ---
	// Gets a string describing the monitor, if available.
	//
	// This can be used to identify a monitor in the UI.
	// return transfer: none, nullable: true
	@(link_name = "gdk_monitor_get_description")
	monitor_get_description :: proc(monitor: ^Monitor) -> cstring ---
	// Gets the display that this monitor belongs to.
	@(link_name = "gdk_monitor_get_display")
	monitor_get_display :: proc(monitor: ^Monitor) -> ^Display ---
	// Retrieves the size and position of the monitor within the
	// display coordinate space.
	//
	// The returned geometry is in  ”application pixels”, not in
	// ”device pixels” (see [method@Gdk.Monitor.get_scale]).
	@(link_name = "gdk_monitor_get_geometry")
	monitor_get_geometry_c :: proc(monitor: ^Monitor, geometry: ^Rectangle) ---
	// Gets the height in millimeters of the monitor.
	@(link_name = "gdk_monitor_get_height_mm")
	monitor_get_height_mm :: proc(monitor: ^Monitor) -> c.int ---
	// Gets the name or PNP ID of the monitor's manufacturer.
	//
	// Note that this value might also vary depending on actual
	// display backend.
	//
	// The PNP ID registry is located at
	// [https://uefi.org/pnp_id_list](https://uefi.org/pnp_id_list).
	// return transfer: none, nullable: true
	@(link_name = "gdk_monitor_get_manufacturer")
	monitor_get_manufacturer :: proc(monitor: ^Monitor) -> cstring ---
	// Gets the string identifying the monitor model, if available.
	// return transfer: none, nullable: true
	@(link_name = "gdk_monitor_get_model")
	monitor_get_model :: proc(monitor: ^Monitor) -> cstring ---
	// Gets the refresh rate of the monitor, if available.
	//
	// The value is in milli-Hertz, so a refresh rate of 60Hz
	// is returned as 60000.
	@(link_name = "gdk_monitor_get_refresh_rate")
	monitor_get_refresh_rate :: proc(monitor: ^Monitor) -> c.int ---
	// Gets the internal scale factor that maps from monitor coordinates
	// to device pixels.
	//
	// This can be used if you want to create pixel based data for a
	// particular monitor, but most of the time you’re drawing to a surface
	// where it is better to use [method@Gdk.Surface.get_scale] instead.
	@(link_name = "gdk_monitor_get_scale")
	monitor_get_scale :: proc(monitor: ^Monitor) -> c.double ---
	// Gets the internal scale factor that maps from monitor coordinates
	// to device pixels.
	//
	// On traditional systems this is 1, but on very high density outputs
	// it can be a higher value (often 2).
	//
	// This can be used if you want to create pixel based data for a
	// particular monitor, but most of the time you’re drawing to a surface
	// where it is better to use [method@Gdk.Surface.get_scale_factor] instead.
	@(link_name = "gdk_monitor_get_scale_factor")
	monitor_get_scale_factor :: proc(monitor: ^Monitor) -> c.int ---
	// Gets information about the layout of red, green and blue
	// primaries for pixels.
	@(link_name = "gdk_monitor_get_subpixel_layout")
	monitor_get_subpixel_layout :: proc(monitor: ^Monitor) -> SubpixelLayout ---
	// Gets the width in millimeters of the monitor.
	@(link_name = "gdk_monitor_get_width_mm")
	monitor_get_width_mm :: proc(monitor: ^Monitor) -> c.int ---
	// Returns %TRUE if the @monitor object corresponds to a
	// physical monitor.
	//
	// The @monitor becomes invalid when the physical monitor
	// is unplugged or removed.
	@(link_name = "gdk_monitor_is_valid")
	monitor_is_valid :: proc(monitor: ^Monitor) -> b32 ---
	@(link_name = "gdk_motion_event_get_type")
	motion_event_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_pad_event_get_type")
	pad_event_get_type :: proc() -> c.size_t ---
	// Extracts the information from a pad strip or ring event.
	@(link_name = "gdk_pad_event_get_axis_value")
	pad_event_get_axis_value_c :: proc(event: ^PadEvent, index: ^c.uint, value: ^c.double) ---
	// Extracts information about the pressed button from
	// a pad event.
	@(link_name = "gdk_pad_event_get_button")
	pad_event_get_button :: proc(event: ^PadEvent) -> c.uint ---
	// Extracts group and mode information from a pad event.
	@(link_name = "gdk_pad_event_get_group_mode")
	pad_event_get_group_mode_c :: proc(event: ^PadEvent, group: ^c.uint, mode: ^c.uint) ---
	@(link_name = "gdk_proximity_event_get_type")
	proximity_event_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_scroll_event_get_type")
	scroll_event_get_type :: proc() -> c.size_t ---
	// Extracts the scroll deltas of a scroll event.
	//
	// The deltas will be zero unless the scroll direction
	// is %GDK_SCROLL_SMOOTH.
	//
	// For the representation unit of these deltas, see
	// [method@Gdk.ScrollEvent.get_unit].
	@(link_name = "gdk_scroll_event_get_deltas")
	scroll_event_get_deltas_c :: proc(event: ^ScrollEvent, delta_x: ^c.double, delta_y: ^c.double) ---
	// Extracts the direction of a scroll event.
	@(link_name = "gdk_scroll_event_get_direction")
	scroll_event_get_direction :: proc(event: ^ScrollEvent) -> ScrollDirection ---
	// Extracts the scroll direction relative to the physical motion.
	@(link_name = "gdk_scroll_event_get_relative_direction")
	scroll_event_get_relative_direction :: proc(event: ^ScrollEvent) -> ScrollRelativeDirection ---
	// Extracts the scroll delta unit of a scroll event.
	//
	// The unit will always be %GDK_SCROLL_UNIT_WHEEL if the scroll direction is not
	// %GDK_SCROLL_SMOOTH.
	@(link_name = "gdk_scroll_event_get_unit")
	scroll_event_get_unit :: proc(event: ^ScrollEvent) -> ScrollUnit ---
	// Check whether a scroll event is a stop scroll event.
	//
	// Scroll sequences with smooth scroll information may provide
	// a stop scroll event once the interaction with the device finishes,
	// e.g. by lifting a finger. This stop scroll event is the signal
	// that a widget may trigger kinetic scrolling based on the current
	// velocity.
	//
	// Stop scroll events always have a delta of 0/0.
	@(link_name = "gdk_scroll_event_is_stop")
	scroll_event_is_stop :: proc(event: ^ScrollEvent) -> b32 ---
	@(link_name = "gdk_seat_get_type")
	seat_get_type :: proc() -> c.size_t ---
	// Returns the capabilities this `GdkSeat` currently has.
	@(link_name = "gdk_seat_get_capabilities")
	seat_get_capabilities :: proc(seat: ^Seat) -> SeatCapabilities ---
	// Returns the devices that match the given capabilities.
	// return transfer: container, nullable: false
	@(link_name = "gdk_seat_get_devices")
	seat_get_devices :: proc(seat: ^Seat, capabilities: SeatCapabilities) -> ^glib.List ---
	// Returns the `GdkDisplay` this seat belongs to.
	@(link_name = "gdk_seat_get_display")
	seat_get_display :: proc(seat: ^Seat) -> ^Display ---
	// Returns the device that routes keyboard events.
	// return transfer: none, nullable: true
	@(link_name = "gdk_seat_get_keyboard")
	seat_get_keyboard :: proc(seat: ^Seat) -> ^Device ---
	// Returns the device that routes pointer events.
	// return transfer: none, nullable: true
	@(link_name = "gdk_seat_get_pointer")
	seat_get_pointer :: proc(seat: ^Seat) -> ^Device ---
	// Returns all `GdkDeviceTools` that are known to the application.
	// return transfer: container, nullable: false
	@(link_name = "gdk_seat_get_tools")
	seat_get_tools :: proc(seat: ^Seat) -> ^glib.List ---
	@(link_name = "gdk_snapshot_get_type")
	snapshot_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_surface_get_type")
	surface_get_type :: proc() -> c.size_t ---
	// Create a new popup surface.
	//
	// The surface will be attached to @parent and can be positioned
	// relative to it using [method@Gdk.Popup.present].
	// return transfer: full, nullable: false
	@(link_name = "gdk_surface_new_popup")
	surface_new_popup :: proc(parent: ^Surface, autohide: b32) -> ^Surface ---
	// Creates a new toplevel surface.
	// return transfer: full, nullable: false
	@(link_name = "gdk_surface_new_toplevel")
	surface_new_toplevel :: proc(display: ^Display) -> ^Surface ---
	// Emits a short beep associated to @surface.
	//
	// If the display of @surface does not support per-surface beeps,
	// emits a short beep on the display just as [method@Gdk.Display.beep].
	@(link_name = "gdk_surface_beep")
	surface_beep :: proc(surface: ^Surface) ---
	// Creates a new `GdkCairoContext` for rendering on @surface.
	// return transfer: full, nullable: false
	@(link_name = "gdk_surface_create_cairo_context")
	surface_create_cairo_context :: proc(surface: ^Surface) -> ^CairoContext ---
	// Creates a new `GdkGLContext` for the `GdkSurface`.
	//
	// The context is disconnected from any particular surface or surface.
	// If the creation of the `GdkGLContext` failed, @error will be set.
	// Before using the returned `GdkGLContext`, you will need to
	// call [method@Gdk.GLContext.make_current] or [method@Gdk.GLContext.realize].
	// return transfer: full, nullable: false
	@(link_name = "gdk_surface_create_gl_context")
	surface_create_gl_context_c :: proc(surface: ^Surface, error_: ^^glib.Error) -> ^GLContext ---
	// Create a new Cairo surface that is as compatible as possible with the
	// given @surface.
	//
	// For example the new surface will have the same fallback resolution
	// and font options as @surface. Generally, the new surface will also
	// use the same backend as @surface, unless that is not possible for
	// some reason. The type of the returned surface may be examined with
	// cairo_surface_get_type().
	//
	// Initially the surface contents are all 0 (transparent if contents
	// have transparency, black otherwise.)
	//
	// This function always returns a valid pointer, but it will return a
	// pointer to a “nil” surface if @other is already in an error state
	// or any other error occurs.
	// return transfer: full, nullable: false
	@(link_name = "gdk_surface_create_similar_surface")
	surface_create_similar_surface :: proc(surface: ^Surface, content: cairo.Content, width: c.int, height: c.int) -> ^cairo.Surface ---
	// Sets an error and returns %NULL.
	// return transfer: full, nullable: false
	@(link_name = "gdk_surface_create_vulkan_context")
	surface_create_vulkan_context_c :: proc(surface: ^Surface, error_: ^^glib.Error) -> ^VulkanContext ---
	// Destroys the window system resources associated with @surface and
	// decrements @surface's reference count.
	//
	// The window system resources for all children of @surface are also
	// destroyed, but the children’s reference counts are not decremented.
	//
	// Note that a surface will not be destroyed automatically when its
	// reference count reaches zero. You must call this function yourself
	// before that happens.
	@(link_name = "gdk_surface_destroy")
	surface_destroy :: proc(surface: ^Surface) ---
	// Retrieves a `GdkCursor` pointer for the cursor currently set on the
	// `GdkSurface`.
	//
	// If the return value is %NULL then there is no custom cursor set on
	// the surface, and it is using the cursor for its parent surface.
	//
	// Use [method@Gdk.Surface.set_cursor] to unset the cursor of the surface.
	// return transfer: none, nullable: true
	@(link_name = "gdk_surface_get_cursor")
	surface_get_cursor :: proc(surface: ^Surface) -> ^Cursor ---
	// Retrieves a `GdkCursor` pointer for the @device currently set on the
	// specified `GdkSurface`.
	//
	// If the return value is %NULL then there is no custom cursor set on the
	// specified surface, and it is using the cursor for its parent surface.
	//
	// Use [method@Gdk.Surface.set_cursor] to unset the cursor of the surface.
	// return transfer: none, nullable: true
	@(link_name = "gdk_surface_get_device_cursor")
	surface_get_device_cursor :: proc(surface: ^Surface, device: ^Device) -> ^Cursor ---
	// Obtains the current device position and modifier state.
	//
	// The position is given in coordinates relative to the upper
	// left corner of @surface.
	@(link_name = "gdk_surface_get_device_position")
	surface_get_device_position_c :: proc(surface: ^Surface, device: ^Device, x: ^c.double, y: ^c.double, mask: ^ModifierType) -> b32 ---
	// Gets the `GdkDisplay` associated with a `GdkSurface`.
	@(link_name = "gdk_surface_get_display")
	surface_get_display :: proc(surface: ^Surface) -> ^Display ---
	// Gets the frame clock for the surface.
	//
	// The frame clock for a surface never changes unless the surface is
	// reparented to a new toplevel surface.
	@(link_name = "gdk_surface_get_frame_clock")
	surface_get_frame_clock :: proc(surface: ^Surface) -> ^FrameClock ---
	// Returns the height of the given @surface.
	//
	// Surface size is reported in ”application pixels”, not
	// ”device pixels” (see [method@Gdk.Surface.get_scale_factor]).
	@(link_name = "gdk_surface_get_height")
	surface_get_height :: proc(surface: ^Surface) -> c.int ---
	// Checks whether the surface has been mapped.
	//
	// A surface is mapped with [method@Gdk.Toplevel.present]
	// or [method@Gdk.Popup.present].
	@(link_name = "gdk_surface_get_mapped")
	surface_get_mapped :: proc(surface: ^Surface) -> b32 ---
	// Returns the internal scale that maps from surface coordinates
	// to the actual device pixels.
	//
	// When the scale is bigger than 1, the windowing system prefers to get
	// buffers with a resolution that is bigger than the surface size (e.g.
	// to show the surface on a high-resolution display, or in a magnifier).
	//
	// Compare with [method@Gdk.Surface.get_scale_factor], which returns the
	// next larger integer.
	//
	// The scale may change during the lifetime of the surface.
	@(link_name = "gdk_surface_get_scale")
	surface_get_scale :: proc(surface: ^Surface) -> c.double ---
	// Returns the internal scale factor that maps from surface coordinates
	// to the actual device pixels.
	//
	// On traditional systems this is 1, but on very high density outputs
	// this can be a higher value (often 2). A higher value means that drawing
	// is automatically scaled up to a higher resolution, so any code doing
	// drawing will automatically look nicer. However, if you are supplying
	// pixel-based data the scale value can be used to determine whether to
	// use a pixel resource with higher resolution data.
	//
	// The scale factor may change during the lifetime of the surface.
	@(link_name = "gdk_surface_get_scale_factor")
	surface_get_scale_factor :: proc(surface: ^Surface) -> c.int ---
	// Returns the width of the given @surface.
	//
	// Surface size is reported in ”application pixels”, not
	// ”device pixels” (see [method@Gdk.Surface.get_scale_factor]).
	@(link_name = "gdk_surface_get_width")
	surface_get_width :: proc(surface: ^Surface) -> c.int ---
	// Hide the surface.
	//
	// For toplevel surfaces, withdraws them, so they will no longer be
	// known to the window manager; for all surfaces, unmaps them, so
	// they won’t be displayed. Normally done automatically as
	// part of [gtk_widget_hide()](../gtk4/method.Widget.hide.html).
	@(link_name = "gdk_surface_hide")
	surface_hide :: proc(surface: ^Surface) ---
	// Check to see if a surface is destroyed.
	@(link_name = "gdk_surface_is_destroyed")
	surface_is_destroyed :: proc(surface: ^Surface) -> b32 ---
	// Forces a [signal@Gdk.Surface::render] signal emission for @surface
	// to be scheduled.
	//
	// This function is useful for implementations that track invalid
	// regions on their own.
	@(link_name = "gdk_surface_queue_render")
	surface_queue_render :: proc(surface: ^Surface) ---
	// Request a layout phase from the surface's frame clock.
	//
	// See [method@Gdk.FrameClock.request_phase].
	@(link_name = "gdk_surface_request_layout")
	surface_request_layout :: proc(surface: ^Surface) ---
	// Sets the default mouse pointer for a `GdkSurface`.
	//
	// Passing %NULL for the @cursor argument means that @surface will use
	// the cursor of its parent surface. Most surfaces should use this default.
	// Note that @cursor must be for the same display as @surface.
	//
	// Use [ctor@Gdk.Cursor.new_from_name] or [ctor@Gdk.Cursor.new_from_texture]
	// to create the cursor. To make the cursor invisible, use %GDK_BLANK_CURSOR.
	@(link_name = "gdk_surface_set_cursor")
	surface_set_cursor :: proc(surface: ^Surface, cursor: ^Cursor) ---
	// Sets a specific `GdkCursor` for a given device when it gets inside @surface.
	//
	// Passing %NULL for the @cursor argument means that @surface will use the
	// cursor of its parent surface. Most surfaces should use this default.
	//
	// Use [ctor@Gdk.Cursor.new_from_name] or [ctor@Gdk.Cursor.new_from_texture]
	// to create the cursor. To make the cursor invisible, use %GDK_BLANK_CURSOR.
	@(link_name = "gdk_surface_set_device_cursor")
	surface_set_device_cursor :: proc(surface: ^Surface, device: ^Device, cursor: ^Cursor) ---
	// Apply the region to the surface for the purpose of event
	// handling.
	//
	// Mouse events which happen while the pointer position corresponds
	// to an unset bit in the mask will be passed on the surface below
	// @surface.
	//
	// An input region is typically used with RGBA surfaces. The alpha
	// channel of the surface defines which pixels are invisible and
	// allows for nicely antialiased borders, and the input region
	// controls where the surface is “clickable”.
	//
	// Use [method@Gdk.Display.supports_input_shapes] to find out if
	// a particular backend supports input regions.
	@(link_name = "gdk_surface_set_input_region")
	surface_set_input_region :: proc(surface: ^Surface, region: ^cairo.Region) ---
	// Marks a region of the `GdkSurface` as opaque.
	//
	// For optimisation purposes, compositing window managers may
	// like to not draw obscured regions of surfaces, or turn off blending
	// during for these regions. With RGB windows with no transparency,
	// this is just the shape of the window, but with ARGB32 windows, the
	// compositor does not know what regions of the window are transparent
	// or not.
	//
	// This function only works for toplevel surfaces.
	//
	// GTK will update this property automatically if the @surface background
	// is opaque, as we know where the opaque regions are. If your surface
	// background is not opaque, please update this property in your
	// [GtkWidgetClass.css_changed](../gtk4/vfunc.Widget.css_changed.html) handler.
	@(link_name = "gdk_surface_set_opaque_region")
	surface_set_opaque_region :: proc(surface: ^Surface, region: ^cairo.Region) ---
	// Translates coordinates between two surfaces.
	//
	// Note that this only works if @to and @from are popups or
	// transient-for to the same toplevel (directly or indirectly).
	@(link_name = "gdk_surface_translate_coordinates")
	surface_translate_coordinates :: proc(from: ^Surface, to: ^Surface, x: ^c.double, y: ^c.double) -> b32 ---
	@(link_name = "gdk_texture_get_type")
	texture_get_type :: proc() -> c.size_t ---
	// Creates a new texture object representing the `GdkPixbuf`.
	//
	// This function is threadsafe, so that you can e.g. use GTask
	// and [method@Gio.Task.run_in_thread] to avoid blocking the main
	// thread while loading a big image.
	// return transfer: full, nullable: false
	@(link_name = "gdk_texture_new_for_pixbuf")
	texture_new_for_pixbuf :: proc(pixbuf: ^gdkpixbuf.Pixbuf) -> ^Texture ---
	// Creates a new texture by loading an image from memory,
	//
	// The file format is detected automatically. The supported formats
	// are PNG, JPEG and TIFF, though more formats might be available.
	//
	// If `NULL` is returned, then @error will be set.
	//
	// This function is threadsafe, so that you can e.g. use GTask
	// and [method@Gio.Task.run_in_thread] to avoid blocking the main thread
	// while loading a big image.
	//
	// ::: warning
	//     Note that this function should not be used with untrusted data.
	//     Use a proper image loading framework such as libglycin, which can
	//     load many image formats into a `GdkTexture`.
	// return transfer: full, nullable: false
	@(link_name = "gdk_texture_new_from_bytes")
	texture_new_from_bytes_c :: proc(bytes: ^glib.Bytes, error_: ^^glib.Error) -> ^Texture ---
	// Creates a new texture by loading an image from a file.
	//
	// The file format is detected automatically. The supported formats
	// are PNG, JPEG and TIFF, though more formats might be available.
	//
	// If `NULL` is returned, then @error will be set.
	//
	// This function is threadsafe, so that you can e.g. use GTask
	// and [method@Gio.Task.run_in_thread] to avoid blocking the main thread
	// while loading a big image.
	//
	// ::: warning
	//     Note that this function should not be used with untrusted data.
	//     Use a proper image loading framework such as libglycin, which can
	//     load many image formats into a `GdkTexture`.
	// return transfer: full, nullable: false
	@(link_name = "gdk_texture_new_from_file")
	texture_new_from_file_c :: proc(file: ^gio.File, error_: ^^glib.Error) -> ^Texture ---
	// Creates a new texture by loading an image from a file.
	//
	// The file format is detected automatically. The supported formats
	// are PNG, JPEG and TIFF, though more formats might be available.
	//
	// If `NULL` is returned, then @error will be set.
	//
	// This function is threadsafe, so that you can e.g. use GTask
	// and [method@Gio.Task.run_in_thread] to avoid blocking the main thread
	// while loading a big image.
	//
	// ::: warning
	//     Note that this function should not be used with untrusted data.
	//     Use a proper image loading framework such as libglycin, which can
	//     load many image formats into a `GdkTexture`.
	// return transfer: full, nullable: false
	@(link_name = "gdk_texture_new_from_filename")
	texture_new_from_filename_c :: proc(path: cstring, error_: ^^glib.Error) -> ^Texture ---
	// Creates a new texture by loading an image from a resource.
	//
	// The file format is detected automatically. The supported formats
	// are PNG, JPEG and TIFF, though more formats might be available.
	//
	// It is a fatal error if @resource_path does not specify a valid
	// image resource and the program will abort if that happens.
	// If you are unsure about the validity of a resource, use
	// [ctor@Gdk.Texture.new_from_file] to load it.
	//
	// This function is threadsafe, so that you can e.g. use GTask
	// and [method@Gio.Task.run_in_thread] to avoid blocking the main thread
	// while loading a big image.
	// return transfer: full, nullable: false
	@(link_name = "gdk_texture_new_from_resource")
	texture_new_from_resource :: proc(resource_path: cstring) -> ^Texture ---
	// Downloads the @texture into local memory.
	//
	// This may be an expensive operation, as the actual texture data
	// may reside on a GPU or on a remote display server.
	//
	// The data format of the downloaded data is equivalent to
	// %CAIRO_FORMAT_ARGB32, so every downloaded pixel requires
	// 4 bytes of memory.
	//
	// Downloading a texture into a Cairo image surface:
	// ```c
	// surface = cairo_image_surface_create (CAIRO_FORMAT_ARGB32,
	//                                       gdk_texture_get_width (texture),
	//                                       gdk_texture_get_height (texture));
	// gdk_texture_download (texture,
	//                       cairo_image_surface_get_data (surface),
	//                       cairo_image_surface_get_stride (surface));
	// cairo_surface_mark_dirty (surface);
	// ```
	//
	// For more flexible download capabilities, see
	// [struct@Gdk.TextureDownloader].
	@(link_name = "gdk_texture_download")
	texture_download :: proc(texture: ^Texture, data: [^]u8, stride: c.size_t) ---
	// Returns the color state associated with the texture.
	@(link_name = "gdk_texture_get_color_state")
	texture_get_color_state :: proc(self: ^Texture) -> ^ColorState ---
	// Gets the memory format most closely associated with the data of
	// the texture.
	//
	// Note that it may not be an exact match for texture data
	// stored on the GPU or with compression.
	//
	// The format can give an indication about the bit depth and opacity
	// of the texture and is useful to determine the best format for
	// downloading the texture.
	@(link_name = "gdk_texture_get_format")
	texture_get_format :: proc(self: ^Texture) -> MemoryFormat ---
	// Returns the height of the @texture, in pixels.
	@(link_name = "gdk_texture_get_height")
	texture_get_height :: proc(texture: ^Texture) -> c.int ---
	// Returns the width of @texture, in pixels.
	@(link_name = "gdk_texture_get_width")
	texture_get_width :: proc(texture: ^Texture) -> c.int ---
	// Store the given @texture to the @filename as a PNG file.
	//
	// This is a utility function intended for debugging and testing.
	// If you want more control over formats, proper error handling or
	// want to store to a [iface@Gio.File] or other location, you might
	// want to use [method@Gdk.Texture.save_to_png_bytes] or look into
	// the libglycin library.
	@(link_name = "gdk_texture_save_to_png")
	texture_save_to_png :: proc(texture: ^Texture, filename: cstring) -> b32 ---
	// Store the given @texture in memory as a PNG file.
	//
	// Use [ctor@Gdk.Texture.new_from_bytes] to read it back.
	//
	// If you want to serialize a texture, this is a convenient and
	// portable way to do that.
	//
	// If you need more control over the generated image, such as
	// attaching metadata, you should look into an image handling
	// library such as the libglycin library.
	//
	// If you are dealing with high dynamic range float data, you
	// might also want to consider [method@Gdk.Texture.save_to_tiff_bytes]
	// instead.
	// return transfer: full, nullable: false
	@(link_name = "gdk_texture_save_to_png_bytes")
	texture_save_to_png_bytes :: proc(texture: ^Texture) -> ^glib.Bytes ---
	// Store the given @texture to the @filename as a TIFF file.
	//
	// GTK will attempt to store data without loss.
	@(link_name = "gdk_texture_save_to_tiff")
	texture_save_to_tiff :: proc(texture: ^Texture, filename: cstring) -> b32 ---
	// Store the given @texture in memory as a TIFF file.
	//
	// Use [ctor@Gdk.Texture.new_from_bytes] to read it back.
	//
	// This function is intended to store a representation of the
	// texture's data that is as accurate as possible. This is
	// particularly relevant when working with high dynamic range
	// images and floating-point texture data.
	//
	// If that is not your concern and you are interested in a
	// smaller size and a more portable format, you might want to
	// use [method@Gdk.Texture.save_to_png_bytes].
	// return transfer: full, nullable: false
	@(link_name = "gdk_texture_save_to_tiff_bytes")
	texture_save_to_tiff_bytes :: proc(texture: ^Texture) -> ^glib.Bytes ---
	@(link_name = "gdk_touch_event_get_type")
	touch_event_get_type :: proc() -> c.size_t ---
	// Extracts whether a touch event is emulating a pointer event.
	@(link_name = "gdk_touch_event_get_emulating_pointer")
	touch_event_get_emulating_pointer :: proc(event: ^TouchEvent) -> b32 ---
	@(link_name = "gdk_touchpad_event_get_type")
	touchpad_event_get_type :: proc() -> c.size_t ---
	// Extracts delta information from a touchpad event.
	@(link_name = "gdk_touchpad_event_get_deltas")
	touchpad_event_get_deltas_c :: proc(event: ^TouchpadEvent, dx: ^c.double, dy: ^c.double) ---
	// Extracts the touchpad gesture phase from a touchpad event.
	@(link_name = "gdk_touchpad_event_get_gesture_phase")
	touchpad_event_get_gesture_phase :: proc(event: ^TouchpadEvent) -> TouchpadGesturePhase ---
	// Extracts the number of fingers from a touchpad event.
	@(link_name = "gdk_touchpad_event_get_n_fingers")
	touchpad_event_get_n_fingers :: proc(event: ^TouchpadEvent) -> c.uint ---
	// Extracts the angle delta from a touchpad pinch event.
	@(link_name = "gdk_touchpad_event_get_pinch_angle_delta")
	touchpad_event_get_pinch_angle_delta :: proc(event: ^TouchpadEvent) -> c.double ---
	// Extracts the scale from a touchpad pinch event.
	@(link_name = "gdk_touchpad_event_get_pinch_scale")
	touchpad_event_get_pinch_scale :: proc(event: ^TouchpadEvent) -> c.double ---
	@(link_name = "gdk_vulkan_context_get_type")
	vulkan_context_get_type :: proc() -> c.size_t ---
	@(link_name = "gdk_device_pad_get_type")
	device_pad_get_type :: proc() -> c.size_t ---
	// Returns the group the given @feature and @idx belong to.
	//
	// f the feature or index do not exist in @pad, -1 is returned.
	@(link_name = "gdk_device_pad_get_feature_group")
	device_pad_get_feature_group :: proc(pad: ^DevicePad, feature: DevicePadFeature, feature_idx: c.int) -> c.int ---
	// Returns the number of modes that @group may have.
	@(link_name = "gdk_device_pad_get_group_n_modes")
	device_pad_get_group_n_modes :: proc(pad: ^DevicePad, group_idx: c.int) -> c.int ---
	// Returns the number of features a tablet pad has.
	@(link_name = "gdk_device_pad_get_n_features")
	device_pad_get_n_features :: proc(pad: ^DevicePad, feature: DevicePadFeature) -> c.int ---
	// Returns the number of groups this pad device has.
	//
	// Pads have at least one group. A pad group is a subcollection of
	// buttons/strip/rings that is affected collectively by a same
	// current mode.
	@(link_name = "gdk_device_pad_get_n_groups")
	device_pad_get_n_groups :: proc(pad: ^DevicePad) -> c.int ---
	@(link_name = "gdk_drag_surface_get_type")
	drag_surface_get_type :: proc() -> c.size_t ---
	// Present @drag_surface.
	@(link_name = "gdk_drag_surface_present")
	drag_surface_present :: proc(drag_surface: ^DragSurface, width: c.int, height: c.int) -> b32 ---
	@(link_name = "gdk_paintable_get_type")
	paintable_get_type :: proc() -> c.size_t ---
	// Compute a concrete size for the `GdkPaintable`.
	//
	// Applies the sizing algorithm outlined in the
	// [CSS Image spec](https://drafts.csswg.org/css-images-3/#default-sizing)
	// to the given @paintable. See that link for more details.
	//
	// It is not necessary to call this function when both @specified_width
	// and @specified_height are known, but it is useful to call this
	// function in GtkWidget:measure implementations to compute the
	// other dimension when only one dimension is given.
	@(link_name = "gdk_paintable_compute_concrete_size")
	paintable_compute_concrete_size_c :: proc(paintable: ^Paintable, specified_width: c.double, specified_height: c.double, default_width: c.double, default_height: c.double, concrete_width: ^c.double, concrete_height: ^c.double) ---
	// Gets an immutable paintable for the current contents displayed by @paintable.
	//
	// This is useful when you want to retain the current state of an animation,
	// for example to take a screenshot of a running animation.
	//
	// If the @paintable is already immutable, it will return itself.
	// return transfer: full, nullable: false
	@(link_name = "gdk_paintable_get_current_image")
	paintable_get_current_image :: proc(paintable: ^Paintable) -> ^Paintable ---
	// Get flags for the paintable.
	//
	// This is oftentimes useful for optimizations.
	//
	// See [flags@Gdk.PaintableFlags] for the flags and what they mean.
	@(link_name = "gdk_paintable_get_flags")
	paintable_get_flags :: proc(paintable: ^Paintable) -> PaintableFlags ---
	// Gets the preferred aspect ratio the @paintable would like to be displayed at.
	//
	// The aspect ratio is the width divided by the height, so a value of 0.5
	// means that the @paintable prefers to be displayed twice as high as it
	// is wide. Consumers of this interface can use this to preserve aspect
	// ratio when displaying the paintable.
	//
	// This is a purely informational value and does not in any way limit the
	// values that may be passed to [method@Gdk.Paintable.snapshot].
	//
	// Usually when a @paintable returns nonzero values from
	// [method@Gdk.Paintable.get_intrinsic_width] and
	// [method@Gdk.Paintable.get_intrinsic_height] the aspect ratio
	// should conform to those values, though that is not required.
	//
	// If the @paintable does not have a preferred aspect ratio,
	// it returns 0. Negative values are never returned.
	@(link_name = "gdk_paintable_get_intrinsic_aspect_ratio")
	paintable_get_intrinsic_aspect_ratio :: proc(paintable: ^Paintable) -> c.double ---
	// Gets the preferred height the @paintable would like to be displayed at.
	//
	// Consumers of this interface can use this to reserve enough space to draw
	// the paintable.
	//
	// This is a purely informational value and does not in any way limit the
	// values that may be passed to [method@Gdk.Paintable.snapshot].
	//
	// If the @paintable does not have a preferred height, it returns 0.
	// Negative values are never returned.
	@(link_name = "gdk_paintable_get_intrinsic_height")
	paintable_get_intrinsic_height :: proc(paintable: ^Paintable) -> c.int ---
	// Gets the preferred width the @paintable would like to be displayed at.
	//
	// Consumers of this interface can use this to reserve enough space to draw
	// the paintable.
	//
	// This is a purely informational value and does not in any way limit the
	// values that may be passed to [method@Gdk.Paintable.snapshot].
	//
	// If the @paintable does not have a preferred width, it returns 0.
	// Negative values are never returned.
	@(link_name = "gdk_paintable_get_intrinsic_width")
	paintable_get_intrinsic_width :: proc(paintable: ^Paintable) -> c.int ---
	// Called by implementations of `GdkPaintable` to invalidate their contents.
	//
	// Unless the contents are invalidated, implementations must guarantee that
	// multiple calls of [method@Gdk.Paintable.snapshot] produce the same output.
	//
	// This function will emit the [signal@Gdk.Paintable::invalidate-contents]
	// signal.
	//
	// If a @paintable reports the %GDK_PAINTABLE_STATIC_CONTENTS flag,
	// it must not call this function.
	@(link_name = "gdk_paintable_invalidate_contents")
	paintable_invalidate_contents :: proc(paintable: ^Paintable) ---
	// Called by implementations of `GdkPaintable` to invalidate their size.
	//
	// As long as the size is not invalidated, @paintable must return the same
	// values for its intrinsic width, height and aspect ratio.
	//
	// This function will emit the [signal@Gdk.Paintable::invalidate-size]
	// signal.
	//
	// If a @paintable reports the %GDK_PAINTABLE_STATIC_SIZE flag,
	// it must not call this function.
	@(link_name = "gdk_paintable_invalidate_size")
	paintable_invalidate_size :: proc(paintable: ^Paintable) ---
	// Snapshots the given paintable with the given @width and @height.
	//
	// The paintable is drawn at the current (0,0) offset of the @snapshot.
	// If @width and @height are not larger than zero, this function will
	// do nothing.
	@(link_name = "gdk_paintable_snapshot")
	paintable_snapshot :: proc(paintable: ^Paintable, snapshot: ^Snapshot, width: c.double, height: c.double) ---
	@(link_name = "gdk_popup_get_type")
	popup_get_type :: proc() -> c.size_t ---
	// Returns whether this popup is set to hide on outside clicks.
	@(link_name = "gdk_popup_get_autohide")
	popup_get_autohide :: proc(popup: ^Popup) -> b32 ---
	// Returns the parent surface of a popup.
	// return transfer: none, nullable: true
	@(link_name = "gdk_popup_get_parent")
	popup_get_parent :: proc(popup: ^Popup) -> ^Surface ---
	// Obtains the position of the popup relative to its parent.
	@(link_name = "gdk_popup_get_position_x")
	popup_get_position_x :: proc(popup: ^Popup) -> c.int ---
	// Obtains the position of the popup relative to its parent.
	@(link_name = "gdk_popup_get_position_y")
	popup_get_position_y :: proc(popup: ^Popup) -> c.int ---
	// Gets the current popup rectangle anchor.
	//
	// The value returned may change after calling [method@Gdk.Popup.present],
	// or after the [signal@Gdk.Surface::layout] signal is emitted.
	@(link_name = "gdk_popup_get_rect_anchor")
	popup_get_rect_anchor :: proc(popup: ^Popup) -> Gravity ---
	// Gets the current popup surface anchor.
	//
	// The value returned may change after calling [method@Gdk.Popup.present],
	// or after the [signal@Gdk.Surface::layout] signal is emitted.
	@(link_name = "gdk_popup_get_surface_anchor")
	popup_get_surface_anchor :: proc(popup: ^Popup) -> Gravity ---
	// Present @popup after having processed the `GdkPopupLayout` rules.
	//
	// If the popup was previously not showing, it will be shown,
	// otherwise it will change position according to @layout.
	//
	// After calling this function, the result should be handled in response
	// to the [signal@Gdk.Surface::layout] signal being emitted. The resulting
	// popup position can be queried using [method@Gdk.Popup.get_position_x],
	// [method@Gdk.Popup.get_position_y], and the resulting size will be sent as
	// parameters in the layout signal. Use [method@Gdk.Popup.get_rect_anchor]
	// and [method@Gdk.Popup.get_surface_anchor] to get the resulting anchors.
	//
	// Presenting may fail, for example if the @popup is set to autohide
	// and is immediately hidden upon being presented. If presenting failed,
	// the [signal@Gdk.Surface::layout] signal will not me emitted.
	@(link_name = "gdk_popup_present")
	popup_present :: proc(popup: ^Popup, width: c.int, height: c.int, layout: ^PopupLayout) -> b32 ---
	@(link_name = "gdk_toplevel_get_type")
	toplevel_get_type :: proc() -> c.size_t ---
	// Begins an interactive move operation.
	//
	// You might use this function to implement draggable titlebars.
	@(link_name = "gdk_toplevel_begin_move")
	toplevel_begin_move :: proc(toplevel: ^Toplevel, device: ^Device, button: c.int, x: c.double, y: c.double, timestamp: u32) ---
	// Begins an interactive resize operation.
	//
	// You might use this function to implement a “window resize grip.”
	@(link_name = "gdk_toplevel_begin_resize")
	toplevel_begin_resize :: proc(toplevel: ^Toplevel, edge: SurfaceEdge, device: ^Device, button: c.int, x: c.double, y: c.double, timestamp: u32) ---
	// Sets keyboard focus to @surface.
	//
	// In most cases, [gtk_window_present_with_time()](../gtk4/method.Window.present_with_time.html)
	// should be used on a [GtkWindow](../gtk4/class.Window.html), rather than
	// calling this function.
	@(link_name = "gdk_toplevel_focus")
	toplevel_focus :: proc(toplevel: ^Toplevel, timestamp: u32) ---
	// The capabilities that are available for this toplevel.
	@(link_name = "gdk_toplevel_get_capabilities")
	toplevel_get_capabilities :: proc(toplevel: ^Toplevel) -> ToplevelCapabilities ---
	// Returns the gravity that is used when changing the toplevel
	// size programmatically.
	@(link_name = "gdk_toplevel_get_gravity")
	toplevel_get_gravity :: proc(toplevel: ^Toplevel) -> Gravity ---
	// Gets the bitwise or of the currently active surface state flags,
	// from the `GdkToplevelState` enumeration.
	@(link_name = "gdk_toplevel_get_state")
	toplevel_get_state :: proc(toplevel: ^Toplevel) -> ToplevelState ---
	// Requests that the @toplevel inhibit the system shortcuts.
	//
	// This is asking the desktop environment/windowing system to let all
	// keyboard events reach the surface, as long as it is focused, instead
	// of triggering system actions.
	//
	// If granted, the rerouting remains active until the default shortcuts
	// processing is restored with [method@Gdk.Toplevel.restore_system_shortcuts],
	// or the request is revoked by the desktop environment, windowing system
	// or the user.
	//
	// A typical use case for this API is remote desktop or virtual machine
	// viewers which need to inhibit the default system keyboard shortcuts
	// so that the remote session or virtual host gets those instead of the
	// local environment.
	//
	// The windowing system or desktop environment may ask the user to grant
	// or deny the request or even choose to ignore the request entirely.
	//
	// The caller can be notified whenever the request is granted or revoked
	// by listening to the [property@Gdk.Toplevel:shortcuts-inhibited] property.
	@(link_name = "gdk_toplevel_inhibit_system_shortcuts")
	toplevel_inhibit_system_shortcuts :: proc(toplevel: ^Toplevel, event: ^Event) ---
	// Asks to lower the @toplevel below other windows.
	//
	// The windowing system may choose to ignore the request.
	@(link_name = "gdk_toplevel_lower")
	toplevel_lower :: proc(toplevel: ^Toplevel) -> b32 ---
	// Asks to minimize the @toplevel.
	//
	// The windowing system may choose to ignore the request.
	@(link_name = "gdk_toplevel_minimize")
	toplevel_minimize :: proc(toplevel: ^Toplevel) -> b32 ---
	// Present @toplevel after having processed the `GdkToplevelLayout` rules.
	//
	// If the toplevel was previously not showing, it will be showed,
	// otherwise it will change layout according to @layout.
	//
	// GDK may emit the [signal@Gdk.Toplevel::compute-size] signal to let
	// the user of this toplevel compute the preferred size of the toplevel
	// surface.
	//
	// Presenting is asynchronous and the specified layout parameters are not
	// guaranteed to be respected.
	@(link_name = "gdk_toplevel_present")
	toplevel_present :: proc(toplevel: ^Toplevel, layout: ^ToplevelLayout) ---
	// Restore default system keyboard shortcuts which were previously
	// inhibited.
	//
	// This undoes the effect of [method@Gdk.Toplevel.inhibit_system_shortcuts].
	@(link_name = "gdk_toplevel_restore_system_shortcuts")
	toplevel_restore_system_shortcuts :: proc(toplevel: ^Toplevel) ---
	// Sets the toplevel to be decorated.
	//
	// Setting @decorated to %FALSE hints the desktop environment
	// that the surface has its own, client-side decorations and
	// does not need to have window decorations added.
	@(link_name = "gdk_toplevel_set_decorated")
	toplevel_set_decorated :: proc(toplevel: ^Toplevel, decorated: b32) ---
	// Sets the toplevel to be deletable.
	//
	// Setting @deletable to %TRUE hints the desktop environment
	// that it should offer the user a way to close the surface.
	@(link_name = "gdk_toplevel_set_deletable")
	toplevel_set_deletable :: proc(toplevel: ^Toplevel, deletable: b32) ---
	// Sets the gravity that is used when changing the toplevel
	// size programmatically.
	@(link_name = "gdk_toplevel_set_gravity")
	toplevel_set_gravity :: proc(toplevel: ^Toplevel, gravity: Gravity) ---
	// Sets a list of icons for the surface.
	//
	// One of these will be used to represent the surface in iconic form.
	// The icon may be shown in window lists or task bars. Which icon
	// size is shown depends on the window manager. The window manager
	// can scale the icon but setting several size icons can give better
	// image quality.
	//
	// Note that some platforms don't support surface icons.
	@(link_name = "gdk_toplevel_set_icon_list")
	toplevel_set_icon_list :: proc(toplevel: ^Toplevel, surfaces: ^glib.List) ---
	// Sets the toplevel to be modal.
	//
	// The application can use this hint to tell the
	// window manager that a certain surface has modal
	// behaviour. The window manager can use this information
	// to handle modal surfaces in a special way.
	//
	// You should only use this on surfaces for which you have
	// previously called [method@Gdk.Toplevel.set_transient_for].
	@(link_name = "gdk_toplevel_set_modal")
	toplevel_set_modal :: proc(toplevel: ^Toplevel, modal: b32) ---
	// Sets the startup notification ID.
	//
	// When using GTK, typically you should use
	// [gtk_window_set_startup_id()](../gtk4/method.Window.set_startup_id.html)
	// instead of this low-level function.
	@(link_name = "gdk_toplevel_set_startup_id")
	toplevel_set_startup_id :: proc(toplevel: ^Toplevel, startup_id: cstring) ---
	// Sets the title of a toplevel surface.
	//
	// The title maybe be displayed in the titlebar,
	// in lists of windows, etc.
	@(link_name = "gdk_toplevel_set_title")
	toplevel_set_title :: proc(toplevel: ^Toplevel, title: cstring) ---
	// Sets a transient-for parent.
	//
	// Indicates to the window manager that @surface is a transient
	// dialog associated with the application surface @parent. This
	// allows the window manager to do things like center @surface
	// on @parent and keep @surface above @parent.
	//
	// See [gtk_window_set_transient_for()](../gtk4/method.Window.set_transient_for.html)
	// if you’re using [GtkWindow](../gtk4/class.Window.html).
	@(link_name = "gdk_toplevel_set_transient_for")
	toplevel_set_transient_for :: proc(toplevel: ^Toplevel, parent: ^Surface) ---
	// Asks the windowing system to show the window menu.
	//
	// The window menu is the menu shown when right-clicking the titlebar
	// on traditional windows managed by the window manager. This is useful
	// for windows using client-side decorations, activating it with a
	// right-click on the window decorations.
	@(link_name = "gdk_toplevel_show_window_menu")
	toplevel_show_window_menu :: proc(toplevel: ^Toplevel, event: ^Event) -> b32 ---
	// Returns whether the desktop environment supports
	// tiled window states.
	@(link_name = "gdk_toplevel_supports_edge_constraints")
	toplevel_supports_edge_constraints :: proc(toplevel: ^Toplevel) -> b32 ---
	// Performs a title bar gesture.
	@(link_name = "gdk_toplevel_titlebar_gesture")
	toplevel_titlebar_gesture :: proc(toplevel: ^Toplevel, gesture: TitlebarGesture) -> b32 ---
}

content_deserialize_finish_err :: proc(
	result: ^gio.AsyncResult,
	value: ^gobject.Value,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := content_deserialize_finish_c(result, value, &err)
	return res, err
}
content_deserialize_finish :: proc {
	content_deserialize_finish_c,
	content_deserialize_finish_err,
}
content_serialize_finish_err :: proc(result: ^gio.AsyncResult) -> (b32, ^glib.Error) {
	err: ^glib.Error
	res := content_serialize_finish_c(result, &err)
	return res, err
}
content_serialize_finish :: proc {
	content_serialize_finish_c,
	content_serialize_finish_err,
}
events_get_angle_vals :: proc(event1: ^Event, event2: ^Event) -> (c.double, bool) {
	out_angle: c.double
	res := events_get_angle_c(event1, event2, &out_angle)
	return out_angle, bool(res)
}
events_get_angle :: proc {
	events_get_angle_c,
	events_get_angle_vals,
}
events_get_center_vals :: proc(event1: ^Event, event2: ^Event) -> (c.double, c.double, bool) {
	out_x: c.double
	out_y: c.double
	res := events_get_center_c(event1, event2, &out_x, &out_y)
	return out_x, out_y, bool(res)
}
events_get_center :: proc {
	events_get_center_c,
	events_get_center_vals,
}
events_get_distance_vals :: proc(event1: ^Event, event2: ^Event) -> (c.double, bool) {
	out_distance: c.double
	res := events_get_distance_c(event1, event2, &out_distance)
	return out_distance, bool(res)
}
events_get_distance :: proc {
	events_get_distance_c,
	events_get_distance_vals,
}
keyval_convert_case_vals :: proc(symbol: c.uint) -> (c.uint, c.uint) {
	out_lower: c.uint
	out_upper: c.uint
	keyval_convert_case_c(symbol, &out_lower, &out_upper)
	return out_lower, out_upper
}
keyval_convert_case :: proc {
	keyval_convert_case_c,
	keyval_convert_case_vals,
}
keyval_get_aliases_out_slice :: proc(keyval: c.uint) -> []c.uint {
	out_len: c.uint
	ptr := keyval_get_aliases_c(keyval, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
keyval_get_aliases :: proc {
	keyval_get_aliases_c,
	keyval_get_aliases_out_slice,
}
content_formats_new_strings :: proc(
	mime_types: []string,
	n_mime_types: c.uint,
	allocator := context.allocator,
) -> ^ContentFormats {
	_cv_0 := glib.cstrv(mime_types, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	return content_formats_new_c(_cv_0, n_mime_types)
}
content_formats_new_slice :: proc(mime_types: []cstring) -> ^ContentFormats {
	return content_formats_new_c(raw_data(mime_types), c.uint(len(mime_types)))
}
content_formats_new :: proc {
	content_formats_new_c,
	content_formats_new_strings,
	content_formats_new_slice,
}
content_formats_get_gtypes_out_slice :: proc(formats: ^ContentFormats) -> []c.size_t {
	out_len: c.size_t
	ptr := content_formats_get_gtypes_c(formats, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
content_formats_get_gtypes :: proc {
	content_formats_get_gtypes_c,
	content_formats_get_gtypes_out_slice,
}
content_formats_get_mime_types_out_slice :: proc(formats: ^ContentFormats) -> []cstring {
	out_len: c.size_t
	ptr := content_formats_get_mime_types_c(formats, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
content_formats_get_mime_types :: proc {
	content_formats_get_mime_types_c,
	content_formats_get_mime_types_out_slice,
}
dmabuf_formats_get_format_vals :: proc(formats: ^DmabufFormats, idx: c.size_t) -> (u32, u64) {
	out_fourcc: u32
	out_modifier: u64
	dmabuf_formats_get_format_c(formats, idx, &out_fourcc, &out_modifier)
	return out_fourcc, out_modifier
}
dmabuf_formats_get_format :: proc {
	dmabuf_formats_get_format_c,
	dmabuf_formats_get_format_vals,
}
file_list_new_from_array_slice :: proc(files: []^gio.File) -> ^FileList {
	return file_list_new_from_array_c(raw_data(files), c.size_t(len(files)))
}
file_list_new_from_array :: proc {
	file_list_new_from_array_c,
	file_list_new_from_array_slice,
}
popup_layout_get_offset_vals :: proc(layout: ^PopupLayout) -> (c.int, c.int) {
	out_dx: c.int
	out_dy: c.int
	popup_layout_get_offset_c(layout, &out_dx, &out_dy)
	return out_dx, out_dy
}
popup_layout_get_offset :: proc {
	popup_layout_get_offset_c,
	popup_layout_get_offset_vals,
}
popup_layout_get_shadow_width_vals :: proc(layout: ^PopupLayout) -> (c.int, c.int, c.int, c.int) {
	out_left: c.int
	out_right: c.int
	out_top: c.int
	out_bottom: c.int
	popup_layout_get_shadow_width_c(layout, &out_left, &out_right, &out_top, &out_bottom)
	return out_left, out_right, out_top, out_bottom
}
popup_layout_get_shadow_width :: proc {
	popup_layout_get_shadow_width_c,
	popup_layout_get_shadow_width_vals,
}
rectangle_intersect_vals :: proc(src1: ^Rectangle, src2: ^Rectangle) -> (Rectangle, bool) {
	out_dest: Rectangle
	res := rectangle_intersect_c(src1, src2, &out_dest)
	return out_dest, bool(res)
}
rectangle_intersect :: proc {
	rectangle_intersect_c,
	rectangle_intersect_vals,
}
rectangle_union_vals :: proc(src1: ^Rectangle, src2: ^Rectangle) -> Rectangle {
	out_dest: Rectangle
	rectangle_union_c(src1, src2, &out_dest)
	return out_dest
}
rectangle_union :: proc {
	rectangle_union_c,
	rectangle_union_vals,
}
texture_downloader_download_bytes_vals :: proc(
	self: ^TextureDownloader,
) -> (
	^glib.Bytes,
	c.size_t,
) {
	out_out_stride: c.size_t
	res := texture_downloader_download_bytes_c(self, &out_out_stride)
	return res, out_out_stride
}
texture_downloader_download_bytes :: proc {
	texture_downloader_download_bytes_c,
	texture_downloader_download_bytes_vals,
}
toplevel_layout_get_fullscreen_vals :: proc(layout: ^ToplevelLayout) -> (b32, bool) {
	out_fullscreen: b32
	res := toplevel_layout_get_fullscreen_c(layout, &out_fullscreen)
	return out_fullscreen, bool(res)
}
toplevel_layout_get_fullscreen :: proc {
	toplevel_layout_get_fullscreen_c,
	toplevel_layout_get_fullscreen_vals,
}
toplevel_layout_get_maximized_vals :: proc(layout: ^ToplevelLayout) -> (b32, bool) {
	out_maximized: b32
	res := toplevel_layout_get_maximized_c(layout, &out_maximized)
	return out_maximized, bool(res)
}
toplevel_layout_get_maximized :: proc {
	toplevel_layout_get_maximized_c,
	toplevel_layout_get_maximized_vals,
}
toplevel_size_get_bounds_vals :: proc(size: ^ToplevelSize) -> (c.int, c.int) {
	out_bounds_width: c.int
	out_bounds_height: c.int
	toplevel_size_get_bounds_c(size, &out_bounds_width, &out_bounds_height)
	return out_bounds_width, out_bounds_height
}
toplevel_size_get_bounds :: proc {
	toplevel_size_get_bounds_c,
	toplevel_size_get_bounds_vals,
}
cicp_params_build_color_state_err :: proc(self: ^CicpParams) -> (^ColorState, ^glib.Error) {
	err: ^glib.Error
	res := cicp_params_build_color_state_c(self, &err)
	return res, err
}
cicp_params_build_color_state :: proc {
	cicp_params_build_color_state_c,
	cicp_params_build_color_state_err,
}
clipboard_read_async_strings :: proc(
	clipboard: ^Clipboard,
	mime_types: []string,
	io_priority: c.int,
	cancellable: ^gio.Cancellable,
	callback: gio.AsyncReadyCallback,
	user_data: rawptr,
	allocator := context.allocator,
) {
	_cv_0 := glib.cstrv(mime_types, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	clipboard_read_async_c(clipboard, _cv_0, io_priority, cancellable, callback, user_data)
}
clipboard_read_async :: proc {
	clipboard_read_async_c,
	clipboard_read_async_strings,
}
clipboard_read_finish_err :: proc(
	clipboard: ^Clipboard,
	result: ^gio.AsyncResult,
	out_mime_type: ^cstring,
) -> (
	^gio.InputStream,
	^glib.Error,
) {
	err: ^glib.Error
	res := clipboard_read_finish_c(clipboard, result, out_mime_type, &err)
	return res, err
}
clipboard_read_finish :: proc {
	clipboard_read_finish_c,
	clipboard_read_finish_err,
}
clipboard_read_text_finish_err :: proc(
	clipboard: ^Clipboard,
	result: ^gio.AsyncResult,
) -> (
	cstring,
	^glib.Error,
) {
	err: ^glib.Error
	res := clipboard_read_text_finish_c(clipboard, result, &err)
	return res, err
}
clipboard_read_text_finish :: proc {
	clipboard_read_text_finish_c,
	clipboard_read_text_finish_err,
}
clipboard_read_texture_finish_err :: proc(
	clipboard: ^Clipboard,
	result: ^gio.AsyncResult,
) -> (
	^Texture,
	^glib.Error,
) {
	err: ^glib.Error
	res := clipboard_read_texture_finish_c(clipboard, result, &err)
	return res, err
}
clipboard_read_texture_finish :: proc {
	clipboard_read_texture_finish_c,
	clipboard_read_texture_finish_err,
}
clipboard_read_value_finish_err :: proc(
	clipboard: ^Clipboard,
	result: ^gio.AsyncResult,
) -> (
	^gobject.Value,
	^glib.Error,
) {
	err: ^glib.Error
	res := clipboard_read_value_finish_c(clipboard, result, &err)
	return res, err
}
clipboard_read_value_finish :: proc {
	clipboard_read_value_finish_c,
	clipboard_read_value_finish_err,
}
clipboard_store_finish_err :: proc(
	clipboard: ^Clipboard,
	result: ^gio.AsyncResult,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := clipboard_store_finish_c(clipboard, result, &err)
	return res, err
}
clipboard_store_finish :: proc {
	clipboard_store_finish_c,
	clipboard_store_finish_err,
}
content_provider_new_union_slice :: proc(providers: []^ContentProvider) -> ^ContentProvider {
	return content_provider_new_union_c(raw_data(providers), c.size_t(len(providers)))
}
content_provider_new_union :: proc {
	content_provider_new_union_c,
	content_provider_new_union_slice,
}
content_provider_get_value_err :: proc(
	provider: ^ContentProvider,
	value: ^gobject.Value,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := content_provider_get_value_c(provider, value, &err)
	return res, err
}
content_provider_get_value :: proc {
	content_provider_get_value_c,
	content_provider_get_value_err,
}
content_provider_write_mime_type_finish_err :: proc(
	provider: ^ContentProvider,
	result: ^gio.AsyncResult,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := content_provider_write_mime_type_finish_c(provider, result, &err)
	return res, err
}
content_provider_write_mime_type_finish :: proc {
	content_provider_write_mime_type_finish_c,
	content_provider_write_mime_type_finish_err,
}
device_get_surface_at_position_vals :: proc(device: ^Device) -> (^Surface, c.double, c.double) {
	out_win_x: c.double
	out_win_y: c.double
	res := device_get_surface_at_position_c(device, &out_win_x, &out_win_y)
	return res, out_win_x, out_win_y
}
device_get_surface_at_position :: proc {
	device_get_surface_at_position_c,
	device_get_surface_at_position_vals,
}
display_create_gl_context_err :: proc(self: ^Display) -> (^GLContext, ^glib.Error) {
	err: ^glib.Error
	res := display_create_gl_context_c(self, &err)
	return res, err
}
display_create_gl_context :: proc {
	display_create_gl_context_c,
	display_create_gl_context_err,
}
display_prepare_gl_err :: proc(self: ^Display) -> (b32, ^glib.Error) {
	err: ^glib.Error
	res := display_prepare_gl_c(self, &err)
	return res, err
}
display_prepare_gl :: proc {
	display_prepare_gl_c,
	display_prepare_gl_err,
}
display_translate_key_vals :: proc(
	display: ^Display,
	keycode: c.uint,
	state: ModifierType,
	group: c.int,
) -> (
	c.uint,
	c.int,
	c.int,
	ModifierType,
	bool,
) {
	out_keyval: c.uint
	out_effective_group: c.int
	out_level: c.int
	out_consumed: ModifierType
	res := display_translate_key_c(
		display,
		keycode,
		state,
		group,
		&out_keyval,
		&out_effective_group,
		&out_level,
		&out_consumed,
	)
	return out_keyval, out_effective_group, out_level, out_consumed, bool(res)
}
display_translate_key :: proc {
	display_translate_key_c,
	display_translate_key_vals,
}
dmabuf_texture_builder_build_err :: proc(
	self: ^DmabufTextureBuilder,
	destroy: glib.DestroyNotify,
	data: rawptr,
) -> (
	^Texture,
	^glib.Error,
) {
	err: ^glib.Error
	res := dmabuf_texture_builder_build_c(self, destroy, data, &err)
	return res, err
}
dmabuf_texture_builder_build :: proc {
	dmabuf_texture_builder_build_c,
	dmabuf_texture_builder_build_err,
}
drop_read_async_strings :: proc(
	self: ^Drop,
	mime_types: []string,
	io_priority: c.int,
	cancellable: ^gio.Cancellable,
	callback: gio.AsyncReadyCallback,
	user_data: rawptr,
	allocator := context.allocator,
) {
	_cv_0 := glib.cstrv(mime_types, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	drop_read_async_c(self, _cv_0, io_priority, cancellable, callback, user_data)
}
drop_read_async :: proc {
	drop_read_async_c,
	drop_read_async_strings,
}
drop_read_finish_err :: proc(
	self: ^Drop,
	result: ^gio.AsyncResult,
	out_mime_type: ^cstring,
) -> (
	^gio.InputStream,
	^glib.Error,
) {
	err: ^glib.Error
	res := drop_read_finish_c(self, result, out_mime_type, &err)
	return res, err
}
drop_read_finish :: proc {
	drop_read_finish_c,
	drop_read_finish_err,
}
drop_read_value_finish_err :: proc(
	self: ^Drop,
	result: ^gio.AsyncResult,
) -> (
	^gobject.Value,
	^glib.Error,
) {
	err: ^glib.Error
	res := drop_read_value_finish_c(self, result, &err)
	return res, err
}
drop_read_value_finish :: proc {
	drop_read_value_finish_c,
	drop_read_value_finish_err,
}
event_get_axis_vals :: proc(event: ^Event, axis_use: AxisUse) -> (c.double, bool) {
	out_value: c.double
	res := event_get_axis_c(event, axis_use, &out_value)
	return out_value, bool(res)
}
event_get_axis :: proc {
	event_get_axis_c,
	event_get_axis_vals,
}
event_get_history_out_slice :: proc(event: ^Event) -> []TimeCoord {
	out_len: c.uint
	ptr := event_get_history_c(event, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
event_get_history :: proc {
	event_get_history_c,
	event_get_history_out_slice,
}
event_get_position_vals :: proc(event: ^Event) -> (c.double, c.double, bool) {
	out_x: c.double
	out_y: c.double
	res := event_get_position_c(event, &out_x, &out_y)
	return out_x, out_y, bool(res)
}
event_get_position :: proc {
	event_get_position_c,
	event_get_position_vals,
}
frame_clock_get_refresh_info_vals :: proc(frame_clock: ^FrameClock, base_time: i64) -> (i64, i64) {
	out_refresh_interval_return: i64
	out_presentation_time_return: i64
	frame_clock_get_refresh_info_c(
		frame_clock,
		base_time,
		&out_refresh_interval_return,
		&out_presentation_time_return,
	)
	return out_refresh_interval_return, out_presentation_time_return
}
frame_clock_get_refresh_info :: proc {
	frame_clock_get_refresh_info_c,
	frame_clock_get_refresh_info_vals,
}
gl_context_get_required_version_vals :: proc(context_: ^GLContext) -> (c.int, c.int) {
	out_major: c.int
	out_minor: c.int
	gl_context_get_required_version_c(context_, &out_major, &out_minor)
	return out_major, out_minor
}
gl_context_get_required_version :: proc {
	gl_context_get_required_version_c,
	gl_context_get_required_version_vals,
}
gl_context_get_version_vals :: proc(context_: ^GLContext) -> (c.int, c.int) {
	out_major: c.int
	out_minor: c.int
	gl_context_get_version_c(context_, &out_major, &out_minor)
	return out_major, out_minor
}
gl_context_get_version :: proc {
	gl_context_get_version_c,
	gl_context_get_version_vals,
}
gl_context_realize_err :: proc(context_: ^GLContext) -> (b32, ^glib.Error) {
	err: ^glib.Error
	res := gl_context_realize_c(context_, &err)
	return res, err
}
gl_context_realize :: proc {
	gl_context_realize_c,
	gl_context_realize_err,
}
key_event_get_match_vals :: proc(event: ^KeyEvent) -> (c.uint, ModifierType, bool) {
	out_keyval: c.uint
	out_modifiers: ModifierType
	res := key_event_get_match_c(event, &out_keyval, &out_modifiers)
	return out_keyval, out_modifiers, bool(res)
}
key_event_get_match :: proc {
	key_event_get_match_c,
	key_event_get_match_vals,
}
monitor_get_geometry_vals :: proc(monitor: ^Monitor) -> Rectangle {
	out_geometry: Rectangle
	monitor_get_geometry_c(monitor, &out_geometry)
	return out_geometry
}
monitor_get_geometry :: proc {
	monitor_get_geometry_c,
	monitor_get_geometry_vals,
}
pad_event_get_axis_value_vals :: proc(event: ^PadEvent) -> (c.uint, c.double) {
	out_index: c.uint
	out_value: c.double
	pad_event_get_axis_value_c(event, &out_index, &out_value)
	return out_index, out_value
}
pad_event_get_axis_value :: proc {
	pad_event_get_axis_value_c,
	pad_event_get_axis_value_vals,
}
pad_event_get_group_mode_vals :: proc(event: ^PadEvent) -> (c.uint, c.uint) {
	out_group: c.uint
	out_mode: c.uint
	pad_event_get_group_mode_c(event, &out_group, &out_mode)
	return out_group, out_mode
}
pad_event_get_group_mode :: proc {
	pad_event_get_group_mode_c,
	pad_event_get_group_mode_vals,
}
scroll_event_get_deltas_vals :: proc(event: ^ScrollEvent) -> (c.double, c.double) {
	out_delta_x: c.double
	out_delta_y: c.double
	scroll_event_get_deltas_c(event, &out_delta_x, &out_delta_y)
	return out_delta_x, out_delta_y
}
scroll_event_get_deltas :: proc {
	scroll_event_get_deltas_c,
	scroll_event_get_deltas_vals,
}
surface_create_gl_context_err :: proc(surface: ^Surface) -> (^GLContext, ^glib.Error) {
	err: ^glib.Error
	res := surface_create_gl_context_c(surface, &err)
	return res, err
}
surface_create_gl_context :: proc {
	surface_create_gl_context_c,
	surface_create_gl_context_err,
}
surface_create_vulkan_context_err :: proc(surface: ^Surface) -> (^VulkanContext, ^glib.Error) {
	err: ^glib.Error
	res := surface_create_vulkan_context_c(surface, &err)
	return res, err
}
surface_create_vulkan_context :: proc {
	surface_create_vulkan_context_c,
	surface_create_vulkan_context_err,
}
surface_get_device_position_vals :: proc(
	surface: ^Surface,
	device: ^Device,
) -> (
	c.double,
	c.double,
	ModifierType,
	bool,
) {
	out_x: c.double
	out_y: c.double
	out_mask: ModifierType
	res := surface_get_device_position_c(surface, device, &out_x, &out_y, &out_mask)
	return out_x, out_y, out_mask, bool(res)
}
surface_get_device_position :: proc {
	surface_get_device_position_c,
	surface_get_device_position_vals,
}
texture_new_from_bytes_err :: proc(bytes: ^glib.Bytes) -> (^Texture, ^glib.Error) {
	err: ^glib.Error
	res := texture_new_from_bytes_c(bytes, &err)
	return res, err
}
texture_new_from_bytes :: proc {
	texture_new_from_bytes_c,
	texture_new_from_bytes_err,
}
texture_new_from_file_err :: proc(file: ^gio.File) -> (^Texture, ^glib.Error) {
	err: ^glib.Error
	res := texture_new_from_file_c(file, &err)
	return res, err
}
texture_new_from_file :: proc {
	texture_new_from_file_c,
	texture_new_from_file_err,
}
texture_new_from_filename_err :: proc(path: cstring) -> (^Texture, ^glib.Error) {
	err: ^glib.Error
	res := texture_new_from_filename_c(path, &err)
	return res, err
}
texture_new_from_filename :: proc {
	texture_new_from_filename_c,
	texture_new_from_filename_err,
}
touchpad_event_get_deltas_vals :: proc(event: ^TouchpadEvent) -> (c.double, c.double) {
	out_dx: c.double
	out_dy: c.double
	touchpad_event_get_deltas_c(event, &out_dx, &out_dy)
	return out_dx, out_dy
}
touchpad_event_get_deltas :: proc {
	touchpad_event_get_deltas_c,
	touchpad_event_get_deltas_vals,
}
paintable_compute_concrete_size_vals :: proc(
	paintable: ^Paintable,
	specified_width: c.double,
	specified_height: c.double,
	default_width: c.double,
	default_height: c.double,
) -> (
	c.double,
	c.double,
) {
	out_concrete_width: c.double
	out_concrete_height: c.double
	paintable_compute_concrete_size_c(
		paintable,
		specified_width,
		specified_height,
		default_width,
		default_height,
		&out_concrete_width,
		&out_concrete_height,
	)
	return out_concrete_width, out_concrete_height
}
paintable_compute_concrete_size :: proc {
	paintable_compute_concrete_size_c,
	paintable_compute_concrete_size_vals,
}

SIGNAL_CLIPBOARD_CHANGED :: "changed"
ClipboardChangedCallback :: #type proc "c" (self: ^Clipboard, user_data: rawptr)
clipboard_on_changed :: #force_inline proc "c" (
	instance: ^Clipboard,
	c_handler: ClipboardChangedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_CLIPBOARD_CHANGED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_CONTENTPROVIDER_CONTENT_CHANGED :: "content-changed"
ContentProviderContentChangedCallback :: #type proc "c" (self: ^ContentProvider, user_data: rawptr)
content_provider_on_content_changed :: #force_inline proc "c" (
	instance: ^ContentProvider,
	c_handler: ContentProviderContentChangedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_CONTENTPROVIDER_CONTENT_CHANGED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DEVICE_CHANGED :: "changed"
DeviceChangedCallback :: #type proc "c" (self: ^Device, user_data: rawptr)
device_on_changed :: #force_inline proc "c" (
	instance: ^Device,
	c_handler: DeviceChangedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DEVICE_CHANGED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DEVICE_TOOL_CHANGED :: "tool-changed"
DeviceToolChangedCallback :: #type proc "c" (self: ^Device, tool: ^DeviceTool, user_data: rawptr)
device_on_tool_changed :: #force_inline proc "c" (
	instance: ^Device,
	c_handler: DeviceToolChangedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DEVICE_TOOL_CHANGED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DISPLAY_CLOSED :: "closed"
DisplayClosedCallback :: #type proc "c" (self: ^Display, is_error: b32, user_data: rawptr)
display_on_closed :: #force_inline proc "c" (
	instance: ^Display,
	c_handler: DisplayClosedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DISPLAY_CLOSED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DISPLAY_OPENED :: "opened"
DisplayOpenedCallback :: #type proc "c" (self: ^Display, user_data: rawptr)
display_on_opened :: #force_inline proc "c" (
	instance: ^Display,
	c_handler: DisplayOpenedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DISPLAY_OPENED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DISPLAY_SEAT_ADDED :: "seat-added"
DisplaySeatAddedCallback :: #type proc "c" (self: ^Display, seat: ^Seat, user_data: rawptr)
display_on_seat_added :: #force_inline proc "c" (
	instance: ^Display,
	c_handler: DisplaySeatAddedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DISPLAY_SEAT_ADDED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DISPLAY_SEAT_REMOVED :: "seat-removed"
DisplaySeatRemovedCallback :: #type proc "c" (self: ^Display, seat: ^Seat, user_data: rawptr)
display_on_seat_removed :: #force_inline proc "c" (
	instance: ^Display,
	c_handler: DisplaySeatRemovedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DISPLAY_SEAT_REMOVED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DISPLAY_SETTING_CHANGED :: "setting-changed"
DisplaySettingChangedCallback :: #type proc "c" (
	self: ^Display,
	setting: cstring,
	user_data: rawptr,
)
display_on_setting_changed :: #force_inline proc "c" (
	instance: ^Display,
	c_handler: DisplaySettingChangedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DISPLAY_SETTING_CHANGED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DISPLAYMANAGER_DISPLAY_OPENED :: "display-opened"
DisplayManagerDisplayOpenedCallback :: #type proc "c" (
	self: ^DisplayManager,
	display: ^Display,
	user_data: rawptr,
)
display_manager_on_display_opened :: #force_inline proc "c" (
	instance: ^DisplayManager,
	c_handler: DisplayManagerDisplayOpenedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DISPLAYMANAGER_DISPLAY_OPENED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DRAG_CANCEL :: "cancel"
DragCancelCallback :: #type proc "c" (self: ^Drag, reason: DragCancelReason, user_data: rawptr)
drag_on_cancel :: #force_inline proc "c" (
	instance: ^Drag,
	c_handler: DragCancelCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DRAG_CANCEL,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DRAG_DND_FINISHED :: "dnd-finished"
DragDndFinishedCallback :: #type proc "c" (self: ^Drag, user_data: rawptr)
drag_on_dnd_finished :: #force_inline proc "c" (
	instance: ^Drag,
	c_handler: DragDndFinishedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DRAG_DND_FINISHED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DRAG_DROP_PERFORMED :: "drop-performed"
DragDropPerformedCallback :: #type proc "c" (self: ^Drag, user_data: rawptr)
drag_on_drop_performed :: #force_inline proc "c" (
	instance: ^Drag,
	c_handler: DragDropPerformedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DRAG_DROP_PERFORMED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_FRAMECLOCK_AFTER_PAINT :: "after-paint"
FrameClockAfterPaintCallback :: #type proc "c" (self: ^FrameClock, user_data: rawptr)
frame_clock_on_after_paint :: #force_inline proc "c" (
	instance: ^FrameClock,
	c_handler: FrameClockAfterPaintCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_FRAMECLOCK_AFTER_PAINT,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_FRAMECLOCK_BEFORE_PAINT :: "before-paint"
FrameClockBeforePaintCallback :: #type proc "c" (self: ^FrameClock, user_data: rawptr)
frame_clock_on_before_paint :: #force_inline proc "c" (
	instance: ^FrameClock,
	c_handler: FrameClockBeforePaintCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_FRAMECLOCK_BEFORE_PAINT,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_FRAMECLOCK_FLUSH_EVENTS :: "flush-events"
FrameClockFlushEventsCallback :: #type proc "c" (self: ^FrameClock, user_data: rawptr)
frame_clock_on_flush_events :: #force_inline proc "c" (
	instance: ^FrameClock,
	c_handler: FrameClockFlushEventsCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_FRAMECLOCK_FLUSH_EVENTS,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_FRAMECLOCK_LAYOUT :: "layout"
FrameClockLayoutCallback :: #type proc "c" (self: ^FrameClock, user_data: rawptr)
frame_clock_on_layout :: #force_inline proc "c" (
	instance: ^FrameClock,
	c_handler: FrameClockLayoutCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_FRAMECLOCK_LAYOUT,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_FRAMECLOCK_PAINT :: "paint"
FrameClockPaintCallback :: #type proc "c" (self: ^FrameClock, user_data: rawptr)
frame_clock_on_paint :: #force_inline proc "c" (
	instance: ^FrameClock,
	c_handler: FrameClockPaintCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_FRAMECLOCK_PAINT,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_FRAMECLOCK_RESUME_EVENTS :: "resume-events"
FrameClockResumeEventsCallback :: #type proc "c" (self: ^FrameClock, user_data: rawptr)
frame_clock_on_resume_events :: #force_inline proc "c" (
	instance: ^FrameClock,
	c_handler: FrameClockResumeEventsCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_FRAMECLOCK_RESUME_EVENTS,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_FRAMECLOCK_UPDATE :: "update"
FrameClockUpdateCallback :: #type proc "c" (self: ^FrameClock, user_data: rawptr)
frame_clock_on_update :: #force_inline proc "c" (
	instance: ^FrameClock,
	c_handler: FrameClockUpdateCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_FRAMECLOCK_UPDATE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_MONITOR_INVALIDATE :: "invalidate"
MonitorInvalidateCallback :: #type proc "c" (self: ^Monitor, user_data: rawptr)
monitor_on_invalidate :: #force_inline proc "c" (
	instance: ^Monitor,
	c_handler: MonitorInvalidateCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_MONITOR_INVALIDATE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SEAT_DEVICE_ADDED :: "device-added"
SeatDeviceAddedCallback :: #type proc "c" (self: ^Seat, device: ^Device, user_data: rawptr)
seat_on_device_added :: #force_inline proc "c" (
	instance: ^Seat,
	c_handler: SeatDeviceAddedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SEAT_DEVICE_ADDED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SEAT_DEVICE_REMOVED :: "device-removed"
SeatDeviceRemovedCallback :: #type proc "c" (self: ^Seat, device: ^Device, user_data: rawptr)
seat_on_device_removed :: #force_inline proc "c" (
	instance: ^Seat,
	c_handler: SeatDeviceRemovedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SEAT_DEVICE_REMOVED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SEAT_TOOL_ADDED :: "tool-added"
SeatToolAddedCallback :: #type proc "c" (self: ^Seat, tool: ^DeviceTool, user_data: rawptr)
seat_on_tool_added :: #force_inline proc "c" (
	instance: ^Seat,
	c_handler: SeatToolAddedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SEAT_TOOL_ADDED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SEAT_TOOL_REMOVED :: "tool-removed"
SeatToolRemovedCallback :: #type proc "c" (self: ^Seat, tool: ^DeviceTool, user_data: rawptr)
seat_on_tool_removed :: #force_inline proc "c" (
	instance: ^Seat,
	c_handler: SeatToolRemovedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SEAT_TOOL_REMOVED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SURFACE_ENTER_MONITOR :: "enter-monitor"
SurfaceEnterMonitorCallback :: #type proc "c" (
	self: ^Surface,
	monitor: ^Monitor,
	user_data: rawptr,
)
surface_on_enter_monitor :: #force_inline proc "c" (
	instance: ^Surface,
	c_handler: SurfaceEnterMonitorCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SURFACE_ENTER_MONITOR,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SURFACE_EVENT :: "event"
SurfaceEventCallback :: #type proc "c" (self: ^Surface, event: ^Event, user_data: rawptr) -> b32
surface_on_event :: #force_inline proc "c" (
	instance: ^Surface,
	c_handler: SurfaceEventCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SURFACE_EVENT,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SURFACE_LAYOUT :: "layout"
SurfaceLayoutCallback :: #type proc "c" (
	self: ^Surface,
	width: c.int,
	height: c.int,
	user_data: rawptr,
)
surface_on_layout :: #force_inline proc "c" (
	instance: ^Surface,
	c_handler: SurfaceLayoutCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SURFACE_LAYOUT,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SURFACE_LEAVE_MONITOR :: "leave-monitor"
SurfaceLeaveMonitorCallback :: #type proc "c" (
	self: ^Surface,
	monitor: ^Monitor,
	user_data: rawptr,
)
surface_on_leave_monitor :: #force_inline proc "c" (
	instance: ^Surface,
	c_handler: SurfaceLeaveMonitorCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SURFACE_LEAVE_MONITOR,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SURFACE_RENDER :: "render"
SurfaceRenderCallback :: #type proc "c" (
	self: ^Surface,
	region: ^cairo.Region,
	user_data: rawptr,
) -> b32
surface_on_render :: #force_inline proc "c" (
	instance: ^Surface,
	c_handler: SurfaceRenderCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SURFACE_RENDER,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_VULKANCONTEXT_IMAGES_UPDATED :: "images-updated"
VulkanContextImagesUpdatedCallback :: #type proc "c" (self: ^VulkanContext, user_data: rawptr)
vulkan_context_on_images_updated :: #force_inline proc "c" (
	instance: ^VulkanContext,
	c_handler: VulkanContextImagesUpdatedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_VULKANCONTEXT_IMAGES_UPDATED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DRAGSURFACE_COMPUTE_SIZE :: "compute-size"
DragSurfaceComputeSizeCallback :: #type proc "c" (
	self: ^DragSurface,
	size: ^DragSurfaceSize,
	user_data: rawptr,
)
drag_surface_on_compute_size :: #force_inline proc "c" (
	instance: ^DragSurface,
	c_handler: DragSurfaceComputeSizeCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DRAGSURFACE_COMPUTE_SIZE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_PAINTABLE_INVALIDATE_CONTENTS :: "invalidate-contents"
PaintableInvalidateContentsCallback :: #type proc "c" (self: ^Paintable, user_data: rawptr)
paintable_on_invalidate_contents :: #force_inline proc "c" (
	instance: ^Paintable,
	c_handler: PaintableInvalidateContentsCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_PAINTABLE_INVALIDATE_CONTENTS,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_PAINTABLE_INVALIDATE_SIZE :: "invalidate-size"
PaintableInvalidateSizeCallback :: #type proc "c" (self: ^Paintable, user_data: rawptr)
paintable_on_invalidate_size :: #force_inline proc "c" (
	instance: ^Paintable,
	c_handler: PaintableInvalidateSizeCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_PAINTABLE_INVALIDATE_SIZE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TOPLEVEL_COMPUTE_SIZE :: "compute-size"
ToplevelComputeSizeCallback :: #type proc "c" (
	self: ^Toplevel,
	size: ^ToplevelSize,
	user_data: rawptr,
)
toplevel_on_compute_size :: #force_inline proc "c" (
	instance: ^Toplevel,
	c_handler: ToplevelComputeSizeCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TOPLEVEL_COMPUTE_SIZE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
PROP_APPLAUNCHCONTEXT_DISPLAY :: "display"
PROP_CICPPARAMS_COLOR_PRIMARIES :: "color-primaries"
PROP_CICPPARAMS_MATRIX_COEFFICIENTS :: "matrix-coefficients"
PROP_CICPPARAMS_RANGE :: "range"
PROP_CICPPARAMS_TRANSFER_FUNCTION :: "transfer-function"
PROP_CLIPBOARD_CONTENT :: "content"
PROP_CLIPBOARD_DISPLAY :: "display"
PROP_CLIPBOARD_FORMATS :: "formats"
PROP_CLIPBOARD_LOCAL :: "local"
PROP_CONTENTPROVIDER_FORMATS :: "formats"
PROP_CONTENTPROVIDER_STORABLE_FORMATS :: "storable-formats"
PROP_CURSOR_FALLBACK :: "fallback"
PROP_CURSOR_HOTSPOT_X :: "hotspot-x"
PROP_CURSOR_HOTSPOT_Y :: "hotspot-y"
PROP_CURSOR_NAME :: "name"
PROP_CURSOR_TEXTURE :: "texture"
PROP_DEVICE_ACTIVE_LAYOUT_INDEX :: "active-layout-index"
PROP_DEVICE_CAPS_LOCK_STATE :: "caps-lock-state"
PROP_DEVICE_DIRECTION :: "direction"
PROP_DEVICE_DISPLAY :: "display"
PROP_DEVICE_HAS_BIDI_LAYOUTS :: "has-bidi-layouts"
PROP_DEVICE_HAS_CURSOR :: "has-cursor"
PROP_DEVICE_LAYOUT_NAMES :: "layout-names"
PROP_DEVICE_MODIFIER_STATE :: "modifier-state"
PROP_DEVICE_N_AXES :: "n-axes"
PROP_DEVICE_NAME :: "name"
PROP_DEVICE_NUM_LOCK_STATE :: "num-lock-state"
PROP_DEVICE_NUM_TOUCHES :: "num-touches"
PROP_DEVICE_PRODUCT_ID :: "product-id"
PROP_DEVICE_SCROLL_LOCK_STATE :: "scroll-lock-state"
PROP_DEVICE_SEAT :: "seat"
PROP_DEVICE_SOURCE :: "source"
PROP_DEVICE_TOOL :: "tool"
PROP_DEVICE_VENDOR_ID :: "vendor-id"
PROP_DEVICETOOL_AXES :: "axes"
PROP_DEVICETOOL_HARDWARE_ID :: "hardware-id"
PROP_DEVICETOOL_SERIAL :: "serial"
PROP_DEVICETOOL_TOOL_TYPE :: "tool-type"
PROP_DISPLAY_COMPOSITED :: "composited"
PROP_DISPLAY_DMABUF_FORMATS :: "dmabuf-formats"
PROP_DISPLAY_INPUT_SHAPES :: "input-shapes"
PROP_DISPLAY_RGBA :: "rgba"
PROP_DISPLAY_SHADOW_WIDTH :: "shadow-width"
PROP_DISPLAYMANAGER_DEFAULT_DISPLAY :: "default-display"
PROP_DMABUFTEXTUREBUILDER_COLOR_STATE :: "color-state"
PROP_DMABUFTEXTUREBUILDER_DISPLAY :: "display"
PROP_DMABUFTEXTUREBUILDER_FOURCC :: "fourcc"
PROP_DMABUFTEXTUREBUILDER_HEIGHT :: "height"
PROP_DMABUFTEXTUREBUILDER_MODIFIER :: "modifier"
PROP_DMABUFTEXTUREBUILDER_N_PLANES :: "n-planes"
PROP_DMABUFTEXTUREBUILDER_PREMULTIPLIED :: "premultiplied"
PROP_DMABUFTEXTUREBUILDER_UPDATE_REGION :: "update-region"
PROP_DMABUFTEXTUREBUILDER_UPDATE_TEXTURE :: "update-texture"
PROP_DMABUFTEXTUREBUILDER_WIDTH :: "width"
PROP_DRAG_ACTIONS :: "actions"
PROP_DRAG_CONTENT :: "content"
PROP_DRAG_DEVICE :: "device"
PROP_DRAG_DISPLAY :: "display"
PROP_DRAG_FORMATS :: "formats"
PROP_DRAG_SELECTED_ACTION :: "selected-action"
PROP_DRAG_SURFACE :: "surface"
PROP_DRAWCONTEXT_DISPLAY :: "display"
PROP_DRAWCONTEXT_SURFACE :: "surface"
PROP_DROP_ACTIONS :: "actions"
PROP_DROP_DEVICE :: "device"
PROP_DROP_DISPLAY :: "display"
PROP_DROP_DRAG :: "drag"
PROP_DROP_FORMATS :: "formats"
PROP_DROP_SURFACE :: "surface"
PROP_GLCONTEXT_ALLOWED_APIS :: "allowed-apis"
PROP_GLCONTEXT_API :: "api"
PROP_GLCONTEXT_SHARED_CONTEXT :: "shared-context"
PROP_GLTEXTUREBUILDER_COLOR_STATE :: "color-state"
PROP_GLTEXTUREBUILDER_CONTEXT :: "context"
PROP_GLTEXTUREBUILDER_FORMAT :: "format"
PROP_GLTEXTUREBUILDER_HAS_MIPMAP :: "has-mipmap"
PROP_GLTEXTUREBUILDER_HEIGHT :: "height"
PROP_GLTEXTUREBUILDER_ID :: "id"
PROP_GLTEXTUREBUILDER_SYNC :: "sync"
PROP_GLTEXTUREBUILDER_UPDATE_REGION :: "update-region"
PROP_GLTEXTUREBUILDER_UPDATE_TEXTURE :: "update-texture"
PROP_GLTEXTUREBUILDER_WIDTH :: "width"
PROP_MEMORYTEXTUREBUILDER_BYTES :: "bytes"
PROP_MEMORYTEXTUREBUILDER_COLOR_STATE :: "color-state"
PROP_MEMORYTEXTUREBUILDER_FORMAT :: "format"
PROP_MEMORYTEXTUREBUILDER_HEIGHT :: "height"
PROP_MEMORYTEXTUREBUILDER_STRIDE :: "stride"
PROP_MEMORYTEXTUREBUILDER_UPDATE_REGION :: "update-region"
PROP_MEMORYTEXTUREBUILDER_UPDATE_TEXTURE :: "update-texture"
PROP_MEMORYTEXTUREBUILDER_WIDTH :: "width"
PROP_MONITOR_CONNECTOR :: "connector"
PROP_MONITOR_DESCRIPTION :: "description"
PROP_MONITOR_DISPLAY :: "display"
PROP_MONITOR_GEOMETRY :: "geometry"
PROP_MONITOR_HEIGHT_MM :: "height-mm"
PROP_MONITOR_MANUFACTURER :: "manufacturer"
PROP_MONITOR_MODEL :: "model"
PROP_MONITOR_REFRESH_RATE :: "refresh-rate"
PROP_MONITOR_SCALE :: "scale"
PROP_MONITOR_SCALE_FACTOR :: "scale-factor"
PROP_MONITOR_SUBPIXEL_LAYOUT :: "subpixel-layout"
PROP_MONITOR_VALID :: "valid"
PROP_MONITOR_WIDTH_MM :: "width-mm"
PROP_SEAT_DISPLAY :: "display"
PROP_SURFACE_CURSOR :: "cursor"
PROP_SURFACE_DISPLAY :: "display"
PROP_SURFACE_FRAME_CLOCK :: "frame-clock"
PROP_SURFACE_HEIGHT :: "height"
PROP_SURFACE_MAPPED :: "mapped"
PROP_SURFACE_SCALE :: "scale"
PROP_SURFACE_SCALE_FACTOR :: "scale-factor"
PROP_SURFACE_WIDTH :: "width"
PROP_TEXTURE_COLOR_STATE :: "color-state"
PROP_TEXTURE_HEIGHT :: "height"
PROP_TEXTURE_WIDTH :: "width"
PROP_POPUP_AUTOHIDE :: "autohide"
PROP_POPUP_PARENT :: "parent"
PROP_TOPLEVEL_CAPABILITIES :: "capabilities"
PROP_TOPLEVEL_DECORATED :: "decorated"
PROP_TOPLEVEL_DELETABLE :: "deletable"
PROP_TOPLEVEL_FULLSCREEN_MODE :: "fullscreen-mode"
PROP_TOPLEVEL_GRAVITY :: "gravity"
PROP_TOPLEVEL_ICON_LIST :: "icon-list"
PROP_TOPLEVEL_MODAL :: "modal"
PROP_TOPLEVEL_SHORTCUTS_INHIBITED :: "shortcuts-inhibited"
PROP_TOPLEVEL_STARTUP_ID :: "startup-id"
PROP_TOPLEVEL_STATE :: "state"
PROP_TOPLEVEL_TITLE :: "title"
PROP_TOPLEVEL_TRANSIENT_FOR :: "transient-for"
as_app_launch_context :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^AppLaunchContext {return gobject.type_cast(
		AppLaunchContext,
		instance,
		app_launch_context_get_type,
	)}
as_button_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ButtonEvent {return gobject.type_cast(ButtonEvent, instance, button_event_get_type)}
as_cairo_context :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^CairoContext {return gobject.type_cast(CairoContext, instance, cairo_context_get_type)}
as_cicp_params :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^CicpParams {return gobject.type_cast(CicpParams, instance, cicp_params_get_type)}
as_clipboard :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Clipboard {return gobject.type_cast(Clipboard, instance, clipboard_get_type)}
as_content_deserializer :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ContentDeserializer {return gobject.type_cast(
		ContentDeserializer,
		instance,
		content_deserializer_get_type,
	)}
as_content_provider :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ContentProvider {return gobject.type_cast(
		ContentProvider,
		instance,
		content_provider_get_type,
	)}
as_content_serializer :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ContentSerializer {return gobject.type_cast(
		ContentSerializer,
		instance,
		content_serializer_get_type,
	)}
as_crossing_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^CrossingEvent {return gobject.type_cast(CrossingEvent, instance, crossing_event_get_type)}
as_cursor :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Cursor {return gobject.type_cast(Cursor, instance, cursor_get_type)}
as_dnd_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DNDEvent {return gobject.type_cast(DNDEvent, instance, dnd_event_get_type)}
as_delete_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DeleteEvent {return gobject.type_cast(DeleteEvent, instance, delete_event_get_type)}
as_device :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Device {return gobject.type_cast(Device, instance, device_get_type)}
as_device_tool :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DeviceTool {return gobject.type_cast(DeviceTool, instance, device_tool_get_type)}
as_display :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Display {return gobject.type_cast(Display, instance, display_get_type)}
as_display_manager :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DisplayManager {return gobject.type_cast(DisplayManager, instance, display_manager_get_type)}
as_dmabuf_texture :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DmabufTexture {return gobject.type_cast(DmabufTexture, instance, dmabuf_texture_get_type)}
as_dmabuf_texture_builder :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DmabufTextureBuilder {return gobject.type_cast(
		DmabufTextureBuilder,
		instance,
		dmabuf_texture_builder_get_type,
	)}
as_drag :: #force_inline proc "contextless" (instance: rawptr) -> ^Drag {return gobject.type_cast(
		Drag,
		instance,
		drag_get_type,
	)}
as_draw_context :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DrawContext {return gobject.type_cast(DrawContext, instance, draw_context_get_type)}
as_drop :: #force_inline proc "contextless" (instance: rawptr) -> ^Drop {return gobject.type_cast(
		Drop,
		instance,
		drop_get_type,
	)}
as_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Event {return gobject.type_cast(Event, instance, event_get_type)}
as_focus_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^FocusEvent {return gobject.type_cast(FocusEvent, instance, focus_event_get_type)}
as_frame_clock :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^FrameClock {return gobject.type_cast(FrameClock, instance, frame_clock_get_type)}
as_gl_context :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^GLContext {return gobject.type_cast(GLContext, instance, gl_context_get_type)}
as_gl_texture :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^GLTexture {return gobject.type_cast(GLTexture, instance, gl_texture_get_type)}
as_gl_texture_builder :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^GLTextureBuilder {return gobject.type_cast(
		GLTextureBuilder,
		instance,
		gl_texture_builder_get_type,
	)}
as_grab_broken_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^GrabBrokenEvent {return gobject.type_cast(
		GrabBrokenEvent,
		instance,
		grab_broken_event_get_type,
	)}
as_key_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^KeyEvent {return gobject.type_cast(KeyEvent, instance, key_event_get_type)}
as_memory_texture :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^MemoryTexture {return gobject.type_cast(MemoryTexture, instance, memory_texture_get_type)}
as_memory_texture_builder :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^MemoryTextureBuilder {return gobject.type_cast(
		MemoryTextureBuilder,
		instance,
		memory_texture_builder_get_type,
	)}
as_monitor :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Monitor {return gobject.type_cast(Monitor, instance, monitor_get_type)}
as_motion_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^MotionEvent {return gobject.type_cast(MotionEvent, instance, motion_event_get_type)}
as_pad_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PadEvent {return gobject.type_cast(PadEvent, instance, pad_event_get_type)}
as_proximity_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ProximityEvent {return gobject.type_cast(ProximityEvent, instance, proximity_event_get_type)}
as_scroll_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ScrollEvent {return gobject.type_cast(ScrollEvent, instance, scroll_event_get_type)}
as_seat :: #force_inline proc "contextless" (instance: rawptr) -> ^Seat {return gobject.type_cast(
		Seat,
		instance,
		seat_get_type,
	)}
as_snapshot :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Snapshot {return gobject.type_cast(Snapshot, instance, snapshot_get_type)}
as_surface :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Surface {return gobject.type_cast(Surface, instance, surface_get_type)}
as_texture :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Texture {return gobject.type_cast(Texture, instance, texture_get_type)}
as_touch_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TouchEvent {return gobject.type_cast(TouchEvent, instance, touch_event_get_type)}
as_touchpad_event :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TouchpadEvent {return gobject.type_cast(TouchpadEvent, instance, touchpad_event_get_type)}
as_vulkan_context :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^VulkanContext {return gobject.type_cast(VulkanContext, instance, vulkan_context_get_type)}
as_device_pad :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DevicePad {return gobject.type_cast(DevicePad, instance, device_pad_get_type)}
as_drag_surface :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DragSurface {return gobject.type_cast(DragSurface, instance, drag_surface_get_type)}
as_paintable :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Paintable {return gobject.type_cast(Paintable, instance, paintable_get_type)}
as_popup :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Popup {return gobject.type_cast(Popup, instance, popup_get_type)}
as_toplevel :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Toplevel {return gobject.type_cast(Toplevel, instance, toplevel_get_type)}
