package gst

import glib "../glib"
import gobject "../gobject"
import "core:c"

// Alias for #GstMapInfo to be used with g_auto():
// ```c
// void my_func(GstBuffer *buf)
// {
//   g_auto(GstBufferMapInfo) map = GST_MAP_INFO_INIT;
//   if (!gst_buffer_map(buf, &map, GST_MAP_READWRITE))
//     return;
//   ...
//   // No need to call gst_buffer_unmap()
// }
// ```
//
// See also #GstMemoryMapInfo.
BufferMapInfo :: MapInfo

// A datatype to hold the handle to an outstanding sync or async clock callback.
ClockID :: rawptr

// A datatype to hold a time, measured in nanoseconds.
ClockTime :: u64

// A datatype to hold a time difference, measured in nanoseconds.
ClockTimeDiff :: i64

// A type defining the type of an element factory.
ElementFactoryListType :: u64

// Alias for #GstMapInfo to be used with g_auto():
// ```c
// void my_func(GstMemory *mem)
// {
//   g_auto(GstMemoryMapInfo) map = GST_MAP_INFO_INIT;
//   if (!gst_memory_map(mem, &map, GST_MAP_READWRITE))
//     return;
//   ...
//   // No need to call gst_memory_unmap()
// }
// ```
//
// See also #GstBufferMapInfo.
MemoryMapInfo :: MapInfo

// The different types of buffering methods.
BufferingMode :: enum c.int {
	// a small amount of data is buffered
	STREAM    = 0,
	// the stream is being downloaded
	DOWNLOAD  = 1,
	// the stream is being downloaded in a ringbuffer
	TIMESHIFT = 2,
	// the stream is a live stream
	LIVE      = 3,
}

// The result values for a GstBusSyncHandler.
BusSyncReply :: enum c.int {
	// drop the message
	DROP  = 0,
	// pass the message to the async queue
	PASS  = 1,
	// pass message to async queue, continue if message is handled
	ASYNC = 2,
}

// Modes of caps intersection
//
// %GST_CAPS_INTERSECT_ZIG_ZAG tries to preserve overall order of both caps
// by iterating on the caps' structures as the following matrix shows:
//
// ```
//          caps1
//       +-------------
//       | 1  2  4  7
// caps2 | 3  5  8 10
//       | 6  9 11 12
// ```
//
// Used when there is no explicit precedence of one caps over the other. e.g.
// tee's sink pad getcaps function, it will probe its src pad peers' for their
// caps and intersect them with this mode.
//
// %GST_CAPS_INTERSECT_FIRST is useful when an element wants to preserve
// another element's caps priority order when intersecting with its own caps.
// Example: If caps1 is `[A, B, C]` and caps2 is `[E, B, D, A]`, the result
// would be `[A, B]`, maintaining the first caps priority on the intersection.
CapsIntersectMode :: enum c.int {
	// Zig-zags over both caps.
	ZIG_ZAG = 0,
	// Keeps the first caps order.
	FIRST   = 1,
}

// The type of the clock entry
ClockEntryType :: enum c.int {
	// a single shot timeout
	SINGLE   = 0,
	// a periodic timeout request
	PERIODIC = 1,
}

// The return value of a clock operation.
ClockReturn :: enum c.int {
	// The operation succeeded.
	OK          = 0,
	// The operation was scheduled too late.
	EARLY       = 1,
	// The clockID was unscheduled
	UNSCHEDULED = 2,
	// The ClockID is busy
	BUSY        = 3,
	// A bad time was provided to a function.
	BADTIME     = 4,
	// An error occurred
	ERROR       = 5,
	// Operation is not supported
	UNSUPPORTED = 6,
	// The ClockID is done waiting
	DONE        = 7,
}

// The different kind of clocks.
ClockType :: enum c.int {
	// time since Epoch
	REALTIME  = 0,
	// monotonic time since some unspecified starting
	//                            point
	MONOTONIC = 1,
	// some other time source is used (Since: 1.0.5)
	OTHER     = 2,
	// time since Epoch, but using International Atomic Time
	//                      as reference (Since: 1.18)
	TAI       = 3,
}

// Core errors are errors inside the core GStreamer library.
CoreError :: enum c.int {
	// a general error which doesn't fit in any other
	// category.  Make sure you add a custom message to the error call.
	FAILED          = 1,
	// do not use this except as a placeholder for
	// deciding where to go while developing code.
	TOO_LAZY        = 2,
	// use this when you do not want to implement
	// this functionality yet.
	NOT_IMPLEMENTED = 3,
	// used for state change errors.
	STATE_CHANGE    = 4,
	// used for pad-related errors.
	PAD             = 5,
	// used for thread-related errors.
	THREAD          = 6,
	// used for negotiation-related errors.
	NEGOTIATION     = 7,
	// used for event-related errors.
	EVENT           = 8,
	// used for seek-related errors.
	SEEK            = 9,
	// used for caps-related errors.
	CAPS            = 10,
	// used for negotiation-related errors.
	TAG             = 11,
	// used if a plugin is missing.
	MISSING_PLUGIN  = 12,
	// used for clock related errors.
	CLOCK           = 13,
	// used if functionality has been disabled at
	//                           compile time.
	DISABLED        = 14,
	// the number of core error types.
	NUM_ERRORS      = 15,
}

DebugColorMode :: enum c.int {
	// Do not use colors in logs.
	OFF  = 0,
	// Paint logs in a platform-specific way.
	ON   = 1,
	// Paint logs with UNIX terminal color codes
	//                             no matter what platform GStreamer is running on.
	UNIX = 2,
}

// The level defines the importance of a debugging message. The more important a
// message is, the greater the probability that the debugging system outputs it.
DebugLevel :: enum c.int {
	// No debugging level specified or desired. Used to deactivate
	//  debugging output.
	NONE    = 0,
	// Error messages are to be used only when an error occurred
	//  that stops the application from keeping working correctly.
	//  An examples is gst_element_error, which outputs a message with this priority.
	//  It does not mean that the application is terminating as with g_error.
	ERROR   = 1,
	// Warning messages are to inform about abnormal behaviour
	//  that could lead to problems or weird behaviour later on. An example of this
	//  would be clocking issues ("your computer is pretty slow") or broken input
	//  data ("Can't synchronize to stream.")
	WARNING = 2,
	// Fixme messages are messages that indicate that something
	//  in the executed code path is not fully implemented or handled yet. Note
	//  that this does not replace proper error handling in any way, the purpose
	//  of this message is to make it easier to spot incomplete/unfinished pieces
	//  of code when reading the debug log.
	FIXME   = 3,
	// Informational messages should be used to keep the developer
	//  updated about what is happening.
	//  Examples where this should be used are when a typefind function has
	//  successfully determined the type of the stream or when an mp3 plugin detects
	//  the format to be used. ("This file has mono sound.")
	INFO    = 4,
	// Debugging messages should be used when something common
	//  happens that is not the expected default behavior, or something that's
	//  useful to know but doesn't happen all the time (ie. per loop iteration or
	//  buffer processed or event handled).
	//  An example would be notifications about state changes or receiving/sending
	//  of events.
	DEBUG   = 5,
	// Log messages are messages that are very common but might be
	//  useful to know. As a rule of thumb a pipeline that is running as expected
	//  should never output anything else but LOG messages whilst processing data.
	//  Use this log level to log recurring information in chain functions and
	//  loop functions, for example.
	LOG     = 6,
	// Tracing-related messages.
	//  Examples for this are referencing/dereferencing of objects.
	TRACE   = 7,
	// memory dump messages are used to log (small) chunks of
	//  data as memory dumps in the log. They will be displayed as hexdump with
	//  ASCII characters.
	MEMDUMP = 9,
	// The number of defined debugging levels.
	COUNT   = 10,
}

// #GstEventType lists the standard event types that can be sent in a pipeline.
//
// The custom event types can be used for private messages between elements
// that can't be expressed using normal
// GStreamer buffer passing semantics. Custom events carry an arbitrary
// #GstStructure.
// Specific custom events are distinguished by the name of the structure.
EventType :: enum c.int {
	// unknown event.
	UNKNOWN                  = 0,
	// Start a flush operation. This event clears all data
	//                 from the pipeline and unblock all streaming threads.
	FLUSH_START              = 2563,
	// Stop a flush operation. This event resets the
	//                 running-time of the pipeline.
	FLUSH_STOP               = 5127,
	// Event to mark the start of a new stream. Sent before any
	//                 other serialized event and only sent at the start of a new stream,
	//                 not after flushing seeks.
	STREAM_START             = 10254,
	// #GstCaps event. Notify the pad of a new media type.
	CAPS                     = 12814,
	// A new media segment follows in the dataflow. The
	//                 segment events contains information for clipping buffers and
	//                 converting buffer timestamps to running-time and
	//                 stream-time.
	SEGMENT                  = 17934,
	// A new #GstStreamCollection is available (Since: 1.10)
	STREAM_COLLECTION        = 19230,
	// A new set of metadata tags has been found in the stream.
	TAG                      = 20510,
	// Notification of buffering requirements. Currently not
	//                 used yet.
	BUFFERSIZE               = 23054,
	// An event that sinks turn into a message. Used to
	//                          send messages that should be emitted in sync with
	//                          rendering.
	SINK_MESSAGE             = 25630,
	// Indicates that there is no more data for
	//                 the stream group ID in the message. Sent before EOS
	//                 in some instances and should be handled mostly the same. (Since: 1.10)
	STREAM_GROUP_DONE        = 26894,
	// End-Of-Stream. No more data is to be expected to follow
	//                 without either a STREAM_START event, or a FLUSH_STOP and a SEGMENT
	//                 event.
	EOS                      = 28174,
	// An event which indicates that a new table of contents (TOC)
	//                 was found or updated.
	TOC                      = 30750,
	// An event which indicates that new or updated
	//                 encryption information has been found in the stream.
	PROTECTION               = 33310,
	// Marks the end of a segment playback.
	SEGMENT_DONE             = 38406,
	// Marks a gap in the datastream.
	GAP                      = 40966,
	// Notify downstream that a playback rate override
	//                                 should be applied as soon as possible. (Since: 1.18)
	INSTANT_RATE_CHANGE      = 46090,
	// A quality message. Used to indicate to upstream elements
	//                 that the downstream elements should adjust their processing
	//                 rate.
	QOS                      = 48641,
	// A request for a new playback position and rate.
	SEEK                     = 51201,
	// Navigation events are usually used for communicating
	//                        user requests, such as mouse or keyboard movements,
	//                        to upstream elements.
	NAVIGATION               = 53761,
	// Notification of new latency adjustment. Sinks will use
	//                     the latency information to adjust their synchronisation.
	LATENCY                  = 56321,
	// A request for stepping through the media. Sinks will usually
	//                  execute the step operation.
	STEP                     = 58881,
	// A request for upstream renegotiating caps and reconfiguring.
	RECONFIGURE              = 61441,
	// A request for a new playback position based on TOC
	//                        entry's UID.
	TOC_SELECT               = 64001,
	// A request to select one or more streams (Since: 1.10)
	SELECT_STREAMS           = 66561,
	// Sent by the pipeline to notify elements that handle the
	//                                    instant-rate-change event about the running-time when
	//                                    the rate multiplier should be applied (or was applied). (Since: 1.18)
	INSTANT_RATE_SYNC_TIME   = 66817,
	// Upstream custom event
	CUSTOM_UPSTREAM          = 69121,
	// Downstream custom event that travels in the
	//                        data flow.
	CUSTOM_DOWNSTREAM        = 71686,
	// Custom out-of-band downstream event.
	CUSTOM_DOWNSTREAM_OOB    = 74242,
	// Custom sticky downstream event.
	CUSTOM_DOWNSTREAM_STICKY = 76830,
	// Custom upstream or downstream event.
	//                         In-band when travelling downstream.
	CUSTOM_BOTH              = 79367,
	// Custom upstream or downstream out-of-band event.
	CUSTOM_BOTH_OOB          = 81923,
}

// The result of passing data to a pad.
//
// Note that the custom return values should not be exposed outside of the
// element scope.
FlowReturn :: enum c.int {
	// Pre-defined custom success code.
	CUSTOM_SUCCESS_2 = 102,
	// Pre-defined custom success code (define your
	//                               custom success code to this to avoid compiler
	//                               warnings).
	CUSTOM_SUCCESS_1 = 101,
	// Elements can use values starting from
	//                               this (and higher) to define custom success
	//                               codes.
	CUSTOM_SUCCESS   = 100,
	// Data passing was ok.
	OK               = 0,
	// Pad is not linked.
	NOT_LINKED       = -1,
	// Pad is flushing.
	FLUSHING         = -2,
	// Pad is EOS.
	EOS              = -3,
	// Pad is not negotiated.
	NOT_NEGOTIATED   = -4,
	// Some (fatal) error occurred. Element generating
	//                               this error should post an error message using
	//                               GST_ELEMENT_ERROR() with more details.
	ERROR            = -5,
	// This operation is not supported.
	NOT_SUPPORTED    = -6,
	// Elements can use values starting from
	//                               this (and lower) to define custom error codes.
	CUSTOM_ERROR     = -100,
	// Pre-defined custom error code (define your
	//                               custom error code to this to avoid compiler
	//                               warnings).
	CUSTOM_ERROR_1   = -101,
	// Pre-defined custom error code.
	CUSTOM_ERROR_2   = -102,
}

// Standard predefined formats
Format :: enum c.int {
	// undefined format
	UNDEFINED = 0,
	// the default format of the pad/element. This can be
	//    samples for raw audio, frames/fields for raw video (some, but not all,
	//    elements support this; use @GST_FORMAT_TIME if you don't have a good
	//    reason to query for samples/frames)
	DEFAULT   = 1,
	// bytes
	BYTES     = 2,
	// time in nanoseconds
	TIME      = 3,
	// buffers (few, if any, elements implement this as of
	//     May 2009)
	BUFFERS   = 4,
	// percentage of stream (few, if any, elements implement
	//     this as of May 2009)
	PERCENT   = 5,
}

// The result of a #GstIteratorItemFunction.
IteratorItem :: enum c.int {
	// Skip this item
	SKIP = 0,
	// Return item
	PASS = 1,
	// Stop after this item.
	END  = 2,
}

// The result of gst_iterator_next().
IteratorResult :: enum c.int {
	// No more items in the iterator
	DONE   = 0,
	// An item was retrieved
	OK     = 1,
	// Datastructure changed while iterating
	RESYNC = 2,
	// An error happened
	ERROR  = 3,
}

// Library errors are for errors from the library being used by elements
// (initializing, finalizing, settings, ...)
LibraryError :: enum c.int {
	// a general error which doesn't fit in any other
	// category.  Make sure you add a custom message to the error call.
	FAILED     = 1,
	// do not use this except as a placeholder for
	// deciding where to go while developing code.
	TOO_LAZY   = 2,
	// used when the library could not be opened.
	INIT       = 3,
	// used when the library could not be closed.
	SHUTDOWN   = 4,
	// used when the library doesn't accept settings.
	SETTINGS   = 5,
	// used when the library generated an encoding error.
	ENCODE     = 6,
	// the number of library error types.
	NUM_ERRORS = 7,
}

// The direction of a pad.
PadDirection :: enum c.int {
	// direction is unknown.
	UNKNOWN = 0,
	// the pad is a source pad.
	SRC     = 1,
	// the pad is a sink pad.
	SINK    = 2,
}

// Result values from gst_pad_link and friends.
PadLinkReturn :: enum c.int {
	// link succeeded
	OK              = 0,
	// pads have no common grandparent
	WRONG_HIERARCHY = -1,
	// pad was already linked
	WAS_LINKED      = -2,
	// pads have wrong direction
	WRONG_DIRECTION = -3,
	// pads do not have common format
	NOFORMAT        = -4,
	// pads cannot cooperate in scheduling
	NOSCHED         = -5,
	// refused for some reason
	REFUSED         = -6,
}

// The status of a GstPad. After activating a pad, which usually happens when the
// parent element goes from READY to PAUSED, the GstPadMode defines if the
// pad operates in push or pull mode.
PadMode :: enum c.int {
	// Pad will not handle dataflow
	NONE = 0,
	// Pad handles dataflow in downstream push mode
	PUSH = 1,
	// Pad handles dataflow in upstream pull mode
	PULL = 2,
}

// Indicates when this pad will become available.
PadPresence :: enum c.int {
	// the pad is always available
	ALWAYS    = 0,
	// the pad will become available depending on the media stream
	SOMETIMES = 1,
	// the pad is only available on request with
	//  gst_element_request_pad().
	REQUEST   = 2,
}

// Different return values for the #GstPadProbeCallback.
PadProbeReturn :: enum c.int {
	// drop data in data probes. For push mode this means that
	//        the data item is not sent downstream. For pull mode, it means that
	//        the data item is not passed upstream. In both cases, no other probes
	//        are called for this item and %GST_FLOW_OK or %TRUE is returned to the
	//        caller.
	DROP    = 0,
	// normal probe return value. This leaves the probe in
	//        place, and defers decisions about dropping or passing data to other
	//        probes, if any. If there are no other probes, the default behaviour
	//        for the probe type applies ('block' for blocking probes,
	//        and 'pass' for non-blocking probes).
	OK      = 1,
	// remove this probe, passing the data. For blocking probes
	//        this will cause data flow to unblock, unless there are also other
	//        blocking probes installed.
	REMOVE  = 2,
	// pass the data item in the block probe and block on the
	//        next item. Note, that if there are multiple pad probes installed and
	//        any probe returns PASS, the data will be passed.
	PASS    = 3,
	// Data has been handled in the probe and will not be
	//        forwarded further. For events and buffers this is the same behaviour as
	//        %GST_PAD_PROBE_DROP (except that in this case you need to unref the buffer
	//        or event yourself). For queries it will also return %TRUE to the caller.
	//        The probe can also modify the #GstFlowReturn value by using the
	//        #GST_PAD_PROBE_INFO_FLOW_RETURN() accessor.
	//        Note that the resulting query must contain valid entries.
	//        Since: 1.6
	HANDLED = 4,
}

// The different parsing errors that can occur.
ParseError :: enum c.int {
	// A syntax error occurred.
	SYNTAX                 = 0,
	// The description contained an unknown element
	NO_SUCH_ELEMENT        = 1,
	// An element did not have a specified property
	NO_SUCH_PROPERTY       = 2,
	// There was an error linking two pads.
	LINK                   = 3,
	// There was an error setting a property
	COULD_NOT_SET_PROPERTY = 4,
	// An empty bin was specified.
	EMPTY_BIN              = 5,
	// An empty description was specified
	EMPTY                  = 6,
	// A delayed link did not get resolved.
	DELAYED_LINK           = 7,
}

// The plugin loading errors
PluginError :: enum c.int {
	// The plugin could not be loaded
	MODULE        = 0,
	// The plugin has unresolved dependencies
	DEPENDENCIES  = 1,
	// The plugin has already be loaded from a different file
	NAME_MISMATCH = 2,
}

// The type of a %GST_MESSAGE_PROGRESS. The progress messages inform the
// application of the status of asynchronous tasks.
ProgressType :: enum c.int {
	// A new task started.
	START    = 0,
	// A task completed and a new one continues.
	CONTINUE = 1,
	// A task completed.
	COMPLETE = 2,
	// A task was canceled.
	CANCELED = 3,
	// A task caused an error. An error message is also
	//          posted on the bus.
	ERROR    = 4,
}

// The result of a #GstPromise
PromiseResult :: enum c.int {
	// Initial state. Waiting for transition to any
	// 	other state.
	PENDING     = 0,
	// Interrupted by the consumer as it doesn't
	// 	want the value anymore.
	INTERRUPTED = 1,
	// A producer marked a reply
	REPLIED     = 2,
	// The promise expired (the carrying object
	// 	lost all refs) and the promise will never be fulfilled.
	EXPIRED     = 3,
}

// The different types of QoS events that can be given to the
// gst_event_new_qos() method.
QOSType :: enum c.int {
	// The QoS event type that is produced when upstream
	//    elements are producing data too quickly and the element can't keep up
	//    processing the data. Upstream should reduce their production rate. This
	//    type is also used when buffers arrive early or in time.
	OVERFLOW  = 0,
	// The QoS event type that is produced when upstream
	//    elements are producing data too slowly and need to speed up their
	//    production rate.
	UNDERFLOW = 1,
	// The QoS event type that is produced when the
	//    application enabled throttling to limit the data rate.
	THROTTLE  = 2,
}

// Standard predefined Query types
QueryType :: enum c.int {
	// unknown query type
	UNKNOWN     = 0,
	// current position in stream
	POSITION    = 2563,
	// total duration of the stream
	DURATION    = 5123,
	// latency of stream
	LATENCY     = 7683,
	// current jitter of stream
	JITTER      = 10243,
	// current rate of the stream
	RATE        = 12803,
	// seeking capabilities
	SEEKING     = 15363,
	// segment start/stop positions
	SEGMENT     = 17923,
	// convert values between formats
	CONVERT     = 20483,
	// query supported formats for convert
	FORMATS     = 23043,
	// query available media for efficient seeking.
	BUFFERING   = 28163,
	// a custom application or element defined query.
	CUSTOM      = 30723,
	// query the URI of the source or sink.
	URI         = 33283,
	// the buffer allocation properties
	ALLOCATION  = 35846,
	// the scheduling properties
	SCHEDULING  = 38401,
	// the accept caps query
	ACCEPT_CAPS = 40963,
	// the caps query
	CAPS        = 43523,
	// wait till all serialized data is consumed downstream
	DRAIN       = 46086,
	// query the pipeline-local context from
	//     downstream or upstream (since 1.2)
	CONTEXT     = 48643,
	// the bitrate query (since 1.16)
	BITRATE     = 51202,
	// Query stream selection capability.
	SELECTABLE  = 53763,
}

// Element priority ranks. Defines the order in which the autoplugger (or
// similar rank-picking mechanisms, such as e.g. gst_element_make_from_uri())
// will choose this element over an alternative one with the same function.
//
// These constants serve as a rough guidance for defining the rank of a
// #GstPluginFeature. Any value is valid, including values bigger than
// @GST_RANK_PRIMARY.
Rank :: enum c.int {
	// will be chosen last or not at all
	NONE      = 0,
	// unlikely to be chosen
	MARGINAL  = 64,
	// likely to be chosen
	SECONDARY = 128,
	// will be chosen first
	PRIMARY   = 256,
}

// Resource errors are for any resource used by an element:
// memory, files, network connections, process space, ...
// They're typically used by source and sink elements.
ResourceError :: enum c.int {
	// a general error which doesn't fit in any other
	// category.  Make sure you add a custom message to the error call.
	FAILED          = 1,
	// do not use this except as a placeholder for
	// deciding where to go while developing code.
	TOO_LAZY        = 2,
	// used when the resource could not be found.
	NOT_FOUND       = 3,
	// used when resource is busy.
	BUSY            = 4,
	// used when resource fails to open for reading.
	OPEN_READ       = 5,
	// used when resource fails to open for writing.
	OPEN_WRITE      = 6,
	// used when resource cannot be opened for
	// both reading and writing, or either (but unspecified which).
	OPEN_READ_WRITE = 7,
	// used when the resource can't be closed.
	CLOSE           = 8,
	// used when the resource can't be read from.
	READ            = 9,
	// used when the resource can't be written to.
	WRITE           = 10,
	// used when a seek on the resource fails.
	SEEK            = 11,
	// used when a synchronize on the resource fails.
	SYNC            = 12,
	// used when settings can't be manipulated on.
	SETTINGS        = 13,
	// used when the resource has no space left.
	NO_SPACE_LEFT   = 14,
	// used when the resource can't be opened
	//                                     due to missing authorization.
	//                                     (Since: 1.2.4)
	NOT_AUTHORIZED  = 15,
	// the number of resource error types.
	NUM_ERRORS      = 16,
}

// The different search modes.
SearchMode :: enum c.int {
	// Only search for exact matches.
	EXACT  = 0,
	// Search for an exact match or the element just before.
	BEFORE = 1,
	// Search for an exact match or the element just after.
	AFTER  = 2,
}

// The different types of seek events. When constructing a seek event with
// gst_event_new_seek() or when doing gst_segment_do_seek ().
SeekType :: enum c.int {
	// no change in position is required
	NONE = 0,
	// absolute position is requested
	SET  = 1,
	// relative position to duration is requested
	END  = 2,
}

// The possible states an element can be in. States can be changed using
// gst_element_set_state() and checked using gst_element_get_state().
State :: enum c.int {
	// no pending state.
	VOID_PENDING = 0,
	// the NULL state or initial state of an element.
	NULL         = 1,
	// the element is ready to go to PAUSED.
	READY        = 2,
	// the element is PAUSED, it is ready to accept and
	//                          process data. Sink elements however only accept one
	//                          buffer and then block.
	PAUSED       = 3,
	// the element is PLAYING, the #GstClock is running and
	//                          the data is flowing.
	PLAYING      = 4,
}

// These are the different state changes an element goes through.
// %GST_STATE_NULL &rArr; %GST_STATE_PLAYING is called an upwards state change
// and %GST_STATE_PLAYING &rArr; %GST_STATE_NULL a downwards state change.
StateChange :: enum c.int {
	// state change from NULL to READY.
	//   * The element must check if the resources it needs are available. Device
	//     sinks and -sources typically try to probe the device to constrain their
	//     caps.
	//   * The element opens the device (in case feature need to be probed).
	NULL_TO_READY      = 10,
	// state change from READY to PAUSED.
	//   * The element pads are activated in order to receive data in PAUSED.
	//     Streaming threads are started.
	//   * Some elements might need to return %GST_STATE_CHANGE_ASYNC and complete
	//     the state change when they have enough information. It is a requirement
	//     for sinks to return %GST_STATE_CHANGE_ASYNC and complete the state change
	//     when they receive the first buffer or %GST_EVENT_EOS (preroll).
	//     Sinks also block the dataflow when in PAUSED.
	//   * A pipeline resets the running_time to 0.
	//   * Live sources return %GST_STATE_CHANGE_NO_PREROLL and don't generate data.
	READY_TO_PAUSED    = 19,
	// state change from PAUSED to PLAYING.
	//   * Most elements ignore this state change.
	//   * The pipeline selects a #GstClock and distributes this to all the children
	//     before setting them to PLAYING. This means that it is only allowed to
	//     synchronize on the #GstClock in the PLAYING state.
	//   * The pipeline uses the #GstClock and the running_time to calculate the
	//     base_time. The base_time is distributed to all children when performing
	//     the state change.
	//   * Sink elements stop blocking on the preroll buffer or event and start
	//     rendering the data.
	//   * Sinks can post %GST_MESSAGE_EOS in the PLAYING state. It is not allowed
	//     to post %GST_MESSAGE_EOS when not in the PLAYING state.
	//   * While streaming in PAUSED or PLAYING elements can create and remove
	//     sometimes pads.
	//   * Live sources start generating data and return %GST_STATE_CHANGE_SUCCESS.
	PAUSED_TO_PLAYING  = 28,
	// state change from PLAYING to PAUSED.
	//   * Most elements ignore this state change.
	//   * The pipeline calculates the running_time based on the last selected
	//     #GstClock and the base_time. It stores this information to continue
	//     playback when going back to the PLAYING state.
	//   * Sinks unblock any #GstClock wait calls.
	//   * When a sink does not have a pending buffer to play, it returns
	//     #GST_STATE_CHANGE_ASYNC from this state change and completes the state
	//     change when it receives a new buffer or an %GST_EVENT_EOS.
	//   * Any queued %GST_MESSAGE_EOS items are removed since they will be reposted
	//     when going back to the PLAYING state. The EOS messages are queued in
	//     #GstBin containers.
	//   * Live sources stop generating data and return %GST_STATE_CHANGE_NO_PREROLL.
	PLAYING_TO_PAUSED  = 35,
	// state change from PAUSED to READY.
	//   * Sinks unblock any waits in the preroll.
	//   * Elements unblock any waits on devices
	//   * Chain or get_range functions return %GST_FLOW_FLUSHING.
	//   * The element pads are deactivated so that streaming becomes impossible and
	//     all streaming threads are stopped.
	//   * The sink forgets all negotiated formats
	//   * Elements remove all sometimes pads
	PAUSED_TO_READY    = 26,
	// state change from READY to NULL.
	//   * Elements close devices
	//   * Elements reset any internal state.
	READY_TO_NULL      = 17,
	// state change from NULL to NULL. (Since: 1.14)
	NULL_TO_NULL       = 9,
	// state change from READY to READY,
	// This might happen when going to PAUSED asynchronously failed, in that case
	// elements should make sure they are in a proper, coherent READY state. (Since: 1.14)
	READY_TO_READY     = 18,
	// state change from PAUSED to PAUSED.
	// This might happen when elements were in PLAYING state and 'lost state',
	// they should make sure to go back to real 'PAUSED' state (prerolling for example). (Since: 1.14)
	PAUSED_TO_PAUSED   = 27,
	// state change from PLAYING to PLAYING. (Since: 1.14)
	PLAYING_TO_PLAYING = 36,
}

// The possible return values from a state change function such as
// gst_element_set_state(). Only @GST_STATE_CHANGE_FAILURE is a real failure.
StateChangeReturn :: enum c.int {
	// the state change failed
	FAILURE    = 0,
	// the state change succeeded
	SUCCESS    = 1,
	// the state change will happen asynchronously
	ASYNC      = 2,
	// the state change succeeded but the element
	//                               cannot produce data in %GST_STATE_PAUSED.
	//                               This typically happens with live sources.
	NO_PREROLL = 3,
}

// Stream errors are for anything related to the stream being processed:
// format errors, media type errors, ...
// They're typically used by decoders, demuxers, converters, ...
StreamError :: enum c.int {
	// a general error which doesn't fit in any other
	// category.  Make sure you add a custom message to the error call.
	FAILED          = 1,
	// do not use this except as a placeholder for
	// deciding where to go while developing code.
	TOO_LAZY        = 2,
	// use this when you do not want to implement
	// this functionality yet.
	NOT_IMPLEMENTED = 3,
	// used when the element doesn't know the
	// stream's type.
	TYPE_NOT_FOUND  = 4,
	// used when the element doesn't handle this type
	// of stream.
	WRONG_TYPE      = 5,
	// used when there's no codec to handle the
	// stream's type.
	CODEC_NOT_FOUND = 6,
	// used when decoding fails.
	DECODE          = 7,
	// used when encoding fails.
	ENCODE          = 8,
	// used when demuxing fails.
	DEMUX           = 9,
	// used when muxing fails.
	MUX             = 10,
	// used when the stream is of the wrong format
	// (for example, wrong caps).
	FORMAT          = 11,
	// used when the stream is encrypted and can't be
	// decrypted because this is not supported by the element.
	DECRYPT         = 12,
	// used when the stream is encrypted and
	// can't be decrypted because no suitable key is available.
	DECRYPT_NOKEY   = 13,
	// the number of stream error types.
	NUM_ERRORS      = 14,
}

// The type of a %GST_MESSAGE_STREAM_STATUS. The stream status messages inform the
// application of new streaming threads and their status.
StreamStatusType :: enum c.int {
	// A new thread need to be created.
	CREATE  = 0,
	// a thread entered its loop function
	ENTER   = 1,
	// a thread left its loop function
	LEAVE   = 2,
	// a thread is destroyed
	DESTROY = 3,
	// a thread is started
	START   = 8,
	// a thread is paused
	PAUSE   = 9,
	// a thread is stopped
	STOP    = 10,
}

// The type of a %GST_MESSAGE_STRUCTURE_CHANGE.
StructureChangeType :: enum c.int {
	// Pad linking is starting or done.
	LINK   = 0,
	// Pad unlinking is starting or done.
	UNLINK = 1,
}

// Extra tag flags used when registering tags.
TagFlag :: enum c.int {
	// undefined flag
	UNDEFINED = 0,
	// tag is meta data
	META      = 1,
	// tag is encoded
	ENCODED   = 2,
	// tag is decoded
	DECODED   = 3,
	// number of tag flags
	COUNT     = 4,
}

// The different tag merging modes are basically replace, overwrite and append,
// but they can be seen from two directions. Given two taglists: (A) the tags
// already in the element and (B) the ones that are supplied to the element (
// e.g. via gst_tag_setter_merge_tags() / gst_tag_setter_add_tags() or a
// %GST_EVENT_TAG), how are these tags merged?
// In the table below this is shown for the cases that a tag exists in the list
// (A) or does not exists (!A) and combinations thereof.
//
// | merge mode  | A + B | A + !B | !A + B | !A + !B |
// | ----------- | ----- | ------ | ------ | ------- |
// | REPLACE_ALL | B     | ø      | B      | ø       |
// | REPLACE     | B     | A      | B      | ø       |
// | APPEND      | A, B  | A      | B      | ø       |
// | PREPEND     | B, A  | A      | B      | ø       |
// | KEEP        | A     | A      | B      | ø       |
// | KEEP_ALL    | A     | A      | ø      | ø       |
TagMergeMode :: enum c.int {
	// undefined merge mode
	UNDEFINED   = 0,
	// replace all tags (clear list and append)
	REPLACE_ALL = 1,
	// replace tags
	REPLACE     = 2,
	// append tags
	APPEND      = 3,
	// prepend tags
	PREPEND     = 4,
	// keep existing tags
	KEEP        = 5,
	// keep all existing tags
	KEEP_ALL    = 6,
	// the number of merge modes
	COUNT       = 7,
}

// GstTagScope specifies if a taglist applies to the complete
// medium or only to one single stream.
TagScope :: enum c.int {
	// tags specific to this single stream
	STREAM = 0,
	// global tags for the complete medium
	GLOBAL = 1,
}

// The different states a task can be in
TaskState :: enum c.int {
	// the task is started and running
	STARTED = 0,
	// the task is stopped
	STOPPED = 1,
	// the task is paused
	PAUSED  = 2,
}

// The different types of TOC entries (see #GstTocEntry).
//
// There are two types of TOC entries: alternatives or parts in a sequence.
TocEntryType :: enum c.int {
	// entry is an angle (i.e. an alternative)
	ANGLE   = -3,
	// entry is a version (i.e. alternative)
	VERSION = -2,
	// entry is an edition (i.e. alternative)
	EDITION = -1,
	// invalid entry type value
	INVALID = 0,
	// entry is a title (i.e. a part of a sequence)
	TITLE   = 1,
	// entry is a track (i.e. a part of a sequence)
	TRACK   = 2,
	// entry is a chapter (i.e. a part of a sequence)
	CHAPTER = 3,
}

// How a #GstTocEntry should be repeated. By default, entries are played a
// single time.
TocLoopType :: enum c.int {
	// single forward playback
	NONE      = 0,
	// repeat forward
	FORWARD   = 1,
	// repeat backward
	REVERSE   = 2,
	// repeat forward and backward
	PING_PONG = 3,
}

// The scope of a TOC.
TocScope :: enum c.int {
	// global TOC representing all selectable options
	//     (this is what applications are usually interested in)
	GLOBAL  = 1,
	// TOC for the currently active/selected stream
	//     (this is a TOC representing the current stream from start to EOS,
	//     and is what a TOC writer / muxer is usually interested in; it will
	//     usually be a subset of the global TOC, e.g. just the chapters of
	//     the current title, or the chapters selected for playback from the
	//     current title)
	CURRENT = 2,
}

// Tracing record will contain fields that contain a measured value or extra
// meta-data. One such meta data are values that tell where a measurement was
// taken. This enumerating declares to which scope such a meta data field
// relates to. If it is e.g. %GST_TRACER_VALUE_SCOPE_PAD, then each of the log
// events may contain values for different #GstPads.
TracerValueScope :: enum c.int {
	// the value is related to the process
	PROCESS = 0,
	// the value is related to a thread
	THREAD  = 1,
	// the value is related to an #GstElement
	ELEMENT = 2,
	// the value is related to a #GstPad
	PAD     = 3,
}

// The probability of the typefind function. Higher values have more certainty
// in doing a reliable typefind.
TypeFindProbability :: enum c.int {
	// type undetected.
	NONE           = 0,
	// unlikely typefind.
	MINIMUM        = 1,
	// possible type detected.
	POSSIBLE       = 50,
	// likely a type was detected.
	LIKELY         = 80,
	// nearly certain that a type was detected.
	NEARLY_CERTAIN = 99,
	// very certain a type was detected.
	MAXIMUM        = 100,
}

// Different URI-related errors that can occur.
URIError :: enum c.int {
	// The protocol is not supported
	UNSUPPORTED_PROTOCOL = 0,
	// There was a problem with the URI
	BAD_URI              = 1,
	// Could not set or change the URI because the
	//     URI handler was in a state where that is not possible or not permitted
	BAD_STATE            = 2,
	// There was a problem with the entity that
	//     the URI references
	BAD_REFERENCE        = 3,
}

// The different types of URI direction.
URIType :: enum c.int {
	// The URI direction is unknown
	UNKNOWN = 0,
	// The URI is a consumer.
	SINK    = 1,
	// The URI is a producer.
	SRC     = 2,
}

// Flags for allocators.
AllocatorFlags_Flag :: enum c.int {
	// The allocator has a custom alloc function.
	//    Only elements designed to work with this allocator should be using it,
	//    other elements should ignore it from allocation propositions.
	//    This implies %GST_ALLOCATOR_FLAG_NO_COPY.
	CUSTOM_ALLOC = 4,
	// When copying a #GstMemory allocated with this allocator, the copy will
	// instead be allocated using the default allocator. Use this when allocating a
	// new memory is an heavy opperation that should only be done with a
	// #GstBufferPool for example.
	NO_COPY      = 5,
	// first flag that can be used for custom purposes
	LAST         = 20,
}
AllocatorFlags :: bit_set[AllocatorFlags_Flag;c.uint]

// GstBinFlags are a set of flags specific to bins. Most are set/used
// internally. They can be checked using the GST_OBJECT_FLAG_IS_SET() macro,
// and (un)set using GST_OBJECT_FLAG_SET() and GST_OBJECT_FLAG_UNSET().
BinFlags_Flag :: enum c.int {
	// Don't resync a state change when elements are added or linked in the bin
	NO_RESYNC     = 14,
	// Indicates whether the bin can handle elements that add/remove source pads
	// at any point in time without first posting a no-more-pads signal.
	STREAMS_AWARE = 15,
	// The last enum in the series of flags for bins. Derived classes can use this
	// as first value in a list of flags.
	LAST          = 19,
}
BinFlags :: bit_set[BinFlags_Flag;c.uint]

// A set of flags that can be provided to the gst_buffer_copy_into()
// function to specify which items should be copied.
BufferCopyFlags_Flag :: enum c.int {
	// flag indicating that buffer flags should be copied
	FLAGS      = 0,
	// flag indicating that buffer pts, dts,
	//   duration, offset and offset_end should be copied
	TIMESTAMPS = 1,
	// flag indicating that buffer meta should be
	//   copied
	META       = 2,
	// flag indicating that buffer memory should be reffed
	//   and appended to already existing memory. Unless the memory is marked as
	//   NO_SHARE, no actual copy of the memory is made but it is simply reffed.
	//   Add @GST_BUFFER_COPY_DEEP to force a real copy.
	MEMORY     = 3,
	// flag indicating that buffer memory should be
	//   merged
	MERGE      = 4,
	// flag indicating that memory should always be copied instead of reffed
	DEEP       = 5,
}
BufferCopyFlags :: bit_set[BufferCopyFlags_Flag;c.uint]
BufferCopyFlags_NONE :: BufferCopyFlags{}

// A set of buffer flags used to describe properties of a #GstBuffer.
BufferFlags_Flag :: enum c.int {
	// the buffer is live data and should be discarded in
	//                                 the PAUSED state.
	LIVE          = 4,
	// the buffer contains data that should be dropped
	//                                 because it will be clipped against the segment
	//                                 boundaries or because it does not contain data
	//                                 that should be shown to the user.
	DECODE_ONLY   = 5,
	// the buffer marks a data discontinuity in the stream.
	//                                 This typically occurs after a seek or a dropped buffer
	//                                 from a live or network source.
	DISCONT       = 6,
	// the buffer timestamps might have a discontinuity
	//                                 and this buffer is a good point to resynchronize.
	RESYNC        = 7,
	// the buffer data is corrupted.
	CORRUPTED     = 8,
	// the buffer contains a media specific marker. for
	//                                 video this is the end of a frame boundary, for audio
	//                                 this is the start of a talkspurt. for RTP
	//                                 packets this matches the marker flag in the
	//                                 RTP packet header.
	MARKER        = 9,
	// the buffer contains header information that is
	//                                 needed to decode the following data.
	HEADER        = 10,
	// the buffer has been created to fill a gap in the
	//                                 stream and contains media neutral data (elements can
	//                                 switch to optimized code path that ignores the buffer
	//                                 content).
	GAP           = 11,
	// the buffer can be dropped without breaking the
	//                                 stream, for example to reduce bandwidth.
	DROPPABLE     = 12,
	// this unit cannot be decoded independently.
	DELTA_UNIT    = 13,
	// this flag is set when memory of the buffer
	//                                 is added/removed
	TAG_MEMORY    = 14,
	// Elements which write to disk or permanent storage should ensure the data
	// is synced after writing the contents of this buffer.
	SYNC_AFTER    = 15,
	// This buffer is important and should not be dropped.
	//
	// This can be used to mark important buffers, e.g. to flag RTP packets
	// carrying keyframes or codec setup data for RTP Forward Error Correction
	// purposes, or to prevent still video frames from being dropped by elements
	// due to QoS.
	NON_DROPPABLE = 16,
	// additional media specific flags can be added starting from
	//                                 this flag.
	LAST          = 20,
}
BufferFlags :: bit_set[BufferFlags_Flag;c.uint]

// Additional flags to control the allocation of a buffer
BufferPoolAcquireFlags_Flag :: enum c.int {
	// buffer is keyframe
	KEY_UNIT = 0,
	// when the bufferpool is empty, acquire_buffer
	// will by default block until a buffer is released into the pool again. Setting
	// this flag makes acquire_buffer return #GST_FLOW_EOS instead of blocking.
	DONTWAIT = 1,
	// buffer is discont
	DISCONT  = 2,
	// last flag, subclasses can use private flags
	//    starting from this value.
	LAST     = 16,
}
BufferPoolAcquireFlags :: bit_set[BufferPoolAcquireFlags_Flag;c.uint]
BufferPoolAcquireFlags_NONE :: BufferPoolAcquireFlags{}

// The standard flags that a bus may have.
BusFlags_Flag :: enum c.int {
	// The bus is currently dropping all messages
	FLUSHING  = 4,
	// offset to define more flags
	FLAG_LAST = 5,
}
BusFlags :: bit_set[BusFlags_Flag;c.uint]

// Extra flags for a caps.
CapsFlags_Flag :: enum c.int {
	// Caps has no specific content, but can contain
	//    anything.
	ANY = 4,
}
CapsFlags :: bit_set[CapsFlags_Flag;c.uint]

// The capabilities of this clock
ClockFlags_Flag :: enum c.int {
	// clock can do a single sync timeout request
	CAN_DO_SINGLE_SYNC    = 4,
	// clock can do a single async timeout request
	CAN_DO_SINGLE_ASYNC   = 5,
	// clock can do sync periodic timeout requests
	CAN_DO_PERIODIC_SYNC  = 6,
	// clock can do async periodic timeout callbacks
	CAN_DO_PERIODIC_ASYNC = 7,
	// clock's resolution can be changed
	CAN_SET_RESOLUTION    = 8,
	// clock can be slaved to a master clock
	CAN_SET_MASTER        = 9,
	// clock needs to be synced before it can be used
	NEEDS_STARTUP_SYNC    = 10,
	// subclasses can add additional flags starting from this flag
	LAST                  = 12,
}
ClockFlags :: bit_set[ClockFlags_Flag;c.uint]

// These are some terminal style flags you can use when creating your
// debugging categories to make them stand out in debugging output.
DebugColorFlags_Flag :: enum c.int {
	// Use red as foreground color.
	FG_RED    = 0,
	// Use green as foreground color.
	FG_GREEN  = 1,
	// Use blue as foreground color.
	FG_BLUE   = 2,
	// Use red as background color.
	BG_RED    = 4,
	// Use green as background color.
	BG_GREEN  = 5,
	// Use blue as background color.
	BG_BLUE   = 6,
	// Make the output bold.
	BOLD      = 8,
	// Underline the output.
	UNDERLINE = 9,
}
DebugColorFlags :: bit_set[DebugColorFlags_Flag;c.uint]
DebugColorFlags_FG_BLACK :: DebugColorFlags{}
DebugColorFlags_FG_YELLOW :: DebugColorFlags{.FG_RED, .FG_GREEN}
DebugColorFlags_FG_MAGENTA :: DebugColorFlags{.FG_RED, .FG_BLUE}
DebugColorFlags_FG_CYAN :: DebugColorFlags{.FG_GREEN, .FG_BLUE}
DebugColorFlags_FG_WHITE :: DebugColorFlags{.FG_RED, .FG_GREEN, .FG_BLUE}
DebugColorFlags_BG_BLACK :: DebugColorFlags{}
DebugColorFlags_BG_YELLOW :: DebugColorFlags{.BG_RED, .BG_GREEN}
DebugColorFlags_BG_MAGENTA :: DebugColorFlags{.BG_RED, .BG_BLUE}
DebugColorFlags_BG_CYAN :: DebugColorFlags{.BG_GREEN, .BG_BLUE}
DebugColorFlags_BG_WHITE :: DebugColorFlags{.BG_RED, .BG_GREEN, .BG_BLUE}

// Available details for pipeline graphs produced by GST_DEBUG_BIN_TO_DOT_FILE()
// and GST_DEBUG_BIN_TO_DOT_FILE_WITH_TS().
DebugGraphDetails_Flag :: enum c.int {
	// show caps-name on edges
	MEDIA_TYPE         = 0,
	// show caps-details on edges
	CAPS_DETAILS       = 1,
	// show modified parameters on
	//                                           elements
	NON_DEFAULT_PARAMS = 2,
	// show element states
	STATES             = 3,
	// show full element parameter values even
	//                                    if they are very long
	FULL_PARAMS        = 4,
}
DebugGraphDetails :: bit_set[DebugGraphDetails_Flag;c.uint]
DebugGraphDetails_ALL :: DebugGraphDetails {
	.MEDIA_TYPE,
	.CAPS_DETAILS,
	.NON_DEFAULT_PARAMS,
	.STATES,
}
DebugGraphDetails_VERBOSE :: c.uint(0xffffffff)

// The standard flags that an element may have.
ElementFlags_Flag :: enum c.int {
	// ignore state changes from parent
	LOCKED_STATE  = 4,
	// the element is a sink
	SINK          = 5,
	// the element is a source.
	SOURCE        = 6,
	// the element can provide a clock
	PROVIDE_CLOCK = 7,
	// the element requires a clock
	REQUIRE_CLOCK = 8,
	// the element can use an index
	INDEXABLE     = 9,
	// offset to define more flags
	LAST          = 14,
}
ElementFlags :: bit_set[ElementFlags_Flag;c.uint]

// #GstEventTypeFlags indicate the aspects of the different #GstEventType
// values. You can get the type flags of a #GstEventType with the
// gst_event_type_get_flags() function.
EventTypeFlags_Flag :: enum c.int {
	// Set if the event can travel upstream.
	UPSTREAM     = 0,
	// Set if the event can travel downstream.
	DOWNSTREAM   = 1,
	// Set if the event should be serialized with data
	//                               flow.
	SERIALIZED   = 2,
	// Set if the event is sticky on the pads.
	STICKY       = 3,
	// Multiple sticky events can be on a pad, each
	//                               identified by the event name.
	STICKY_MULTI = 4,
}
EventTypeFlags :: bit_set[EventTypeFlags_Flag;c.uint]

// The different flags that can be set on #GST_EVENT_GAP events. See
// gst_event_set_gap_flags() for details.
GapFlags_Flag :: enum c.int {
	// The #GST_EVENT_GAP signals missing data,
	//    for example because of packet loss.
	DATA = 0,
}
GapFlags :: bit_set[GapFlags_Flag;c.uint]

// Flags used when locking miniobjects
LockFlags_Flag :: enum c.int {
	// lock for read access
	READ      = 0,
	// lock for write access
	WRITE     = 1,
	// lock for exclusive access
	EXCLUSIVE = 2,
	// first flag that can be used for custom purposes
	LAST      = 8,
}
LockFlags :: bit_set[LockFlags_Flag;c.uint]

// Flags to control the behavior of a #GstLogContext.
LogContextFlags_Flag :: enum c.int {
	// Enable message throttling/deduplication. This
	//  makes the context track which messages have been logged already based on
	//  their message hash, and only log them once (or periodically if an
	//  interval is set). Without this flag, all messages will be logged regardless
	//  of whether they've been logged before.
	THROTTLE = 0,
}
LogContextFlags :: bit_set[LogContextFlags_Flag;c.uint]
LogContextFlags_NONE :: LogContextFlags{}

// Flags to control how the message hash is calculated in a #GstLogContext.
// The message hash is used to determine if a message is a duplicate of a previously
// logged message.
LogContextHashFlags_Flag :: enum c.int {
	// Ignore object pointer or object ID when calculating message hash
	IGNORE_OBJECT   = 0,
	// Ignore the "format" part of the debug
	// log message
	IGNORE_FORMAT   = 1,
	// Ignore file name when calculating message hash
	IGNORE_FILE     = 2,
	// Use line number when calculating message hash (not used by default)
	USE_LINE_NUMBER = 3,
	// Use the arguments part of the string message (not used by default)
	USE_STRING_ARGS = 4,
}
LogContextHashFlags :: bit_set[LogContextHashFlags_Flag;c.uint]
LogContextHashFlags_DEFAULT :: LogContextHashFlags{}

// Flags used when mapping memory
MapFlags_Flag :: enum c.int {
	// map for read access
	READ       = 0,
	// map for write access
	WRITE      = 1,
	// Take another reference of the memory and store it in the GstMapInfo. This
	// makes sure that the memory stays valid  while it is mapped and
	// automatically unrefs it on unmap.
	REF_MEMORY = 8,
	// first flag that can be used for custom purposes
	FLAG_LAST  = 16,
}
MapFlags :: bit_set[MapFlags_Flag;c.uint]

// Flags for wrapped memory.
MemoryFlags_Flag :: enum c.int {
	// memory is readonly. It is not allowed to map the
	// memory with #GST_MAP_WRITE.
	READONLY              = 1,
	// memory must not be shared. Copies will have to be
	// made when this memory needs to be shared between buffers. (DEPRECATED:
	// do not use in new code, instead you should create a custom GstAllocator for
	// memory pooling instead of relying on the GstBuffer they were originally
	// attached to.)
	NO_SHARE              = 4,
	// the memory prefix is filled with 0 bytes
	ZERO_PREFIXED         = 5,
	// the memory padding is filled with 0 bytes
	ZERO_PADDED           = 6,
	// the memory is physically
	// contiguous. (Since: 1.2)
	PHYSICALLY_CONTIGUOUS = 7,
	// the memory can't be mapped via
	// gst_memory_map() without any preconditions. (Since: 1.2)
	NOT_MAPPABLE          = 8,
	// first flag that can be used for custom purposes
	LAST                  = 20,
}
MemoryFlags :: bit_set[MemoryFlags_Flag;c.uint]

// The different message types that are available.
MessageType_Flag :: enum c.int {
	// end-of-stream reached in a pipeline. The application will
	// only receive this message in the PLAYING state and every time it sets a
	// pipeline to PLAYING that is in the EOS state. The application can perform a
	// flushing seek in the pipeline, which will undo the EOS state again.
	EOS              = 0,
	// an error occurred. When the application receives an error
	// message it should stop playback of the pipeline and not assume that more
	// data will be played. It is possible to specify a redirection url to the error
	// messages by setting a `redirect-location` field into the error message, application
	// or high level bins might use the information as required.
	ERROR            = 1,
	// a warning occurred.
	WARNING          = 2,
	// an info message occurred
	INFO             = 3,
	// a tag was found.
	TAG              = 4,
	// the pipeline is buffering. When the application
	// receives a buffering message in the PLAYING state for a non-live pipeline it
	// must PAUSE the pipeline until the buffering completes, when the percentage
	// field in the message is 100%. For live pipelines, no action must be
	// performed and the buffering percentage can be used to inform the user about
	// the progress.
	BUFFERING        = 5,
	// a state change happened
	STATE_CHANGED    = 6,
	// an element changed state in a streaming thread.
	// This message is deprecated.
	STATE_DIRTY      = 7,
	// a stepping operation finished.
	STEP_DONE        = 8,
	// an element notifies its capability of providing
	//                             a clock. This message is used internally and
	//                             never forwarded to the application.
	CLOCK_PROVIDE    = 9,
	// The current clock as selected by the pipeline became
	//                          unusable. The pipeline will select a new clock on
	//                          the next PLAYING state change. The application
	//                          should set the pipeline to PAUSED and back to
	//                          PLAYING when this message is received.
	CLOCK_LOST       = 10,
	// a new clock was selected in the pipeline.
	NEW_CLOCK        = 11,
	// the structure of the pipeline changed. This
	// message is used internally and never forwarded to the application.
	STRUCTURE_CHANGE = 12,
	// status about a stream, emitted when it starts,
	//                             stops, errors, etc..
	STREAM_STATUS    = 13,
	// message posted by the application, possibly
	//                           via an application-specific element.
	APPLICATION      = 14,
	// element-specific message, see the specific element's
	//                       documentation
	ELEMENT          = 15,
	// pipeline started playback of a segment. This
	// message is used internally and never forwarded to the application.
	SEGMENT_START    = 16,
	// pipeline completed playback of a segment. This
	// message is forwarded to the application after all elements that posted
	// @GST_MESSAGE_SEGMENT_START posted a GST_MESSAGE_SEGMENT_DONE message.
	SEGMENT_DONE     = 17,
	// The duration of a pipeline changed. The
	// application can get the new duration with a duration query.
	DURATION_CHANGED = 18,
	// Posted by elements when their latency changes. The
	// application should recalculate and distribute a new latency.
	LATENCY          = 19,
	// Posted by elements when they start an ASYNC
	// #GstStateChange. This message is not forwarded to the application but is used
	// internally.
	ASYNC_START      = 20,
	// Posted by elements when they complete an ASYNC
	// #GstStateChange. The application will only receive this message from the toplevel
	// pipeline.
	ASYNC_DONE       = 21,
	// Posted by elements when they want the pipeline to
	// change state. This message is a suggestion to the application which can
	// decide to perform the state change on (part of) the pipeline.
	REQUEST_STATE    = 22,
	// A stepping operation was started.
	STEP_START       = 23,
	// A buffer was dropped or an element changed its processing
	// strategy for Quality of Service reasons.
	QOS              = 24,
	// A progress message.
	PROGRESS         = 25,
	// A new table of contents (TOC) was found or previously found TOC
	// was updated.
	TOC              = 26,
	// Message to request resetting the pipeline's
	//     running time from the pipeline. This is an internal message which
	//     applications will likely never receive.
	RESET_TIME       = 27,
	// Message indicating start of a new stream. Useful
	//     e.g. when using playbin in gapless playback mode, to get notified when
	//     the next title actually starts playing (which will be some time after
	//     the URI for the next title has been set).
	STREAM_START     = 28,
	// Message indicating that an element wants a specific context (Since: 1.2)
	NEED_CONTEXT     = 29,
	// Message indicating that an element created a context (Since: 1.2)
	HAVE_CONTEXT     = 30,
	// Message is an extended message type (see below).
	//     These extended message IDs can't be used directly with mask-based API
	//     like gst_bus_poll() or gst_bus_timed_pop_filtered(), but you can still
	//     filter for GST_MESSAGE_EXTENDED and then check the result for the
	//     specific type. (Since: 1.4)
	EXTENDED         = 31,
}
MessageType :: bit_set[MessageType_Flag;c.uint]
MessageType_UNKNOWN :: MessageType{}
MessageType_DEVICE_ADDED :: MessageType{.EOS, .EXTENDED}
MessageType_DEVICE_REMOVED :: MessageType{.ERROR, .EXTENDED}
MessageType_PROPERTY_NOTIFY :: MessageType{.EOS, .ERROR, .EXTENDED}
MessageType_STREAM_COLLECTION :: MessageType{.WARNING, .EXTENDED}
MessageType_STREAMS_SELECTED :: MessageType{.EOS, .WARNING, .EXTENDED}
MessageType_REDIRECT :: MessageType{.ERROR, .WARNING, .EXTENDED}
MessageType_DEVICE_CHANGED :: MessageType{.EOS, .ERROR, .WARNING, .EXTENDED}
MessageType_INSTANT_RATE_REQUEST :: MessageType{.INFO, .EXTENDED}
MessageType_DEVICE_MONITOR_STARTED :: MessageType{.EOS, .INFO, .EXTENDED}
MessageType_ANY :: MessageType {
	.EOS,
	.ERROR,
	.WARNING,
	.INFO,
	.TAG,
	.BUFFERING,
	.STATE_CHANGED,
	.STATE_DIRTY,
	.STEP_DONE,
	.CLOCK_PROVIDE,
	.CLOCK_LOST,
	.NEW_CLOCK,
	.STRUCTURE_CHANGE,
	.STREAM_STATUS,
	.APPLICATION,
	.ELEMENT,
	.SEGMENT_START,
	.SEGMENT_DONE,
	.DURATION_CHANGED,
	.LATENCY,
	.ASYNC_START,
	.ASYNC_DONE,
	.REQUEST_STATE,
	.STEP_START,
	.QOS,
	.PROGRESS,
	.TOC,
	.RESET_TIME,
	.STREAM_START,
	.NEED_CONTEXT,
	.HAVE_CONTEXT,
	.EXTENDED,
}

// Extra metadata flags.
MetaFlags_Flag :: enum c.int {
	// metadata should not be modified
	READONLY = 0,
	// metadata is managed by a bufferpool
	POOLED   = 1,
	// metadata should not be removed
	LOCKED   = 2,
	// additional flags can be added starting from this flag.
	LAST     = 16,
}
MetaFlags :: bit_set[MetaFlags_Flag;c.uint]
MetaFlags_NONE :: MetaFlags{}

// Flags for the mini object
MiniObjectFlags_Flag :: enum c.int {
	// the object can be locked and unlocked with
	// gst_mini_object_lock() and gst_mini_object_unlock().
	LOCKABLE      = 0,
	// the object is permanently locked in
	// READONLY mode. Only read locks can be performed on the object.
	LOCK_READONLY = 1,
	// the object is expected to stay alive
	// even after gst_deinit() has been called and so should be ignored by leak
	// detection tools. (Since: 1.10)
	MAY_BE_LEAKED = 2,
	// first flag that can be used by subclasses.
	LAST          = 4,
}
MiniObjectFlags :: bit_set[MiniObjectFlags_Flag;c.uint]

// The standard flags that an gstobject may have.
ObjectFlags_Flag :: enum c.int {
	// the object is expected to stay alive even
	// after gst_deinit() has been called and so should be ignored by leak
	// detection tools. (Since: 1.10)
	MAY_BE_LEAKED = 0,
	// Flag that's set when the object has been constructed. This can be used by
	// API such as base class setters to differentiate between the case where
	// they're called from a subclass's instance init function (and where the
	// object isn't fully constructed yet, and so one shouldn't do anything but
	// set values in the instance structure), and the case where the object is
	// constructed.
	CONSTRUCTED   = 1,
	// subclasses can add additional flags starting from this flag
	LAST          = 4,
}
ObjectFlags :: bit_set[ObjectFlags_Flag;c.uint]

// Pad state flags
PadFlags_Flag :: enum c.int {
	// is dataflow on a pad blocked
	BLOCKED          = 4,
	// is pad flushing
	FLUSHING         = 5,
	// is pad in EOS state
	EOS              = 6,
	// is pad currently blocking on a buffer or event
	BLOCKING         = 7,
	// ensure that there is a parent object before calling
	//                       into the pad callbacks.
	NEED_PARENT      = 8,
	// the pad should be reconfigured/renegotiated.
	//                            The flag has to be unset manually after
	//                            reconfiguration happened.
	NEED_RECONFIGURE = 9,
	// the pad has pending events
	PENDING_EVENTS   = 10,
	// the pad is using fixed caps. This means that
	//     once the caps are set on the pad, the default caps query function
	//     will only return those caps.
	FIXED_CAPS       = 11,
	// the default event and query handler will forward
	//                      all events and queries to the internally linked pads
	//                      instead of discarding them.
	PROXY_CAPS       = 12,
	// the default query handler will forward
	//                      allocation queries to the internally linked pads
	//                      instead of discarding them.
	PROXY_ALLOCATION = 13,
	// the default query handler will forward
	//                      scheduling queries to the internally linked pads
	//                      instead of discarding them.
	PROXY_SCHEDULING = 14,
	// the default accept-caps handler will check
	//                      it the caps intersect the query-caps result instead
	//                      of checking for a subset. This is interesting for
	//                      parsers that can accept incompletely specified caps.
	ACCEPT_INTERSECT = 15,
	// the default accept-caps handler will use
	//                      the template pad caps instead of query caps to
	//                      compare with the accept caps. Use this in combination
	//                      with %GST_PAD_FLAG_ACCEPT_INTERSECT. (Since: 1.6)
	ACCEPT_TEMPLATE  = 16,
	// offset to define more flags
	LAST             = 20,
}
PadFlags :: bit_set[PadFlags_Flag;c.uint]

// The amount of checking to be done when linking pads. @GST_PAD_LINK_CHECK_CAPS
// and @GST_PAD_LINK_CHECK_TEMPLATE_CAPS are mutually exclusive. If both are
// specified, expensive but safe @GST_PAD_LINK_CHECK_CAPS are performed.
//
// > Only disable some of the checks if you are 100% certain you know the link
// > will not fail because of hierarchy/caps compatibility failures. If uncertain,
// > use the default checks (%GST_PAD_LINK_CHECK_DEFAULT) or the regular methods
// > for linking the pads.
PadLinkCheck_Flag :: enum c.int {
	// Check the pads have same parents/grandparents.
	//   Could be omitted if it is already known that the two elements that own the
	//   pads are in the same bin.
	HIERARCHY      = 0,
	// Check if the pads are compatible by using
	//   their template caps. This is much faster than @GST_PAD_LINK_CHECK_CAPS, but
	//   would be unsafe e.g. if one pad has %GST_CAPS_ANY.
	TEMPLATE_CAPS  = 1,
	// Check if the pads are compatible by comparing the
	//   caps returned by gst_pad_query_caps().
	CAPS           = 2,
	// Disables pushing a reconfigure event when pads are
	//   linked.
	NO_RECONFIGURE = 3,
}
PadLinkCheck :: bit_set[PadLinkCheck_Flag;c.uint]
PadLinkCheck_NOTHING :: PadLinkCheck{}
PadLinkCheck_DEFAULT :: PadLinkCheck{.HIERARCHY, .CAPS}

// The different probing types that can occur. When either one of
// @GST_PAD_PROBE_TYPE_IDLE or @GST_PAD_PROBE_TYPE_BLOCK is used, the probe will be a
// blocking probe.
PadProbeType_Flag :: enum c.int {
	// probe idle pads and block while the callback is called
	IDLE             = 0,
	// probe and block pads
	BLOCK            = 1,
	// probe buffers
	BUFFER           = 4,
	// probe buffer lists
	BUFFER_LIST      = 5,
	// probe downstream events
	EVENT_DOWNSTREAM = 6,
	// probe upstream events
	EVENT_UPSTREAM   = 7,
	// probe flush events. This probe has to be
	//     explicitly enabled and is not included in the
	//     @@GST_PAD_PROBE_TYPE_EVENT_DOWNSTREAM or
	//     @@GST_PAD_PROBE_TYPE_EVENT_UPSTREAM probe types.
	EVENT_FLUSH      = 8,
	// probe downstream queries
	QUERY_DOWNSTREAM = 9,
	// probe upstream queries
	QUERY_UPSTREAM   = 10,
	// probe push
	PUSH             = 12,
	// probe pull
	PULL             = 13,
}
PadProbeType :: bit_set[PadProbeType_Flag;c.uint]
PadProbeType_INVALID :: PadProbeType{}
PadProbeType_BLOCKING :: PadProbeType{.IDLE, .BLOCK}
PadProbeType_DATA_DOWNSTREAM :: PadProbeType{.BUFFER, .BUFFER_LIST, .EVENT_DOWNSTREAM}
PadProbeType_DATA_BOTH :: PadProbeType{.BUFFER, .BUFFER_LIST, .EVENT_DOWNSTREAM, .EVENT_UPSTREAM}
PadProbeType_BLOCK_DOWNSTREAM :: PadProbeType{.BLOCK, .BUFFER, .BUFFER_LIST, .EVENT_DOWNSTREAM}
PadProbeType_BLOCK_UPSTREAM :: PadProbeType{.BLOCK, .EVENT_UPSTREAM}
PadProbeType_EVENT_BOTH :: PadProbeType{.EVENT_DOWNSTREAM, .EVENT_UPSTREAM}
PadProbeType_QUERY_BOTH :: PadProbeType{.QUERY_DOWNSTREAM, .QUERY_UPSTREAM}
PadProbeType_ALL_BOTH :: PadProbeType {
	.BUFFER,
	.BUFFER_LIST,
	.EVENT_DOWNSTREAM,
	.EVENT_UPSTREAM,
	.QUERY_DOWNSTREAM,
	.QUERY_UPSTREAM,
}
PadProbeType_SCHEDULING :: PadProbeType{.PUSH, .PULL}

// Flags for the padtemplate
PadTemplateFlags_Flag :: enum c.int {
	// first flag that can be used by subclasses.
	LAST = 8,
}
PadTemplateFlags :: bit_set[PadTemplateFlags_Flag;c.uint]

// Parsing options.
ParseFlags_Flag :: enum c.int {
	// Always return %NULL when an error occurs
	//     (default behaviour is to return partially constructed bins or elements
	//      in some cases)
	FATAL_ERRORS           = 0,
	// If a bin only has a single element,
	//     just return the element.
	NO_SINGLE_ELEMENT_BINS = 1,
	// If more than one toplevel element is described
	//     by the pipeline description string, put them in a #GstBin instead of a
	//     #GstPipeline. (Since: 1.10)
	PLACE_IN_BIN           = 2,
}
ParseFlags :: bit_set[ParseFlags_Flag;c.uint]
ParseFlags_NONE :: ParseFlags{}

// Pipeline flags
PipelineFlags_Flag :: enum c.int {
	// this pipeline works with a fixed clock
	FIXED_CLOCK = 19,
	// offset to define more flags
	LAST        = 23,
}
PipelineFlags :: bit_set[PipelineFlags_Flag;c.uint]

PluginAPIFlags_Flag :: enum c.int {
	// Ignore enum members when generating
	//   the plugins cache. This is useful if the members of the enum are generated
	//   dynamically, in order not to expose incorrect documentation to the end user.
	MEMBERS = 0,
}
PluginAPIFlags :: bit_set[PluginAPIFlags_Flag;c.uint]

// Flags used in connection with gst_plugin_add_dependency().
PluginDependencyFlags_Flag :: enum c.int {
	// recurse into subdirectories
	RECURSE                   = 0,
	// use paths
	//         argument only if none of the environment variables is set
	PATHS_ARE_DEFAULT_ONLY    = 1,
	// interpret
	//         filename argument as filter suffix and check all matching files in
	//         the directory
	FILE_NAME_IS_SUFFIX       = 2,
	// interpret
	//         filename argument as filter prefix and check all matching files in
	//         the directory. Since: 1.8.
	FILE_NAME_IS_PREFIX       = 3,
	// interpret
	//   non-absolute paths as relative to the main executable directory. Since
	//   1.14.
	PATHS_ARE_RELATIVE_TO_EXE = 4,
}
PluginDependencyFlags :: bit_set[PluginDependencyFlags_Flag;c.uint]
PluginDependencyFlags_NONE :: PluginDependencyFlags{}

// The plugin loading state
PluginFlags_Flag :: enum c.int {
	// Temporarily loaded plugins
	CACHED      = 4,
	// The plugin won't be scanned (again)
	BLACKLISTED = 5,
}
PluginFlags :: bit_set[PluginFlags_Flag;c.uint]

// #GstQueryTypeFlags indicate the aspects of the different #GstQueryType
// values. You can get the type flags of a #GstQueryType with the
// gst_query_type_get_flags() function.
QueryTypeFlags_Flag :: enum c.int {
	// Set if the query can travel upstream.
	UPSTREAM   = 0,
	// Set if the query can travel downstream.
	DOWNSTREAM = 1,
	// Set if the query should be serialized with data
	//                               flow.
	SERIALIZED = 2,
}
QueryTypeFlags :: bit_set[QueryTypeFlags_Flag;c.uint]

// The different scheduling flags.
SchedulingFlags_Flag :: enum c.int {
	// if seeking is possible
	SEEKABLE          = 0,
	// if sequential access is recommended
	SEQUENTIAL        = 1,
	// if bandwidth is limited and buffering possible (since 1.2)
	BANDWIDTH_LIMITED = 2,
}
SchedulingFlags :: bit_set[SchedulingFlags_Flag;c.uint]

// Flags to be used with gst_element_seek() or gst_event_new_seek(). All flags
// can be used together.
//
// A non flushing seek might take some time to perform as the currently
// playing data in the pipeline will not be cleared.
//
// An accurate seek might be slower for formats that don't have any indexes
// or timestamp markers in the stream. Specifying this flag might require a
// complete scan of the file in those cases.
//
// When performing a segment seek: after the playback of the segment completes,
// no EOS will be emitted by the element that performed the seek, but a
// %GST_MESSAGE_SEGMENT_DONE message will be posted on the bus by the element.
// When this message is posted, it is possible to send a new seek event to
// continue playback. With this seek method it is possible to perform seamless
// looping or simple linear editing.
//
// When only changing the playback rate and not the direction, the
// %GST_SEEK_FLAG_INSTANT_RATE_CHANGE flag can be used for a non-flushing seek
// to signal that the rate change should be applied immediately. This requires
// special support in the seek handlers (e.g. demuxers) and any elements
// synchronizing to the clock, and in general can't work in all cases (for example
// UDP streaming where the delivery rate is controlled by a remote server). The
// instant-rate-change mode supports changing the trickmode-related GST_SEEK_ flags,
// but can't be used in conjunction with other seek flags that affect the new
// playback position - as the playback position will not be changing.
//
// When doing fast forward (rate > 1.0) or fast reverse (rate < -1.0) trickmode
// playback, the %GST_SEEK_FLAG_TRICKMODE flag can be used to instruct decoders
// and demuxers to adjust the playback rate by skipping frames. This can improve
// performance and decrease CPU usage because not all frames need to be decoded.
//
// Beyond that, the %GST_SEEK_FLAG_TRICKMODE_KEY_UNITS flag can be used to
// request that decoders skip all frames except key units, and
// %GST_SEEK_FLAG_TRICKMODE_NO_AUDIO flags can be used to request that audio
// decoders do no decoding at all, and simple output silence.
//
// The %GST_SEEK_FLAG_SNAP_BEFORE flag can be used to snap to the previous
// relevant location, and the %GST_SEEK_FLAG_SNAP_AFTER flag can be used to
// select the next relevant location. If %GST_SEEK_FLAG_KEY_UNIT is specified,
// the relevant location is a keyframe. If both flags are specified, the nearest
// of these locations will be selected. If none are specified, the implementation is
// free to select whichever it wants.
//
// The before and after here are in running time, so when playing backwards,
// the next location refers to the one that will played in next, and not the
// one that is located after in the actual source stream.
//
// Also see part-seeking.txt in the GStreamer design documentation for more
// details on the meaning of these flags and the behaviour expected of
// elements that handle them.
SeekFlags_Flag :: enum c.int {
	// flush pipeline
	FLUSH                       = 0,
	// accurate position is requested, this might
	//                     be considerably slower for some formats.
	ACCURATE                    = 1,
	// seek to the nearest keyframe. This might be
	//                     faster but less accurate.
	KEY_UNIT                    = 2,
	// perform a segment seek.
	SEGMENT                     = 3,
	// when doing fast forward or fast reverse playback, allow
	//                     elements to skip frames instead of generating all
	//                     frames. (Since: 1.6)
	TRICKMODE                   = 4,
	// go to a location before the requested position,
	//                     if %GST_SEEK_FLAG_KEY_UNIT this means the keyframe at or before
	//                     the requested position the one at or before the seek target.
	SNAP_BEFORE                 = 5,
	// go to a location after the requested position,
	//                     if %GST_SEEK_FLAG_KEY_UNIT this means the keyframe at of after the
	//                     requested position.
	SNAP_AFTER                  = 6,
	// when doing fast forward or fast reverse
	//                     playback, request that elements only decode keyframes
	//                     and skip all other content, for formats that have
	//                     keyframes. (Since: 1.6)
	TRICKMODE_KEY_UNITS         = 7,
	// when doing fast forward or fast reverse
	//                     playback, request that audio decoder elements skip
	//                     decoding and output only gap events or silence. (Since: 1.6)
	TRICKMODE_NO_AUDIO          = 8,
	// When doing fast forward or fast reverse
	//                     playback, request that elements only decode keyframes and
	//                     forward predicted frames and skip all other content (for example
	//                     B-Frames), for formats that have keyframes and forward predicted
	//                     frames. (Since: 1.18)
	TRICKMODE_FORWARD_PREDICTED = 9,
	// Signals that a rate change should be
	//                     applied immediately. Only valid if start/stop position
	//                     are GST_CLOCK_TIME_NONE, the playback direction does not change
	//                     and the seek is not flushing. (Since: 1.18)
	INSTANT_RATE_CHANGE         = 10,
}
SeekFlags :: bit_set[SeekFlags_Flag;c.uint]
SeekFlags_NONE :: SeekFlags{}
SeekFlags_SNAP_NEAREST :: SeekFlags{.SNAP_BEFORE, .SNAP_AFTER}

// Flags for the GstSegment structure. Currently mapped to the corresponding
// values of the seek flags.
SegmentFlags_Flag :: enum c.int {
	// reset the pipeline running_time to the segment
	//                          running_time
	RESET                       = 0,
	// perform skip playback (Since: 1.6)
	TRICKMODE                   = 4,
	// send SEGMENT_DONE instead of EOS
	SEGMENT                     = 3,
	// Decode only keyframes, where
	//                                        possible (Since: 1.6)
	TRICKMODE_KEY_UNITS         = 7,
	// Decode only keyframes or forward
	//                                        predicted frames, where possible (Since: 1.18)
	TRICKMODE_FORWARD_PREDICTED = 9,
	// Do not decode any audio, where
	//                                        possible (Since: 1.6)
	TRICKMODE_NO_AUDIO          = 8,
}
SegmentFlags :: bit_set[SegmentFlags_Flag;c.uint]
SegmentFlags_NONE :: SegmentFlags{}

SerializeFlags_Flag :: enum c.int {
	// Serialize using the old format for
	//                                      nested structures.
	BACKWARD_COMPAT = 0,
	// Serialization fails if a value cannot be serialized instead of using
	// placeholder "NULL" value (e.g. pointers, objects).
	STRICT          = 1,
}
SerializeFlags :: bit_set[SerializeFlags_Flag;c.uint]
SerializeFlags_NONE :: SerializeFlags{}

StackTraceFlags_Flag :: enum c.int {
	// Try to retrieve as much information as possible,
	//                             including source information when getting the
	//                             stack trace
	FULL = 0,
}
StackTraceFlags :: bit_set[StackTraceFlags_Flag;c.uint]
StackTraceFlags_NONE :: StackTraceFlags{}

StreamFlags_Flag :: enum c.int {
	// This stream is a sparse stream (e.g. a subtitle
	//    stream), data may flow only in irregular intervals with large gaps in
	//    between.
	SPARSE   = 0,
	// This stream should be selected by default. This
	//    flag may be used by demuxers to signal that a stream should be selected
	//    by default in a playback scenario.
	SELECT   = 1,
	// This stream should not be selected by default.
	//    This flag may be used by demuxers to signal that a stream should not
	//    be selected by default in a playback scenario, but only if explicitly
	//    selected by the user (e.g. an audio track for the hard of hearing or
	//    a director's commentary track).
	UNSELECT = 2,
}
StreamFlags :: bit_set[StreamFlags_Flag;c.uint]
StreamFlags_NONE :: StreamFlags{}

// #GstStreamType describes a high level classification set for
// flows of data in #GstStream objects.
//
// Note that this is a flag, and therefore users should not assume it
// will be a single value. Do not use the equality operator for checking
// whether a stream is of a certain type.
StreamType_Flag :: enum c.int {
	// The stream is of unknown (unclassified) type.
	UNKNOWN   = 0,
	// The stream is of audio data
	AUDIO     = 1,
	// The stream carries video data
	VIDEO     = 2,
	// The stream is a muxed container type
	CONTAINER = 3,
	// The stream contains subtitle / subpicture data.
	TEXT      = 4,
	// The stream contains metadata.
	METADATA  = 5,
}
StreamType :: bit_set[StreamType_Flag;c.uint]

// Flag that describe the value. These flags help applications processing the
// logs to understand the values.
TracerValueFlags_Flag :: enum c.int {
	// the value is optional. When using this flag
	//   one need to have an additional boolean arg before this value in the
	//   var-args list passed to  gst_tracer_record_log().
	OPTIONAL   = 0,
	// the value is a combined figure, since the
	//   start of tracing. Examples are averages or timestamps.
	AGGREGATED = 1,
}
TracerValueFlags :: bit_set[TracerValueFlags_Flag;c.uint]
TracerValueFlags_NONE :: TracerValueFlags{}

// The aggregator function will combine the parameters from @params0 and @param1
// and write the result back into @aggregated_params.
AllocationMetaParamsAggregator :: #type proc "c" (
	aggregated_params: ^^Structure,
	params0: ^Structure,
	params1: ^Structure,
) -> b32

// A function that will be called from gst_buffer_foreach_meta(). The @meta
// field will point to a the reference of the meta.
//
// @buffer should not be modified from this callback.
//
// When this function returns %TRUE, the next meta will be
// returned. When %FALSE is returned, gst_buffer_foreach_meta() will return.
//
// When @meta is set to %NULL, the item will be removed from the buffer.
BufferForeachMetaFunc :: #type proc "c" (buffer: ^Buffer, meta: ^^Meta, user_data: rawptr) -> b32

// A function that will be called from gst_buffer_list_foreach(). The @buffer
// field will point to a the reference of the buffer at @idx.
//
// When this function returns %TRUE, the next buffer will be
// returned. When %FALSE is returned, gst_buffer_list_foreach() will return.
//
// When @buffer is set to %NULL, the item will be removed from the bufferlist.
// When @buffer has been made writable, the new buffer reference can be assigned
// to @buffer. This function is responsible for unreffing the old buffer when
// removing or modifying.
BufferListFunc :: #type proc "c" (buffer: ^^Buffer, idx: c.uint, user_data: rawptr) -> b32

// Specifies the type of function passed to gst_bus_add_watch() or
// gst_bus_add_watch_full(), which is called from the mainloop when a message
// is available on the bus.
//
// The message passed to the function will be unreffed after execution of this
// function so it should not be freed in the function.
//
// Note that this function is used as a #GSourceFunc which means that returning
// %FALSE will remove the #GSource from the mainloop.
BusFunc :: #type proc "c" (bus: ^Bus, message: ^Message, user_data: rawptr) -> b32

// Handler will be invoked synchronously, when a new message has been injected
// into the bus. This function is mostly used internally. Only one sync handler
// can be attached to a given bus.
//
// If the handler returns %GST_BUS_DROP, it should unref the message, else the
// message should not be unreffed by the sync handler.
BusSyncHandler :: #type proc "c" (bus: ^Bus, message: ^Message, user_data: rawptr) -> BusSyncReply

// Callback prototype used in #gst_call_async
CallAsyncFunc :: #type proc "c" (user_data: rawptr)

// A function that will be called in gst_caps_filter_and_map_in_place().
// The function may modify @features and @structure, and both will be
// removed from the caps if %FALSE is returned.
CapsFilterMapFunc :: #type proc "c" (
	features: ^CapsFeatures,
	structure: ^Structure,
	user_data: rawptr,
) -> b32

// A function that will be called in gst_caps_foreach(). The function may
// not modify @features or @structure.
CapsForeachFunc :: #type proc "c" (
	features: ^CapsFeatures,
	structure: ^Structure,
	user_data: rawptr,
) -> b32

// A function that will be called in gst_caps_map_in_place(). The function
// may modify @features and @structure.
CapsMapFunc :: #type proc "c" (
	features: ^CapsFeatures,
	structure: ^Structure,
	user_data: rawptr,
) -> b32

// The function prototype of the callback.
ClockCallback :: #type proc "c" (
	clock: ^Clock,
	time: ClockTime,
	id: ClockID,
	user_data: rawptr,
) -> b32

// FIXME(2.0): remove, this is unused
ControlBindingConvert :: #type proc "c" (
	binding: ^ControlBinding,
	src_value: c.double,
	dest_value: ^gobject.Value,
)

// Function for returning a value for a given timestamp.
ControlSourceGetValue :: #type proc "c" (
	self: ^ControlSource,
	timestamp: ClockTime,
	value: ^c.double,
) -> b32

// Function for returning an array of values starting at a given timestamp.
ControlSourceGetValueArray :: #type proc "c" (
	self: ^ControlSource,
	timestamp: ClockTime,
	interval: ClockTime,
	n_values: c.uint,
	values: ^c.double,
) -> b32

// Function called for each @meta in @buffer as a result of performing a
// transformation that yields @transbuf. Additional @type specific transform
// data is passed to the function as @data.
//
// Implementations should check the @type of the transform and parse
// additional type specific fields in @data that should be used to update
// the metadata on @transbuf.
CustomMetaTransformFunction :: #type proc "c" (
	transbuf: ^Buffer,
	meta: ^CustomMeta,
	buffer: ^Buffer,
	type_: glib.Quark,
	data: rawptr,
	user_data: rawptr,
) -> b32

// we define this to avoid a compiler warning regarding a cast from a function
// pointer to a void pointer
// (see https://bugzilla.gnome.org/show_bug.cgi?id=309253)
DebugFuncPtr :: #type proc "c" ()

// Callback prototype used in #gst_element_call_async
ElementCallAsyncFunc :: #type proc "c" (element: ^Element, user_data: rawptr)

// Function called for each pad when using gst_element_foreach_sink_pad(),
// gst_element_foreach_src_pad(), or gst_element_foreach_pad().
ElementForeachPadFunc :: #type proc "c" (element: ^Element, pad: ^Pad, user_data: rawptr) -> b32

// This function will be called when creating a copy of @it and should
// create a copy of all custom iterator fields or increase their
// reference counts.
IteratorCopyFunction :: #type proc "c" (it: ^Iterator, copy_: ^Iterator)

// A function to be passed to gst_iterator_fold().
IteratorFoldFunction :: #type proc "c" (
	item: ^gobject.Value,
	ret: ^gobject.Value,
	user_data: rawptr,
) -> b32

// A function that is called by gst_iterator_foreach() for every element.
IteratorForeachFunction :: #type proc "c" (item: ^gobject.Value, user_data: rawptr)

// This function will be called when the iterator is freed.
//
// Implementors of a #GstIterator should implement this
// function and pass it to the constructor of the custom iterator.
// The function will be called with the iterator lock held.
IteratorFreeFunction :: #type proc "c" (it: ^Iterator)

// The function that will be called after the next item of the iterator
// has been retrieved. This function can be used to skip items or stop
// the iterator.
//
// The function will be called with the iterator lock held.
IteratorItemFunction :: #type proc "c" (it: ^Iterator, item: ^gobject.Value) -> IteratorItem

// The function that will be called when the next element of the iterator
// should be retrieved.
//
// Implementors of a #GstIterator should implement this
// function and pass it to the constructor of the custom iterator.
// The function will be called with the iterator lock held.
IteratorNextFunction :: #type proc "c" (it: ^Iterator, result: ^gobject.Value) -> IteratorResult

// This function will be called whenever a concurrent update happened
// to the iterated datastructure. The implementor of the iterator should
// restart the iterator from the beginning and clean up any state it might
// have.
//
// Implementors of a #GstIterator should implement this
// function and pass it to the constructor of the custom iterator.
// The function will be called with the iterator lock held.
IteratorResyncFunction :: #type proc "c" (it: ^Iterator)

// Function prototype for a logging function that can be registered with
// gst_debug_add_log_function().
// Use G_GNUC_NO_INSTRUMENT on that function.
LogFunction :: #type proc "c" (
	category: ^DebugCategory,
	level: DebugLevel,
	file: cstring,
	function: cstring,
	line: c.int,
	object: ^gobject.Object,
	message: ^DebugMessage,
	user_data: rawptr,
)

// Copy @size bytes from @mem starting at @offset and return them wrapped in a
// new GstMemory object.
// If @size is set to -1, all bytes starting at @offset are copied.
MemoryCopyFunction :: #type proc "c" (mem: ^Memory, offset: c.ssize_t, size: c.ssize_t) -> ^Memory

// Check if @mem1 and @mem2 occupy contiguous memory and return the offset of
// @mem1 in the parent buffer in @offset.
MemoryIsSpanFunction :: #type proc "c" (mem1: ^Memory, mem2: ^Memory, offset: ^c.size_t) -> b32

// Get the memory of @mem that can be accessed according to the mode specified
// in @info's flags. The function should return a pointer that contains at least
// @maxsize bytes.
MemoryMapFullFunction :: #type proc "c" (mem: ^Memory, info: ^MapInfo, maxsize: c.size_t) -> rawptr

// Get the memory of @mem that can be accessed according to the mode specified
// in @flags. The function should return a pointer that contains at least
// @maxsize bytes.
MemoryMapFunction :: #type proc "c" (mem: ^Memory, maxsize: c.size_t, flags: MapFlags) -> rawptr

// Share @size bytes from @mem starting at @offset and return them wrapped in a
// new GstMemory object. If @size is set to -1, all bytes starting at @offset are
// shared. This function does not make a copy of the bytes in @mem.
MemoryShareFunction :: #type proc "c" (mem: ^Memory, offset: c.ssize_t, size: c.ssize_t) -> ^Memory

// Release the pointer previously retrieved with gst_memory_map() with @info.
MemoryUnmapFullFunction :: #type proc "c" (mem: ^Memory, info: ^MapInfo)

// Release the pointer previously retrieved with gst_memory_map().
MemoryUnmapFunction :: #type proc "c" (mem: ^Memory)

// Clears the content of the meta. This will be called by the GstBufferPool
// when a pooled buffer is returned.
MetaClearFunction :: #type proc "c" (buffer: ^Buffer, meta: ^Meta)

// Recreate a #GstMeta from serialized data returned by
// #GstMetaSerializeFunction and add it to @buffer.
MetaDeserializeFunction :: #type proc "c" (
	info: ^MetaInfo,
	buffer: ^Buffer,
	data: ^u8,
	size: c.size_t,
	version: u8,
) -> ^Meta

// Function called when @meta is freed in @buffer.
MetaFreeFunction :: #type proc "c" (meta: ^Meta, buffer: ^Buffer)

// Function called when @meta is initialized in @buffer.
MetaInitFunction :: #type proc "c" (meta: ^Meta, params: rawptr, buffer: ^Buffer) -> b32

// Serialize @meta into a format that can be stored or transmitted and later
// deserialized by #GstMetaDeserializeFunction.
//
// By default version is set to 0, it should be bumped if incompatible changes
// are made to the format so %GstMetaDeserializeFunction can deserialize each
// version.
MetaSerializeFunction :: #type proc "c" (
	meta: ^Meta,
	data: ^ByteArrayInterface,
	version: ^u8,
) -> b32

// Function called for each @meta in @buffer as a result of performing a
// transformation on @transbuf. Additional @type specific transform data
// is passed to the function as @data.
//
// Implementations should check the @type of the transform and parse
// additional type specific fields in @data that should be used to update
// the metadata on @transbuf.
MetaTransformFunction :: #type proc "c" (
	transbuf: ^Buffer,
	meta: ^Meta,
	buffer: ^Buffer,
	type_: glib.Quark,
	data: rawptr,
) -> b32

// Function prototype for methods to create copies of instances.
MiniObjectCopyFunction :: #type proc "c" (obj: ^MiniObject) -> ^MiniObject

// Function prototype for when a miniobject has lost its last refcount.
// Implementation of the mini object are allowed to revive the
// passed object by doing a gst_mini_object_ref(). If the object is not
// revived after the dispose function, the function should return %TRUE
// and the memory associated with the object is freed.
MiniObjectDisposeFunction :: #type proc "c" (obj: ^MiniObject) -> b32

// Virtual function prototype for methods to free resources used by
// mini-objects.
MiniObjectFreeFunction :: #type proc "c" (obj: ^MiniObject)

// A #GstMiniObjectNotify function can be added to a mini object as a
// callback that gets triggered when gst_mini_object_unref() drops the
// last ref and @obj is about to be freed.
MiniObjectNotify :: #type proc "c" (user_data: rawptr, obj: ^MiniObject)

// Callback prototype used in #gst_object_call_async
ObjectCallAsyncFunc :: #type proc "c" (object: ^Object, user_data: rawptr)

// This function is called when the pad is activated during the element
// READY to PAUSED state change. By default this function will call the
// activate function that puts the pad in push mode but elements can
// override this function to activate the pad in pull mode if they wish.
PadActivateFunction :: #type proc "c" (pad: ^Pad, parent: ^Object) -> b32

// The prototype of the push and pull activate functions.
PadActivateModeFunction :: #type proc "c" (
	pad: ^Pad,
	parent: ^Object,
	mode: PadMode,
	active: b32,
) -> b32

// A function that will be called on sinkpads when chaining buffers.
// The function typically processes the data contained in the buffer and
// either consumes the data or passes it on to the internally linked pad(s).
//
// The implementer of this function receives a refcount to @buffer and should
// gst_buffer_unref() when the buffer is no longer needed.
//
// When a chain function detects an error in the data stream, it must post an
// error on the bus and return an appropriate #GstFlowReturn value.
PadChainFunction :: #type proc "c" (pad: ^Pad, parent: ^Object, buffer: ^Buffer) -> FlowReturn

// A function that will be called on sinkpads when chaining buffer lists.
// The function typically processes the data contained in the buffer list and
// either consumes the data or passes it on to the internally linked pad(s).
//
// The implementer of this function receives a refcount to @list and
// should gst_buffer_list_unref() when the list is no longer needed.
//
// When a chainlist function detects an error in the data stream, it must
// post an error on the bus and return an appropriate #GstFlowReturn value.
PadChainListFunction :: #type proc "c" (
	pad: ^Pad,
	parent: ^Object,
	list: ^BufferList,
) -> FlowReturn

// Function signature to handle an event for the pad.
//
// This variant is for specific elements that will take into account the
// last downstream flow return (from a pad push), in which case they can
// return it.
PadEventFullFunction :: #type proc "c" (pad: ^Pad, parent: ^Object, event: ^Event) -> FlowReturn

// Function signature to handle an event for the pad.
PadEventFunction :: #type proc "c" (pad: ^Pad, parent: ^Object, event: ^Event) -> b32

// A forward function is called for all internally linked pads, see
// gst_pad_forward().
PadForwardFunction :: #type proc "c" (pad: ^Pad, user_data: rawptr) -> b32

// This function will be called on source pads when a peer element
// request a buffer at the specified @offset and @length. If this function
// returns #GST_FLOW_OK, the result buffer will be stored in @buffer. The
// contents of @buffer is invalid for any other return value.
//
// This function is installed on a source pad with
// gst_pad_set_getrange_function() and can only be called on source pads after
// they are successfully activated with gst_pad_activate_mode() with the
// #GST_PAD_MODE_PULL.
//
// @offset and @length are always given in byte units. @offset must normally be a value
// between 0 and the length in bytes of the data available on @pad. The
// length (duration in bytes) can be retrieved with a #GST_QUERY_DURATION or with a
// #GST_QUERY_SEEKING.
//
// Any @offset larger or equal than the length will make the function return
// #GST_FLOW_EOS, which corresponds to EOS. In this case @buffer does not
// contain a valid buffer.
//
// The buffer size of @buffer will only be smaller than @length when @offset is
// near the end of the stream. In all other cases, the size of @buffer must be
// exactly the requested size.
//
// It is allowed to call this function with a 0 @length and valid @offset, in
// which case @buffer will contain a 0-sized buffer and the function returns
// #GST_FLOW_OK.
//
// When this function is called with a -1 @offset, the sequentially next buffer
// of length @length in the stream is returned.
//
// When this function is called with a -1 @length, a buffer with a default
// optimal length is returned in @buffer. The length might depend on the value
// of @offset.
PadGetRangeFunction :: #type proc "c" (
	pad: ^Pad,
	parent: ^Object,
	offset: u64,
	length: c.uint,
	buffer: ^^Buffer,
) -> FlowReturn

// The signature of the internal pad link iterator function.
PadIterIntLinkFunction :: #type proc "c" (pad: ^Pad, parent: ^Object) -> ^Iterator

// Function signature to handle a new link on the pad.
PadLinkFunction :: #type proc "c" (pad: ^Pad, parent: ^Object, peer: ^Pad) -> PadLinkReturn

// Callback used by gst_pad_add_probe(). Gets called to notify about the current
// blocking type.
//
// The callback is allowed to modify the data pointer in @info.
PadProbeCallback :: #type proc "c" (
	pad: ^Pad,
	info: ^PadProbeInfo,
	user_data: rawptr,
) -> PadProbeReturn

// The signature of the query function.
PadQueryFunction :: #type proc "c" (pad: ^Pad, parent: ^Object, query: ^Query) -> b32

// Callback used by gst_pad_sticky_events_foreach().
//
// When this function returns %TRUE, the next event will be
// returned. When %FALSE is returned, gst_pad_sticky_events_foreach() will return.
//
// When @event is set to %NULL, the item will be removed from the list of sticky events.
// @event can be replaced by assigning a new reference to it.
// This function is responsible for unreffing the old event when
// removing or modifying.
PadStickyEventsForeachFunction :: #type proc "c" (
	pad: ^Pad,
	event: ^^Event,
	user_data: rawptr,
) -> b32

// Function signature to handle a unlinking the pad prom its peer.
//
// The pad's lock is already held when the unlink function is called, so most
// pad functions cannot be called from within the callback.
PadUnlinkFunction :: #type proc "c" (pad: ^Pad, parent: ^Object)

// A function that can be used with e.g. gst_registry_feature_filter()
// to get a list of pluginfeature that match certain criteria.
PluginFeatureFilter :: #type proc "c" (feature: ^PluginFeature, user_data: rawptr) -> b32

// A function that can be used with e.g. gst_registry_plugin_filter()
// to get a list of plugins that match certain criteria.
PluginFilter :: #type proc "c" (plugin: ^Plugin, user_data: rawptr) -> b32

// A plugin should provide a pointer to a function of either #GstPluginInitFunc
// or this type in the plugin_desc struct.
// The function will be called by the loader at startup. One would then
// register each #GstPluginFeature. This version allows
// user data to be passed to init function (useful for bindings).
PluginInitFullFunc :: #type proc "c" (plugin: ^Plugin, user_data: rawptr) -> b32

// A plugin should provide a pointer to a function of this type in the
// plugin_desc struct.
// This function will be called by the loader at startup. One would then
// register each #GstPluginFeature.
PluginInitFunc :: #type proc "c" (plugin: ^Plugin) -> b32

PromiseChangeFunc :: #type proc "c" (promise: ^Promise, user_data: rawptr)

// A function that will be called in gst_structure_filter_and_map_in_place().
// The function may modify @value, and the value will be removed from
// the structure if %FALSE is returned.
StructureFilterMapFunc :: #type proc "c" (
	field_id: glib.Quark,
	value: ^gobject.Value,
	user_data: rawptr,
) -> b32

// A function that will be called in gst_structure_filter_and_map_in_place_id_str().
// The function may modify @value, and the value will be removed from the
// structure if %FALSE is returned.
StructureFilterMapIdStrFunc :: #type proc "c" (
	fieldname: ^IdStr,
	value: ^gobject.Value,
	user_data: rawptr,
) -> b32

// A function that will be called in gst_structure_foreach(). The function may
// not modify @value.
StructureForeachFunc :: #type proc "c" (
	field_id: glib.Quark,
	value: ^gobject.Value,
	user_data: rawptr,
) -> b32

// A function that will be called in gst_structure_foreach_id_str(). The
// function may not modify @value.
StructureForeachIdStrFunc :: #type proc "c" (
	fieldname: ^IdStr,
	value: ^gobject.Value,
	user_data: rawptr,
) -> b32

// A function that will be called in gst_structure_map_in_place(). The function
// may modify @value.
StructureMapFunc :: #type proc "c" (
	field_id: glib.Quark,
	value: ^gobject.Value,
	user_data: rawptr,
) -> b32

// A function that will be called in gst_structure_map_in_place_id_str(). The
// function may modify @value.
StructureMapIdStrFunc :: #type proc "c" (
	fieldname: ^IdStr,
	value: ^gobject.Value,
	user_data: rawptr,
) -> b32

// A function that will be called in gst_tag_list_foreach(). The function may
// not modify the tag list.
TagForeachFunc :: #type proc "c" (list: ^TagList, tag: cstring, user_data: rawptr)

// A function for merging multiple values of a tag used when registering
// tags.
TagMergeFunc :: #type proc "c" (dest: ^gobject.Value, src: ^gobject.Value)

// A function that will repeatedly be called in the thread created by
// a #GstTask.
TaskFunction :: #type proc "c" (user_data: rawptr)

// Task function, see gst_task_pool_push().
TaskPoolFunction :: #type proc "c" (user_data: ^rawptr)

// Custom GstTask thread callback functions that can be installed.
TaskThreadFunc :: #type proc "c" (task: ^Task, thread: ^glib.Thread, user_data: rawptr)

// A function that will be called by typefinding.
TypeFindFunction :: #type proc "c" (find: ^TypeFind, user_data: rawptr)

// Used together with gst_value_compare() to compare #GValue items.
ValueCompareFunc :: #type proc "c" (value1: ^gobject.Value, value2: ^gobject.Value) -> c.int

// Used by gst_value_deserialize() to parse a non-binary form into the #GValue.
ValueDeserializeFunc :: #type proc "c" (dest: ^gobject.Value, s: cstring) -> b32

// Used by gst_value_deserialize_with_pspec() to parse a non-binary form into the #GValue.
ValueDeserializeWithPSpecFunc :: #type proc "c" (
	dest: ^gobject.Value,
	s: cstring,
	pspec: ^gobject.ParamSpec,
) -> b32

// Used by gst_value_hash() to calculate a hash of @value.
ValueHashFunc :: #type proc "c" (value: ^gobject.Value, res: ^c.uint) -> b32

// Used by gst_value_serialize() to obtain a non-binary form of the #GValue.
//
// Free-function: g_free
ValueSerializeFunc :: #type proc "c" (value1: ^gobject.Value) -> cstring

// Parameters to control the allocation of memory
AllocationParams :: struct {
	// flags to control allocation
	flags:         MemoryFlags,
	// the desired alignment of the memory
	align:         c.size_t,
	// the desired prefix
	prefix:        c.size_t,
	// the desired padding
	padding:       c.size_t,
	_gst_reserved: [4]rawptr,
}

// The #GstAllocator is used to create new memory.
AllocatorClass :: struct {
	// Object parent class
	object_class:  ObjectClass,
	// implementation that acquires memory
	alloc:         #type proc "c" (
		allocator: ^Allocator,
		size: c.size_t,
		params: ^AllocationParams,
	) -> ^Memory,
	// implementation that releases memory
	free:          #type proc "c" (allocator: ^Allocator, memory: ^Memory),
	_gst_reserved: [4]rawptr,
}

AllocatorPrivate :: struct {}

// The #GstAtomicQueue object implements a queue that can be used from multiple
// threads without performing any blocking operations.
AtomicQueue :: struct {}

// Subclasses can override #GstBinClass::add_element and #GstBinClass::remove_element
// to update the list of children in the bin.
//
// The #GstBinClass::handle_message method can be overridden to implement custom
// message handling.
//
// #GstBinClass::deep_element_added will be called when a new element has been
// added to any bin inside this bin, so it will also be called if a new child
// was added to a sub-bin of this bin. #GstBin implementations that override
// this message should chain up to the parent class implementation so the
// #GstBin::deep-element-added signal is emitted on all parents.
BinClass :: struct {
	// bin parent class
	parent_class:         ElementClass,
	pool:                 ^glib.ThreadPool,
	element_added:        #type proc "c" (bin: ^Bin, child: ^Element),
	element_removed:      #type proc "c" (bin: ^Bin, child: ^Element),
	add_element:          #type proc "c" (bin: ^Bin, element: ^Element) -> b32,
	remove_element:       #type proc "c" (bin: ^Bin, element: ^Element) -> b32,
	handle_message:       #type proc "c" (bin: ^Bin, message: ^Message),
	do_latency:           #type proc "c" (bin: ^Bin) -> b32,
	deep_element_added:   #type proc "c" (bin: ^Bin, sub_bin: ^Bin, child: ^Element),
	deep_element_removed: #type proc "c" (bin: ^Bin, sub_bin: ^Bin, child: ^Element),
	_gst_reserved:        [2]rawptr,
}

BinPrivate :: struct {}

// Buffers are the basic unit of data transfer in GStreamer. They contain the
// timing and offset along with other arbitrary metadata that is associated
// with the #GstMemory blocks that the buffer contains.
//
// Buffers are usually created with gst_buffer_new(). After a buffer has been
// created one will typically allocate memory for it and add it to the buffer.
// The following example creates a buffer that can hold a given video frame
// with a given width, height and bits per plane.
//
// ``` C
//   GstBuffer *buffer;
//   GstMemory *memory;
//   gint size, width, height, bpp;
//   ...
//   size = width * height * bpp;
//   buffer = gst_buffer_new ();
//   memory = gst_allocator_alloc (NULL, size, NULL);
//   gst_buffer_insert_memory (buffer, -1, memory);
//   ...
// ```
//
// Alternatively, use gst_buffer_new_allocate() to create a buffer with
// preallocated data of a given size.
//
// Buffers can contain a list of #GstMemory objects. You can retrieve how many
// memory objects with gst_buffer_n_memory() and you can get a pointer
// to memory with gst_buffer_peek_memory()
//
// A buffer will usually have timestamps, and a duration, but neither of these
// are guaranteed (they may be set to #GST_CLOCK_TIME_NONE). Whenever a
// meaningful value can be given for these, they should be set. The timestamps
// and duration are measured in nanoseconds (they are #GstClockTime values).
//
// The buffer DTS refers to the timestamp when the buffer should be decoded and
// is usually monotonically increasing. The buffer PTS refers to the timestamp when
// the buffer content should be presented to the user and is not always
// monotonically increasing.
//
// A buffer can also have one or both of a start and an end offset. These are
// media-type specific. For video buffers, the start offset will generally be
// the frame number. For audio buffers, it will be the number of samples
// produced so far. For compressed data, it could be the byte offset in a
// source or destination file. Likewise, the end offset will be the offset of
// the end of the buffer. These can only be meaningfully interpreted if you
// know the media type of the buffer (the preceding CAPS event). Either or both
// can be set to #GST_BUFFER_OFFSET_NONE.
//
// gst_buffer_ref() is used to increase the refcount of a buffer. This must be
// done when you want to keep a handle to the buffer after pushing it to the
// next element. The buffer refcount determines the writability of the buffer, a
// buffer is only writable when the refcount is exactly 1, i.e. when the caller
// has the only reference to the buffer.
//
// To efficiently create a smaller buffer out of an existing one, you can
// use gst_buffer_copy_region(). This method tries to share the memory objects
// between the two buffers.
//
// If a plug-in wants to modify the buffer data or metadata in-place, it should
// first obtain a buffer that is safe to modify by using
// gst_buffer_make_writable(). This function is optimized so that a copy will
// only be made when it is necessary.
//
// Several flags of the buffer can be set and unset with the
// GST_BUFFER_FLAG_SET() and GST_BUFFER_FLAG_UNSET() macros. Use
// GST_BUFFER_FLAG_IS_SET() to test if a certain #GstBufferFlags flag is set.
//
// Buffers can be efficiently merged into a larger buffer with
// gst_buffer_append(). Copying of memory will only be done when absolutely
// needed.
//
// Arbitrary extra metadata can be set on a buffer with gst_buffer_add_meta().
// Metadata can be retrieved with gst_buffer_get_meta(). See also #GstMeta.
//
// An element should either unref the buffer or push it out on a src pad
// using gst_pad_push() (see #GstPad).
//
// Buffers are usually freed by unreffing them with gst_buffer_unref(). When
// the refcount drops to 0, any memory and metadata pointed to by the buffer is
// unreffed as well. Buffers allocated from a #GstBufferPool will be returned to
// the pool when the refcount drops to 0.
//
// The #GstParentBufferMeta is a meta which can be attached to a #GstBuffer
// to hold a reference to another buffer that is only released when the child
// #GstBuffer is released.
//
// Typically, #GstParentBufferMeta is used when the child buffer is directly
// using the #GstMemory of the parent buffer, and wants to prevent the parent
// buffer from being returned to a buffer pool until the #GstMemory is available
// for re-use. (Since: 1.6)
Buffer :: struct {
	// the parent structure
	mini_object: MiniObject,
	// pointer to the pool owner of the buffer
	pool:        ^BufferPool,
	// presentation timestamp of the buffer, can be #GST_CLOCK_TIME_NONE when the
	//     pts is not known or relevant. The pts contains the timestamp when the
	//     media should be presented to the user.
	pts:         ClockTime,
	// decoding timestamp of the buffer, can be #GST_CLOCK_TIME_NONE when the
	//     dts is not known or relevant. The dts contains the timestamp when the
	//     media should be processed.
	dts:         ClockTime,
	// duration in time of the buffer data, can be #GST_CLOCK_TIME_NONE
	//     when the duration is not known or relevant.
	duration:    ClockTime,
	// a media specific offset for the buffer data.
	//     For video frames, this is the frame number of this buffer.
	//     For audio samples, this is the offset of the first sample in this buffer.
	//     For file data or compressed data this is the byte offset of the first
	//       byte in this buffer.
	offset:      u64,
	// the last offset contained in this buffer. It has the same
	//     format as @offset.
	offset_end:  u64,
}

// Buffer lists are an object containing a list of buffers.
//
// Buffer lists are created with gst_buffer_list_new() and filled with data
// using gst_buffer_list_insert().
//
// Buffer lists can be pushed on a srcpad with gst_pad_push_list(). This is
// interesting when multiple buffers need to be pushed in one go because it
// can reduce the amount of overhead for pushing each buffer individually.
BufferList :: struct {}

// Parameters passed to the gst_buffer_pool_acquire_buffer() function to control the
// allocation of the buffer.
//
// The default implementation ignores the @start and @stop members but other
// implementations can use this extra information to decide what buffer to
// return.
BufferPoolAcquireParams :: struct {
	// the format of @start and @stop
	format:        Format,
	// the start position
	start:         i64,
	// the stop position
	stop:          i64,
	// additional flags
	flags:         BufferPoolAcquireFlags,
	_gst_reserved: [4]rawptr,
}

// The #GstBufferPool class.
BufferPoolClass :: struct {
	// Object parent class
	object_class:   ObjectClass,
	get_options:    #type proc "c" (pool: ^BufferPool) -> [^]cstring,
	set_config:     #type proc "c" (pool: ^BufferPool, config: ^Structure) -> b32,
	start:          #type proc "c" (pool: ^BufferPool) -> b32,
	stop:           #type proc "c" (pool: ^BufferPool) -> b32,
	acquire_buffer: #type proc "c" (
		pool: ^BufferPool,
		buffer: ^^Buffer,
		params: ^BufferPoolAcquireParams,
	) -> FlowReturn,
	alloc_buffer:   #type proc "c" (
		pool: ^BufferPool,
		buffer: ^^Buffer,
		params: ^BufferPoolAcquireParams,
	) -> FlowReturn,
	reset_buffer:   #type proc "c" (pool: ^BufferPool, buffer: ^Buffer),
	release_buffer: #type proc "c" (pool: ^BufferPool, buffer: ^Buffer),
	free_buffer:    #type proc "c" (pool: ^BufferPool, buffer: ^Buffer),
	flush_start:    #type proc "c" (pool: ^BufferPool),
	flush_stop:     #type proc "c" (pool: ^BufferPool),
	_gst_reserved:  [2]rawptr,
}

BufferPoolPrivate :: struct {}

// GStreamer bus class.
BusClass :: struct {
	// the parent class structure
	parent_class:  ObjectClass,
	message:       #type proc "c" (bus: ^Bus, message: ^Message),
	sync_message:  #type proc "c" (bus: ^Bus, message: ^Message),
	_gst_reserved: [4]rawptr,
}

BusPrivate :: struct {}

// Interface for an array of bytes. It is expected to be subclassed to implement
// @resize virtual method using language native array implementation, such as
// GLib's #GByteArray, C++'s `std::vector<uint8_t>` or Rust's `Vec<u8>`.
//
// @resize implementation could allocate more than requested to avoid repeated
// reallocations. It can return %FALSE, or be set to %NULL, in the case the
// array cannot grow.
ByteArrayInterface :: struct {
	// A pointer to an array of bytes.
	data:          ^u8,
	// Number of bytes in @data.
	len_:          c.size_t,
	// Reallocate @data.
	resize:        #type proc "c" (self: ^ByteArrayInterface, length: c.size_t) -> b32,
	_gst_reserved: [4]rawptr,
}

// Caps (capabilities) are lightweight refcounted objects describing media types.
// They are composed of an array of #GstStructure.
//
// Caps are exposed on #GstPadTemplate to describe all possible types a
// given pad can handle. They are also stored in the #GstRegistry along with
// a description of the #GstElement.
//
// Caps are exposed on the element pads using the gst_pad_query_caps() pad
// function. This function describes the possible types that the pad can
// handle or produce at runtime.
//
// A #GstCaps can be constructed with the following code fragment:
//
// ``` C
//   GstCaps *caps = gst_caps_new_simple ("video/x-raw",
//      "format", G_TYPE_STRING, "I420",
//      "framerate", GST_TYPE_FRACTION, 25, 1,
//      "pixel-aspect-ratio", GST_TYPE_FRACTION, 1, 1,
//      "width", G_TYPE_INT, 320,
//      "height", G_TYPE_INT, 240,
//      NULL);
// ```
//
// A #GstCaps is fixed when it has no fields with ranges or lists. Use
// gst_caps_is_fixed() to test for fixed caps. Fixed caps can be used in a
// caps event to notify downstream elements of the current media type.
//
// Various methods exist to work with the media types such as subtracting
// or intersecting.
//
// Be aware that until 1.20 the #GstCaps / #GstStructure serialization into string
// had limited support for nested #GstCaps / #GstStructure fields. It could only
// support one level of nesting. Using more levels would lead to unexpected
// behavior when using serialization features, such as gst_caps_to_string() or
// gst_value_serialize() and their counterparts.
Caps :: struct {
	// the parent type
	mini_object: MiniObject,
}

// #GstCapsFeatures can optionally be set on a #GstCaps to add requirements
// for additional features for a specific #GstStructure. Caps structures with
// the same name but with a non-equal set of caps features are not compatible.
// If a pad supports multiple sets of features it has to add multiple equal
// structures with different feature sets to the caps.
//
// Empty #GstCapsFeatures are equivalent with the #GstCapsFeatures that only
// contain #GST_CAPS_FEATURE_MEMORY_SYSTEM_MEMORY. ANY #GstCapsFeatures as
// created by gst_caps_features_new_any() are equal to any other #GstCapsFeatures
// and can be used to specify that any #GstCapsFeatures would be supported, e.g.
// for elements that don't touch buffer memory. #GstCaps with ANY #GstCapsFeatures
// are considered non-fixed and during negotiation some #GstCapsFeatures have
// to be selected.
//
// Examples for caps features would be the requirement of a specific #GstMemory
// types or the requirement of having a specific #GstMeta on the buffer. Features
// are given as a string of the format `memory:GstMemoryTypeName` or
// `meta:GstMetaAPIName`.
CapsFeatures :: struct {}

// #GstChildProxy interface.
ChildProxyInterface :: struct {
	// parent interface type.
	parent:             gobject.TypeInterface,
	// Fetch a child object by name
	get_child_by_name:  #type proc "c" (parent: ^ChildProxy, name: cstring) -> ^gobject.Object,
	// Fetch a child object by index
	get_child_by_index: #type proc "c" (parent: ^ChildProxy, index: c.uint) -> ^gobject.Object,
	// Get the number of children in @parent
	get_children_count: #type proc "c" (parent: ^ChildProxy) -> c.uint,
	// Called when @child is added to @parent
	child_added:        #type proc "c" (
		parent: ^ChildProxy,
		child: ^gobject.Object,
		name: cstring,
	),
	// Called when @child is removed from @parent
	child_removed:      #type proc "c" (
		parent: ^ChildProxy,
		child: ^gobject.Object,
		name: cstring,
	),
	_gst_reserved:      [4]rawptr,
}

// GStreamer clock class. Override the vmethods to implement the clock
// functionality.
ClockClass :: struct {
	// the parent class structure
	parent_class:      ObjectClass,
	change_resolution: #type proc "c" (
		clock: ^Clock,
		old_resolution: ClockTime,
		new_resolution: ClockTime,
	) -> ClockTime,
	get_resolution:    #type proc "c" (clock: ^Clock) -> ClockTime,
	get_internal_time: #type proc "c" (clock: ^Clock) -> ClockTime,
	wait:              #type proc "c" (
		clock: ^Clock,
		entry: ^ClockEntry,
		jitter: ^ClockTimeDiff,
	) -> ClockReturn,
	wait_async:        #type proc "c" (clock: ^Clock, entry: ^ClockEntry) -> ClockReturn,
	unschedule:        #type proc "c" (clock: ^Clock, entry: ^ClockEntry),
	_gst_reserved:     [4]rawptr,
}

// All pending timeouts or periodic notifies are converted into
// an entry.
// Note that GstClockEntry should be treated as an opaque structure. It must
// not be extended or allocated using a custom allocator.
ClockEntry :: struct {
	// reference counter (read-only)
	refcount:      c.int,
	clock:         ^Clock,
	type_:         ClockEntryType,
	time:          ClockTime,
	interval:      ClockTime,
	status:        ClockReturn,
	func:          ClockCallback,
	user_data:     rawptr,
	destroy_data:  glib.DestroyNotify,
	unscheduled:   b32,
	woken_up:      b32,
	_gst_reserved: [4]rawptr,
}

ClockPrivate :: struct {}

// #GstContext is a container object used to store contexts like a device
// context, a display server connection and similar concepts that should
// be shared between multiple elements.
//
// Applications can set a context on a complete pipeline by using
// gst_element_set_context(), which will then be propagated to all
// child elements. Elements can handle these in #GstElementClass::set_context
// and merge them with the context information they already have.
//
// When an element needs a context it will do the following actions in this
// order until one step succeeds:
//
// 1. Check if the element already has a context
// 2. Query downstream with %GST_QUERY_CONTEXT for the context
// 3. Query upstream with %GST_QUERY_CONTEXT for the context
// 4. Post a %GST_MESSAGE_NEED_CONTEXT message on the bus with the required
//    context types and afterwards check if a usable context was set now
// 5. Create a context by itself and post a %GST_MESSAGE_HAVE_CONTEXT message
//    on the bus.
//
// Bins will catch %GST_MESSAGE_NEED_CONTEXT messages and will set any previously
// known context on the element that asks for it if possible. Otherwise the
// application should provide one if it can.
//
// #GstContext can be persistent.
// A persistent #GstContext is kept in elements when they reach
// %GST_STATE_NULL, non-persistent ones will be removed.
// Also, a non-persistent context won't override a previous persistent
// context set to an element.
Context :: struct {}

// The class structure of #GstControlBinding.
ControlBindingClass :: struct {
	// Parent class
	parent_class:      ObjectClass,
	sync_values:       #type proc "c" (
		binding: ^ControlBinding,
		object: ^Object,
		timestamp: ClockTime,
		last_sync: ClockTime,
	) -> b32,
	get_value:         #type proc "c" (
		binding: ^ControlBinding,
		timestamp: ClockTime,
	) -> ^gobject.Value,
	get_value_array:   #type proc "c" (
		binding: ^ControlBinding,
		timestamp: ClockTime,
		interval: ClockTime,
		n_values: c.uint,
		values: [^]rawptr,
	) -> b32,
	get_g_value_array: #type proc "c" (
		binding: ^ControlBinding,
		timestamp: ClockTime,
		interval: ClockTime,
		n_values: c.uint,
		values: [^]gobject.Value,
	) -> b32,
	_gst_reserved:     [4]rawptr,
}

ControlBindingPrivate :: struct {}

// The class structure of #GstControlSource.
ControlSourceClass :: struct {
	// Parent class
	parent_class:  ObjectClass,
	_gst_reserved: [4]rawptr,
}

// Extra custom metadata. The @structure field is the same as returned by
// gst_custom_meta_get_structure().
//
// Since 1.24 it can be serialized using gst_meta_serialize() and
// gst_meta_deserialize(), but only if the #GstStructure does not contain any
// fields that cannot be serialized, see %GST_SERIALIZE_FLAG_STRICT.
CustomMeta :: struct {
	// parent #GstMeta
	meta:      Meta,
	// #GstStructure containing custom metadata.
	structure: ^Structure,
}

// Struct to store date, time and timezone information altogether.
// #GstDateTime is refcounted and immutable.
//
// Date information is handled using the [proleptic Gregorian calendar].
//
// Provides basic creation functions and accessor functions to its fields.
//
// [proleptic Gregorian calendar]: https://en.wikipedia.org/wiki/Proleptic_Gregorian_calendar
DateTime :: struct {}

// This is the struct that describes the categories. Once initialized with
// #GST_DEBUG_CATEGORY_INIT, its values can't be changed anymore.
DebugCategory :: struct {
	threshold:   c.int,
	color:       c.uint,
	name:        cstring,
	description: cstring,
}

DebugMessage :: struct {}

// The class structure for a #GstDevice object.
DeviceClass :: struct {
	// The parent #GstObjectClass structure.
	parent_class:        ObjectClass,
	// Creates the fully configured element to access this device.
	//  Subclasses need to override this and return a new element.
	create_element:      #type proc "c" (device: ^Device, name: cstring) -> ^Element,
	// This only needs to be implemented by subclasses if the
	//  element can be reconfigured to use a different device. See the documentation
	//  for gst_device_reconfigure_element().
	reconfigure_element: #type proc "c" (device: ^Device, element: ^Element) -> b32,
	_gst_reserved:       [4]rawptr,
}

// Opaque device monitor class structure.
DeviceMonitorClass :: struct {
	// the parent #GstObjectClass structure
	parent_class:  ObjectClass,
	_gst_reserved: [4]rawptr,
}

DeviceMonitorPrivate :: struct {}

DevicePrivate :: struct {}

// The structure of the base #GstDeviceProviderClass
DeviceProviderClass :: struct {
	// the parent #GstObjectClass structure
	parent_class:  ObjectClass,
	// a pointer to the #GstDeviceProviderFactory that creates this
	//  provider
	factory:       ^DeviceProviderFactory,
	// Returns a list of devices that are currently available.
	//  This should never block. The devices should not have a parent and should
	//  be floating.
	probe:         #type proc "c" (provider: ^DeviceProvider) -> ^glib.List,
	// Starts monitoring for new devices. Only subclasses that can know
	//  that devices have been added or remove need to implement this method.
	start:         #type proc "c" (provider: ^DeviceProvider) -> b32,
	// Stops monitoring for new devices. Only subclasses that implement
	//  the start() method need to implement this method.
	stop:          #type proc "c" (provider: ^DeviceProvider),
	metadata:      rawptr,
	_gst_reserved: [4]rawptr,
}

// The opaque #GstDeviceProviderFactoryClass data structure.
DeviceProviderFactoryClass :: struct {}

DeviceProviderPrivate :: struct {}

DynamicTypeFactoryClass :: struct {}

// GStreamer element class. Override the vmethods to implement the element
// functionality.
ElementClass :: struct {
	// the parent class structure
	parent_class:     ObjectClass,
	// metadata for elements of this class
	metadata:         rawptr,
	// the #GstElementFactory that creates these elements
	elementfactory:   ^ElementFactory,
	// a #GList of #GstPadTemplate
	padtemplates:     ^glib.List,
	// the number of padtemplates
	numpadtemplates:  c.int,
	// changed whenever the padtemplates change
	pad_templ_cookie: u32,
	pad_added:        #type proc "c" (element: ^Element, pad: ^Pad),
	pad_removed:      #type proc "c" (element: ^Element, pad: ^Pad),
	no_more_pads:     #type proc "c" (element: ^Element),
	// called when a new pad is requested
	request_new_pad:  #type proc "c" (
		element: ^Element,
		templ: ^PadTemplate,
		name: cstring,
		caps: ^Caps,
	) -> ^Pad,
	// called when a request pad is to be released
	release_pad:      #type proc "c" (element: ^Element, pad: ^Pad),
	// get the state of the element
	get_state:        #type proc "c" (
		element: ^Element,
		state: ^State,
		pending: ^State,
		timeout: ClockTime,
	) -> StateChangeReturn,
	// set a new state on the element
	set_state:        #type proc "c" (element: ^Element, state: State) -> StateChangeReturn,
	// called by @set_state to perform an incremental state change
	change_state:     #type proc "c" (
		element: ^Element,
		transition: StateChange,
	) -> StateChangeReturn,
	// called immediately after a new state was set.
	state_changed:    #type proc "c" (
		element: ^Element,
		oldstate: State,
		newstate: State,
		pending: State,
	),
	// set a #GstBus on the element
	set_bus:          #type proc "c" (element: ^Element, bus: ^Bus),
	// gets the #GstClock provided by the element
	provide_clock:    #type proc "c" (element: ^Element) -> ^Clock,
	// set the #GstClock on the element
	set_clock:        #type proc "c" (element: ^Element, clock: ^Clock) -> b32,
	// send a #GstEvent to the element
	send_event:       #type proc "c" (element: ^Element, event: ^Event) -> b32,
	// perform a #GstQuery on the element
	query:            #type proc "c" (element: ^Element, query: ^Query) -> b32,
	// called when a message is posted on the element. Chain up to
	//                the parent class' handler to have it posted on the bus.
	post_message:     #type proc "c" (element: ^Element, message: ^Message) -> b32,
	// set a #GstContext on the element
	set_context:      #type proc "c" (element: ^Element, context_: ^Context),
	_gst_reserved:    [18]rawptr,
}

ElementFactoryClass :: struct {}

// The event class provides factory methods to construct events for sending
// and functions to query (parse) received events.
//
// Events are usually created with gst_event_new_*() which takes event-type
// specific parameters as arguments.
// To send an event application will usually use gst_element_send_event() and
// elements will use gst_pad_send_event() or gst_pad_push_event().
// The event should be unreffed with gst_event_unref() if it has not been sent.
//
// Events that have been received can be parsed with their respective
// gst_event_parse_*() functions. It is valid to pass %NULL for unwanted details.
//
// Events are passed between elements in parallel to the data stream. Some events
// are serialized with buffers, others are not. Some events only travel downstream,
// others only upstream. Some events can travel both upstream and downstream.
//
// The events are used to signal special conditions in the datastream such as
// EOS (end of stream) or the start of a new stream-segment.
// Events are also used to flush the pipeline of any pending data.
//
// Most of the event API is used inside plugins. Applications usually only
// construct and use seek events.
// To do that gst_event_new_seek() is used to create a seek event. It takes
// the needed parameters to specify seeking time and mode.
// |[<!-- language="C" -->
//   GstEvent *event;
//   gboolean result;
//   ...
//   // construct a seek event to play the media from second 2 to 5, flush
//   // the pipeline to decrease latency.
//   event = gst_event_new_seek (1.0,
//      GST_FORMAT_TIME,
//      GST_SEEK_FLAG_FLUSH,
//      GST_SEEK_TYPE_SET, 2 * GST_SECOND,
//      GST_SEEK_TYPE_SET, 5 * GST_SECOND);
//   ...
//   result = gst_element_send_event (pipeline, event);
//   if (!result)
//     g_warning ("seek failed");
//   ...
// ]|
Event :: struct {
	// the parent structure
	mini_object: MiniObject,
	// the #GstEventType of the event
	type_:       EventType,
	// the timestamp of the event
	timestamp:   u64,
	// the sequence number of the event
	seqnum:      u32,
}

// A format definition
FormatDefinition :: struct {
	// The unique id of this format
	value:       Format,
	// A short nick of the format
	nick:        cstring,
	// A longer description of the format
	description: cstring,
	// A quark for the nick
	quark:       glib.Quark,
}

GhostPadClass :: struct {
	parent_class:  ProxyPadClass,
	_gst_reserved: [4]rawptr,
}

GhostPadPrivate :: struct {}

// A #GstIdStr is string type optimized for short strings and used for structure
// names, structure field names and in other places.
//
// Strings up to 16 bytes (including NUL terminator) are stored inline, other
// strings are stored on the heap.
//
// ```cpp
// GstIdStr s = GST_ID_STR_INIT;
//
// gst_id_str_set (&s, "Hello, World!");
// g_print ("%s\n", gst_id_str_as_str (&s));
//
// gst_id_str_clear (&s);
// ```
IdStr :: struct {
	pointer: rawptr,
	padding: [8]u8,
}

// A GstIterator is used to retrieve multiple objects from another object in
// a threadsafe way.
//
// Various GStreamer objects provide access to their internal structures using
// an iterator.
//
// Note that if calling a GstIterator function results in your code receiving
// a refcounted object (with, say, g_value_get_object()), the refcount for that
// object will not be increased. Your code is responsible for taking a reference
// if it wants to continue using it later.
//
// The basic use pattern of an iterator is as follows:
// |[<!-- language="C" -->
//   GstIterator *it = _get_iterator(object);
//   GValue item = G_VALUE_INIT;
//   done = FALSE;
//   while (!done) {
//     switch (gst_iterator_next (it, &item)) {
//       case GST_ITERATOR_OK:
//         ...get/use/change item here...
//         g_value_reset (&item);
//         break;
//       case GST_ITERATOR_RESYNC:
//         ...rollback changes to items...
//         gst_iterator_resync (it);
//         break;
//       case GST_ITERATOR_ERROR:
//         ...wrong parameters were given...
//         done = TRUE;
//         break;
//       case GST_ITERATOR_DONE:
//         done = TRUE;
//         break;
//     }
//   }
//   g_value_unset (&item);
//   gst_iterator_free (it);
// ]|
Iterator :: struct {
	// The function to copy the iterator
	copy_:         IteratorCopyFunction,
	// The function to get the next item in the iterator
	next:          IteratorNextFunction,
	// The function to be called for each item retrieved
	item:          IteratorItemFunction,
	// The function to call when a resync is needed.
	resync:        IteratorResyncFunction,
	// The function to call when the iterator is freed
	free:          IteratorFreeFunction,
	// The iterator that is currently pushed with gst_iterator_push()
	pushed:        ^Iterator,
	// The type of the object that this iterator will return
	type_:         c.size_t,
	// The lock protecting the data structure and the cookie.
	lock:          ^glib.Mutex,
	// The cookie; the value of the master_cookie when this iterator was
	//          created.
	cookie:        u32,
	// A pointer to the master cookie.
	master_cookie: ^u32,
	// the size of the iterator
	size:          c.uint,
	_gst_reserved: [4]rawptr,
}

// A context for controlling logging behavior, for example to handle
// logging once or periodic logging, avoiding to
// spam the terminal with the same log message multiple times.
//
// ## Simple log context using static macros
//
// ``` c
// // At global/file scope:
// GST_LOG_CONTEXT_STATIC_DEFINE(my_context, GST_LOG_CONTEXT_FLAG_THROTTLE, );
// #define MY_CONTEXT GST_LOG_CONTEXT_LAZY_INIT(my_context)
//
// // Then in code:
// GST_CTX_INFO(MY_CONTEXT, "This will only appear once per file/line");
// ```
//
// ## Periodic logging
//
// For messages that should be logged periodically (e.g., maximum once per minute):
//
// ``` c
// // At global/file scope:
// GST_LOG_CONTEXT_STATIC_DEFINE(my_periodic_context, GST_LOG_CONTEXT_FLAG_THROTTLE,
//   GST_LOG_CONTEXT_BUILDER_SET_INTERVAL(60 * GST_SECOND);
// );
// #define MY_PERIODIC_CONTEXT GST_LOG_CONTEXT_LAZY_INIT(my_periodic_context)
//
// // Then in code:
// GST_CTX_INFO(MY_PERIODIC_CONTEXT, "This appears once per minute");
// ```
//
// ## Customizing Message hash with custom flags and category
//
// By default, a message's hash is determined by the file name, object pointer,
// and format string. You can customize this with builder operations:
//
// ``` c
// // Ignore the object pointer when determining message hash (with throttling)
// GST_LOG_CONTEXT_STATIC_DEFINE(obj_independent_ctx, GST_LOG_CONTEXT_FLAG_THROTTLE,
//   GST_LOG_CONTEXT_BUILDER_SET_HASH_FLAGS(GST_LOG_CONTEXT_IGNORE_OBJECT);
// );
//
// // Use a custom category (without throttling)
// GST_LOG_CONTEXT_STATIC_DEFINE(custom_cat_ctx, GST_LOG_CONTEXT_FLAG_NONE,
//   GST_LOG_CONTEXT_BUILDER_SET_CATEGORY(my_category);
// );
// ```
LogContext :: struct {}

// A builder for creating a #GstLogContext. This provides a flexible way to
// configure a log context with various options while maintaining immutability
// of the resulting context.
LogContextBuilder :: struct {}

// A structure containing the result of a map operation such as
// gst_memory_map(). It contains the data and size.
//
// #GstMapInfo cannot be used with g_auto() because it is ambiguous whether it
// needs to be unmapped using gst_buffer_unmap() or gst_memory_unmap(). Instead,
// #GstBufferMapInfo and #GstMemoryMapInfo can be used in that case.
MapInfo :: struct {
	// a pointer to the mapped memory
	memory:        ^Memory,
	// flags used when mapping the memory
	flags:         MapFlags,
	// a pointer to the mapped data
	data:          [^]u8,
	// the valid size in @data
	size:          c.size_t,
	// the maximum bytes in @data
	maxsize:       c.size_t,
	// extra private user_data that the implementation of the memory
	//             can use to store extra info.
	user_data:     [4]rawptr,
	_gst_reserved: [4]rawptr,
}

// GstMemory is a lightweight refcounted object that wraps a region of memory.
// They are typically used to manage the data of a #GstBuffer.
//
// A GstMemory object has an allocated region of memory of maxsize. The maximum
// size does not change during the lifetime of the memory object. The memory
// also has an offset and size property that specifies the valid range of memory
// in the allocated region.
//
// Memory is usually created by allocators with a gst_allocator_alloc()
// method call. When %NULL is used as the allocator, the default allocator will
// be used.
//
// New allocators can be registered with gst_allocator_register().
// Allocators are identified by name and can be retrieved with
// gst_allocator_find(). gst_allocator_set_default() can be used to change the
// default allocator.
//
// New memory can be created with gst_memory_new_wrapped() that wraps the memory
// allocated elsewhere.
//
// Refcounting of the memory block is performed with gst_memory_ref() and
// gst_memory_unref().
//
// The size of the memory can be retrieved and changed with
// gst_memory_get_sizes() and gst_memory_resize() respectively.
//
// Getting access to the data of the memory is performed with gst_memory_map().
// The call will return a pointer to offset bytes into the region of memory.
// After the memory access is completed, gst_memory_unmap() should be called.
//
// Memory can be copied with gst_memory_copy(), which will return a writable
// copy. gst_memory_share() will create a new memory block that shares the
// memory with an existing memory block at a custom offset and with a custom
// size.
//
// Memory can be efficiently merged when gst_memory_is_span() returns %TRUE.
Memory :: struct {
	// parent structure
	mini_object: MiniObject,
	// pointer to the #GstAllocator
	allocator:   ^Allocator,
	// parent memory block
	parent:      ^Memory,
	// the maximum size allocated
	maxsize:     c.size_t,
	// the alignment of the memory
	align:       c.size_t,
	// the offset where valid data starts
	offset:      c.size_t,
	// the size of valid data
	size:        c.size_t,
}

// Messages are implemented as a subclass of #GstMiniObject with a generic
// #GstStructure as the content. This allows for writing custom messages without
// requiring an API change while allowing a wide range of different types
// of messages.
//
// Messages are posted by objects in the pipeline and are passed to the
// application using the #GstBus.
//
// The basic use pattern of posting a message on a #GstBus is as follows:
// |[<!-- language="C" -->
//   gst_bus_post (bus, gst_message_new_eos());
// ]|
//
// A #GstElement usually posts messages on the bus provided by the parent
// container using gst_element_post_message().
Message :: struct {
	// the parent structure
	mini_object: MiniObject,
	// the #GstMessageType of the message
	type_:       MessageType,
	// the timestamp of the message
	timestamp:   u64,
	// the src of the message
	src:         ^Object,
	// the sequence number of the message
	seqnum:      u32,
	lock:        glib.Mutex,
	cond:        glib.Cond,
}

// The #GstMeta structure should be included as the first member of a #GstBuffer
// metadata structure. The structure defines the API of the metadata and should
// be accessible to all elements using the metadata.
//
// A metadata API is registered with gst_meta_api_type_register() which takes a
// name for the metadata API and some tags associated with the metadata.
// With gst_meta_api_type_has_tag() one can check if a certain metadata API
// contains a given tag.
//
// Multiple implementations of a metadata API can be registered.
// To implement a metadata API, gst_meta_register() should be used. This
// function takes all parameters needed to create, free and transform metadata
// along with the size of the metadata. The function returns a #GstMetaInfo
// structure that contains the information for the implementation of the API.
//
// A specific implementation can be retrieved by name with gst_meta_get_info().
//
// See #GstBuffer for how the metadata can be added, retrieved and removed from
// buffers.
Meta :: struct {
	// extra flags for the metadata
	flags: MetaFlags,
	// pointer to the #GstMetaInfo
	info:  ^MetaInfo,
}

MetaFactoryClass :: struct {}

// The #GstMetaInfo provides information about a specific metadata
// structure.
MetaInfo :: struct {
	// tag identifying the metadata structure and api
	api:              c.size_t,
	// type identifying the implementor of the api
	type_:            c.size_t,
	// size of the metadata
	size:             c.size_t,
	// function for initializing the metadata
	init_func:        MetaInitFunction,
	// function for freeing the metadata
	free_func:        MetaFreeFunction,
	// function for transforming the metadata
	transform_func:   MetaTransformFunction,
	// Function for serializing the metadata, or %NULL if not supported by this
	// meta.
	serialize_func:   MetaSerializeFunction,
	// Function for deserializing the metadata, or %NULL if not supported by this
	// meta.
	deserialize_func: MetaDeserializeFunction,
	// Function for clearing the metadata, or %NULL if not supported by this
	// meta. This is called by the buffer pool when a buffer is returned for
	// pooled metas.
	clear_func:       MetaClearFunction,
}

// Extra data passed to a "gst-copy" transform #GstMetaTransformFunction.
MetaTransformCopy :: struct {
	// %TRUE if only region is copied
	region: b32,
	// the offset to copy, 0 if @region is %FALSE, otherwise > 0
	offset: c.size_t,
	// the size to copy, -1 or the buffer size when @region is %FALSE
	size:   c.size_t,
}

// #GstMiniObject is a simple structure that can be used to implement refcounted
// types.
//
// Subclasses will include #GstMiniObject as the first member in their structure
// and then call gst_mini_object_init() to initialize the #GstMiniObject fields.
//
// gst_mini_object_ref() and gst_mini_object_unref() increment and decrement the
// refcount respectively. When the refcount of a mini-object reaches 0, the
// dispose function is called first and when this returns %TRUE, the free
// function of the miniobject is called.
//
// A copy can be made with gst_mini_object_copy().
//
// gst_mini_object_is_writable() will return %TRUE when the refcount of the
// object is exactly 1 and there is no parent or a single parent exists and is
// writable itself, meaning the current caller has the only reference to the
// object. gst_mini_object_make_writable() will return a writable version of
// the object, which might be a new copy when the refcount was not 1.
//
// Opaque data can be associated with a #GstMiniObject with
// gst_mini_object_set_qdata() and gst_mini_object_get_qdata(). The data is
// meant to be specific to the particular object and is not automatically copied
// with gst_mini_object_copy() or similar methods.
//
// A weak reference can be added and remove with gst_mini_object_weak_ref()
// and gst_mini_object_weak_unref() respectively.
MiniObject :: struct {
	// the GType of the object
	type_:        c.size_t,
	// atomic refcount
	refcount:     c.int,
	// atomic state of the locks
	lockstate:    c.int,
	// extra flags.
	flags:        c.uint,
	// a copy function
	copy_:        MiniObjectCopyFunction,
	// a dispose function
	dispose:      MiniObjectDisposeFunction,
	// the free function
	free:         MiniObjectFreeFunction,
	priv_uint:    c.uint,
	priv_pointer: rawptr,
}

// GStreamer base object class.
ObjectClass :: struct {
	// parent
	parent_class:          gobject.InitiallyUnownedClass,
	// separator used by gst_object_get_path_string()
	path_string_separator: cstring,
	// default signal handler
	deep_notify:           #type proc "c" (
		object: ^Object,
		orig: ^Object,
		pspec: ^gobject.ParamSpec,
	),
	_gst_reserved:         [4]rawptr,
}

PadClass :: struct {
	parent_class:  ObjectClass,
	linked:        #type proc "c" (pad: ^Pad, peer: ^Pad),
	unlinked:      #type proc "c" (pad: ^Pad, peer: ^Pad),
	_gst_reserved: [4]rawptr,
}

PadPrivate :: struct {}

// Info passed in the #GstPadProbeCallback.
PadProbeInfo :: struct {
	// the current probe type
	type_:  PadProbeType,
	// the id of the probe
	id:     c.ulong,
	// type specific data, check the @type field to know the
	//    datatype.  This field can be %NULL.
	data:   rawptr,
	// offset of pull probe, this field is valid when @type contains
	//    #GST_PAD_PROBE_TYPE_PULL
	offset: u64,
	// size of pull probe, this field is valid when @type contains
	//    #GST_PAD_PROBE_TYPE_PULL
	size:   c.uint,
	ABI:    struct #raw_union {
		_gst_reserved: [4]rawptr,
		abi:           struct {
			flow_ret: FlowReturn,
		},
	},
}

PadTemplateClass :: struct {
	parent_class:  ObjectClass,
	pad_created:   #type proc "c" (templ: ^PadTemplate, pad: ^Pad),
	_gst_reserved: [4]rawptr,
}

// A GParamSpec derived structure for arrays of values.
ParamSpecArray :: struct {
	// super class
	parent_instance: gobject.ParamSpec,
	// the #GParamSpec of the type of values in the array
	element_spec:    ^gobject.ParamSpec,
}

// A GParamSpec derived structure that contains the meta data for fractional
// properties.
ParamSpecFraction :: struct {
	// super class
	parent_instance: gobject.ParamSpec,
	// minimal numerator
	min_num:         c.int,
	// minimal denominator
	min_den:         c.int,
	// maximal numerator
	max_num:         c.int,
	// maximal denominator
	max_den:         c.int,
	// default numerator
	def_num:         c.int,
	// default denominator
	def_den:         c.int,
}

// The #GstParentBufferMeta is a #GstMeta which can be attached to a #GstBuffer
// to hold a reference to another buffer that is only released when the child
// #GstBuffer is released.
//
// Typically, #GstParentBufferMeta is used when the child buffer is directly
// using the #GstMemory of the parent buffer, and wants to prevent the parent
// buffer from being returned to a buffer pool until the #GstMemory is available
// for re-use.
ParentBufferMeta :: struct {
	// the parent #GstMeta structure
	parent: Meta,
	// the #GstBuffer on which a reference is being held.
	buffer: ^Buffer,
}

// Opaque structure.
ParseContext :: struct {}

PipelineClass :: struct {
	parent_class:  BinClass,
	_gst_reserved: [4]rawptr,
}

PipelinePrivate :: struct {}

PluginClass :: struct {}

// A plugin should export a variable of this type called plugin_desc. The plugin
// loader will use the data provided there to initialize the plugin.
//
// The @licence parameter must be one of: LGPL, GPL, QPL, GPL/QPL, MPL,
// BSD, MIT/X11, Proprietary, unknown.
PluginDesc :: struct {
	// the major version number of core that plugin was compiled for
	major_version:    c.int,
	// the minor version number of core that plugin was compiled for
	minor_version:    c.int,
	// a unique name of the plugin
	name:             cstring,
	// description of plugin
	description:      cstring,
	// pointer to the init function of this plugin.
	plugin_init:      PluginInitFunc,
	// version of the plugin
	version:          cstring,
	// effective license of plugin
	license:          cstring,
	// source module plugin belongs to
	source:           cstring,
	// shipped package plugin belongs to
	package_:         cstring,
	// URL to provider of plugin
	origin:           cstring,
	// date time string in ISO 8601
	//     format (or rather, a subset thereof), or %NULL. Allowed are the
	//     following formats: "YYYY-MM-DD" and "YYY-MM-DDTHH:MMZ" (with
	//     'T' a separator and 'Z' indicating UTC/Zulu time). This field
	//     should be set via the GST_PACKAGE_RELEASE_DATETIME
	//     preprocessor macro.
	release_datetime: cstring,
	_gst_reserved:    [4]rawptr,
}

PluginFeatureClass :: struct {}

// A #GstPoll keeps track of file descriptors much like fd_set (used with
// select ()) or a struct pollfd array (used with poll ()). Once created with
// gst_poll_new(), the set can be used to wait for file descriptors to be
// readable and/or writable. It is possible to make this wait be controlled
// by specifying %TRUE for the @controllable flag when creating the set (or
// later calling gst_poll_set_controllable()).
//
// New file descriptors are added to the set using gst_poll_add_fd(), and
// removed using gst_poll_remove_fd(). Controlling which file descriptors
// should be waited for to become readable and/or writable are done using
// gst_poll_fd_ctl_read(), gst_poll_fd_ctl_write() and gst_poll_fd_ctl_pri().
//
// Use gst_poll_wait() to wait for the file descriptors to actually become
// readable and/or writable, or to timeout if no file descriptor is available
// in time. The wait can be controlled by calling gst_poll_restart() and
// gst_poll_set_flushing().
//
// Once the file descriptor set has been waited for, one can use
// gst_poll_fd_has_closed() to see if the file descriptor has been closed,
// gst_poll_fd_has_error() to see if it has generated an error,
// gst_poll_fd_can_read() to see if it is possible to read from the file
// descriptor, and gst_poll_fd_can_write() to see if it is possible to
// write to it.
Poll :: struct {}

// A file descriptor object.
PollFD :: struct {
	// a file descriptor
	fd:  c.int,
	idx: c.int,
}

// #GstPreset interface.
PresetInterface :: struct {
	// parent interface type.
	parent:             gobject.TypeInterface,
	// virtual method to get list of presets
	get_preset_names:   #type proc "c" (preset: ^Preset) -> [^]cstring,
	// virtual methods to get properties that are persistent
	get_property_names: #type proc "c" (preset: ^Preset) -> [^]cstring,
	// virtual methods to load a preset into properties
	load_preset:        #type proc "c" (preset: ^Preset, name: cstring) -> b32,
	// virtual methods to save properties into a preset
	save_preset:        #type proc "c" (preset: ^Preset, name: cstring) -> b32,
	// virtual methods to rename a preset
	rename_preset:      #type proc "c" (
		preset: ^Preset,
		old_name: cstring,
		new_name: cstring,
	) -> b32,
	// virtual methods to remove a preset
	delete_preset:      #type proc "c" (preset: ^Preset, name: cstring) -> b32,
	// virtual methods to set textual meta data to a preset
	set_meta:           #type proc "c" (
		preset: ^Preset,
		name: cstring,
		tag: cstring,
		value: cstring,
	) -> b32,
	// virtual methods to get textual meta data from a preset
	get_meta:           #type proc "c" (
		preset: ^Preset,
		name: cstring,
		tag: cstring,
		value: ^cstring,
	) -> b32,
	_gst_reserved:      [4]rawptr,
}

// The #GstPromise object implements the container for values that may
// be available later. i.e. a Future or a Promise in
// <https://en.wikipedia.org/wiki/Futures_and_promises>.
// As with all Future/Promise-like functionality, there is the concept of the
// producer of the value and the consumer of the value.
//
// A #GstPromise is created with gst_promise_new() by the consumer and passed
// to the producer to avoid thread safety issues with the change callback.
// A #GstPromise can be replied to with a value (or an error) by the producer
// with gst_promise_reply(). The exact value returned is defined by the API
// contract of the producer and %NULL may be a valid reply.
// gst_promise_interrupt() is for the consumer to
// indicate to the producer that the value is not needed anymore and producing
// that value can stop.  The @GST_PROMISE_RESULT_EXPIRED state set by a call
// to gst_promise_expire() indicates to the consumer that a value will never
// be produced and is intended to be called by a third party that implements
// some notion of message handling such as #GstBus.
// A callback can also be installed at #GstPromise creation for
// result changes with gst_promise_new_with_change_func().
// The change callback can be used to chain #GstPromises's together as in the
// following example.
// |[<!-- language="C" -->
// const GstStructure *reply;
// GstPromise *p;
// if (gst_promise_wait (promise) != GST_PROMISE_RESULT_REPLIED)
//   return; // interrupted or expired value
// reply = gst_promise_get_reply (promise);
// if (error in reply)
//   return; // propagate error
// p = gst_promise_new_with_change_func (another_promise_change_func, user_data, notify);
// pass p to promise-using API
// ]|
//
// Each #GstPromise starts out with a #GstPromiseResult of
// %GST_PROMISE_RESULT_PENDING and only ever transitions once
// into one of the other #GstPromiseResult's.
//
// In order to support multi-threaded code, gst_promise_reply(),
// gst_promise_interrupt() and gst_promise_expire() may all be from
// different threads with some restrictions and the final result of the promise
// is whichever call is made first.  There are two restrictions on ordering:
//
// 1. That gst_promise_reply() and gst_promise_interrupt() cannot be called
// after gst_promise_expire()
// 2. That gst_promise_reply() and gst_promise_interrupt()
// cannot be called twice.
//
// The change function set with gst_promise_new_with_change_func() is
// called directly from either the gst_promise_reply(),
// gst_promise_interrupt() or gst_promise_expire() and can be called
// from an arbitrary thread.  #GstPromise using APIs can restrict this to
// a single thread or a subset of threads but that is entirely up to the API
// that uses #GstPromise.
Promise :: struct {
	// parent #GstMiniObject
	parent: MiniObject,
}

// Metadata type that holds information about a sample from a protection-protected
// track, including the information needed to decrypt it (if it is encrypted).
ProtectionMeta :: struct {
	// the parent #GstMeta.
	meta: Meta,
	// the cryptographic information needed to decrypt the sample.
	info: ^Structure,
}

ProxyPadClass :: struct {
	parent_class:  PadClass,
	_gst_reserved: [1]rawptr,
}

ProxyPadPrivate :: struct {}

// Queries can be performed on pads (gst_pad_query()) and elements
// (gst_element_query()). Please note that some queries might need a running
// pipeline to work.
//
// Queries can be created using the gst_query_new_*() functions.
// Query values can be set using gst_query_set_*(), and parsed using
// gst_query_parse_*() helpers.
//
// The following example shows how to query the duration of a pipeline:
// |[<!-- language="C" -->
//   GstQuery *query;
//   gboolean res;
//   query = gst_query_new_duration (GST_FORMAT_TIME);
//   res = gst_element_query (pipeline, query);
//   if (res) {
//     gint64 duration;
//     gst_query_parse_duration (query, NULL, &duration);
//     g_print ("duration = %"GST_TIME_FORMAT, GST_TIME_ARGS (duration));
//   } else {
//     g_print ("duration query failed...");
//   }
//   gst_query_unref (query);
// ]|
Query :: struct {
	// The parent #GstMiniObject type
	mini_object: MiniObject,
	// the #GstQueryType
	type_:       QueryType,
}

// #GstReferenceTimestampMeta can be used to attach alternative timestamps and
// possibly durations to a #GstBuffer. These are generally not according to
// the pipeline clock and could be e.g. the NTP timestamp when the media was
// captured.
//
// The reference is stored as a #GstCaps in @reference. Examples of valid
// references would be
//
//  * `timestamp/x-drivername-stream`: for timestamps that are locally
//    generated by some driver named `drivername` when generating the stream,
//    e.g. based on a frame counter
//  * `timestamp/x-ntp, host=pool.ntp.org, port=123`: for timestamps based on a
//    specific NTP server. Note that the host/port parameters might not always
//    be given.
//  * `timestamp/x-ptp, version=IEEE1588-2008, domain=1`: for timestamps based
//    on a given PTP clock.
//  * `timestamp/x-unix`: for timestamps based on the UNIX epoch according to
//    the local clock.
//
// Since 1.24 it can be serialized using gst_meta_serialize() and
// gst_meta_deserialize().
//
// Since 1.28 additional information about the timestamp can be provided via the
// optional @info structure. This should only be used for information about the
// timestamp and not for information about the clock source. The latter should
// be stored in the @reference instead.
//
// Interpretation of the fields of @info depends on the @reference.
ReferenceTimestampMeta :: struct {
	// the parent #GstMeta structure
	parent:    Meta,
	// identifier for the timestamp reference.
	reference: ^Caps,
	// timestamp
	timestamp: ClockTime,
	// duration, or %GST_CLOCK_TIME_NONE
	duration:  ClockTime,
	// Additional information about the timestamp.
	info:      ^Structure,
}

RegistryClass :: struct {
	parent_class: ObjectClass,
}

RegistryPrivate :: struct {}

// A #GstSample is a small object containing data, a type, timing and
// extra arbitrary information.
Sample :: struct {}

// This helper structure holds the relevant values for tracking the region of
// interest in a media file, called a segment.
//
// The structure can be used for two purposes:
//
//   * performing seeks (handling seek events)
//   * tracking playback regions (handling newsegment events)
//
// The segment is usually configured by the application with a seek event which
// is propagated upstream and eventually handled by an element that performs the seek.
//
// The configured segment is then propagated back downstream with a newsegment event.
// This information is then used to clip media to the segment boundaries.
//
// A segment structure is initialized with gst_segment_init(), which takes a #GstFormat
// that will be used as the format of the segment values. The segment will be configured
// with a start value of 0 and a stop/duration of -1, which is undefined. The default
// rate and applied_rate is 1.0.
//
// The public duration field contains the duration of the segment. When using
// the segment for seeking, the start and time members should normally be left
// to their default 0 value. The stop position is left to -1 unless explicitly
// configured to a different value after a seek event.
//
// The current position in the segment should be set by changing the position
// member in the structure.
//
// For elements that perform seeks, the current segment should be updated with the
// gst_segment_do_seek() and the values from the seek event. This method will update
// all the segment fields. The position field will contain the new playback position.
// If the start_type was different from GST_SEEK_TYPE_NONE, playback continues from
// the position position, possibly with updated flags or rate.
//
// For elements that want to use #GstSegment to track the playback region,
// update the segment fields with the information from the newsegment event.
// The gst_segment_clip() method can be used to check and clip
// the media data to the segment boundaries.
//
// For elements that want to synchronize to the pipeline clock, gst_segment_to_running_time()
// can be used to convert a timestamp to a value that can be used to synchronize
// to the clock. This function takes into account the base as well as
// any rate or applied_rate conversions.
//
// For elements that need to perform operations on media data in stream_time,
// gst_segment_to_stream_time() can be used to convert a timestamp and the segment
// info to stream time (which is always between 0 and the duration of the stream).
Segment :: struct {
	// flags for this segment
	flags:         SegmentFlags,
	// the playback rate of the segment is set in response to a seek
	//                event and, without any seek, the value should be `1.0`. This
	//                value is used by elements that synchronize buffer [running
	//                times](additional/design/synchronisation.md#running-time) on
	//                the clock (usually the sink elements), leading to consuming
	//                buffers faster (for a value `> 1.0`) or slower (for `0.0 <
	//                value < 1.0`) than normal playback speed. The rate also
	//                defines the playback direction, meaning that when the value is
	//                lower than `0.0`, the playback happens in reverse, and the
	//                [stream-time](additional/design/synchronisation.md#stream-time)
	//                is going backward. The `rate` value should never be `0.0`.
	rate:          c.double,
	// The applied rate is the rate that has been applied to the stream.
	//                The effective/resulting playback rate of a stream is
	//                `rate * applied_rate`.
	//                The applied rate can be set by source elements when a server is
	//                sending the stream with an already modified playback speed
	//                rate. Filter elements that modify the stream in a way that
	//                modifies the playback speed should also modify the applied
	//                rate. For example the #videorate element when its
	//                #videorate:rate property is set will set the applied rate of
	//                the segment it pushed downstream. Also #scaletempo applies the
	//                input segment rate to the stream and outputs a segment with
	//                rate=1.0 and applied_rate=<inputsegment.rate>.
	applied_rate:  c.double,
	// the unit used for all of the segment's values.
	format:        Format,
	// the running time (plus elapsed time, see offset) of the
	//                segment [start](GstSegment.start) ([stop](GstSegment.stop) if
	//                rate < 0.0).
	base:          u64,
	// the offset expresses the elapsed time (in buffer timestamps)
	//                before a seek with its start (stop if rate < 0.0) seek type
	//                set to #GST_SEEK_TYPE_NONE, the value is set to the position
	//                of the segment at the time of the seek.
	offset:        u64,
	// the start time of the segment (in buffer timestamps)
	//                [(PTS)](GstBuffer.pts), that is the timestamp of the first
	//                buffer to output inside the segment (last one during
	//                reverse playback). For example decoders will
	//                [clip](gst_segment_clip) out the buffers before the start
	//                time.
	start:         u64,
	// the stop time of the segment (in buffer timestamps)
	//                [(PTS)](GstBuffer.pts), that is the timestamp of the last
	//                buffer to output inside the segment (first one during
	//                reverse playback). For example decoders will
	//                [clip](gst_segment_clip) out buffers after the stop time.
	stop:          u64,
	// the stream time of the segment [start](GstSegment.start)
	//                ([stop](GstSegment.stop) if rate < 0.0).
	time:          u64,
	// the buffer timestamp position in the segment is supposed to be
	//                updated by elements such as sources, demuxers or parsers to
	//                track progress by setting it to the last pushed buffer' end time
	//                ([timestamp](GstBuffer.pts) + #GstBuffer.duration) for that
	//                specific segment. The position is used when reconfiguring the
	//                segment with #gst_segment_do_seek when the seek is only
	//                updating the segment (see [offset](GstSegment.offset)).
	position:      u64,
	// the duration of the segment is the maximum absolute difference
	//                between #GstSegment.start and #GstSegment.stop if stop is not
	//                set, otherwise it should be the difference between those
	//                two values. This should be set by elements that know the
	//                overall stream duration (like demuxers) and will be used when
	//                seeking with #GST_SEEK_TYPE_END.
	duration:      u64,
	_gst_reserved: [4]rawptr,
}

// The #GstSharedTaskPoolClass object.
SharedTaskPoolClass :: struct {
	parent_class:  TaskPoolClass,
	_gst_reserved: [4]rawptr,
}

SharedTaskPoolPrivate :: struct {}

// Data structure to initialize #GstCaps from a string description usually
// used in conjunction with GST_STATIC_CAPS() and gst_static_caps_get() to
// instantiate a #GstCaps.
StaticCaps :: struct {
	// the cached #GstCaps
	caps:          ^Caps,
	// a string describing a caps
	string_:       cstring,
	_gst_reserved: [4]rawptr,
}

// Structure describing the #GstStaticPadTemplate.
StaticPadTemplate :: struct {
	// the name of the template
	name_template: cstring,
	// the direction of the template
	direction:     PadDirection,
	// the presence of the template
	presence:      PadPresence,
	// the caps of the template.
	static_caps:   StaticCaps,
}

// GstStream class structure
StreamClass :: struct {
	// the parent class structure
	parent_class:  ObjectClass,
	_gst_reserved: [4]rawptr,
}

// GstStreamCollection class structure
StreamCollectionClass :: struct {
	// the parent class structure
	parent_class:  ObjectClass,
	// default signal handler for the stream-notify signal
	stream_notify: #type proc "c" (
		collection: ^StreamCollection,
		stream: ^Stream,
		pspec: ^gobject.ParamSpec,
	),
	_gst_reserved: [4]rawptr,
}

StreamCollectionPrivate :: struct {}

StreamPrivate :: struct {}

// A #GstStructure is a collection of key/value pairs. The keys are expressed as
// GQuarks and the values can be of any GType.
//
// In addition to the key/value pairs, a #GstStructure also has a name. The name
// starts with a letter and can be filled by letters, numbers and any of
// "/-_.:".
//
// #GstStructure is used by various GStreamer subsystems to store information in
// a flexible and extensible way. A #GstStructure does not have a refcount
// because it usually is part of a higher level object such as #GstCaps,
// #GstMessage, #GstEvent, #GstQuery. It provides a means to enforce mutability
// using the refcount of the parent with the gst_structure_set_parent_refcount()
// method.
//
// A #GstStructure can be created with gst_structure_new_empty() or
// gst_structure_new(), which both take a name and an optional set of key/value
// pairs along with the types of the values.
//
// Field values can be changed with gst_structure_set_value() or
// gst_structure_set().
//
// Field values can be retrieved with gst_structure_get_value() or the more
// convenient gst_structure_get_*() functions.
//
// Fields can be removed with gst_structure_remove_field() or
// gst_structure_remove_fields().
//
// Strings in structures must be ASCII or UTF-8 encoded. Other encodings are not
// allowed. Strings may be %NULL however.
//
// ## The serialization format
//
// GstStructure serialization format serialize the GstStructure name,
// keys/GType/values in a comma separated list with the structure name as first
// field without value followed by separated key/value pairs in the form
// `key=value`, for example:
//
// ```
// a-structure, key=value
// ````
//
// The values type will be inferred if not explicitly specified with the
// `(GTypeName)value` syntax, for example the following struct will have one
// field called 'is-string' which has the string 'true' as a value:
//
// ```
// a-struct, field-is-string=(string)true, field-is-boolean=true
// ```
//
// *Note*: without specifying `(string), `field-is-string` type would have been
// inferred as boolean.
//
// *Note*: we specified `(string)` as a type even if `gchararray` is the actual
// GType name as for convenience some well known types have been aliased or
// abbreviated.
//
// To avoid specifying the type, you can give some hints to the "type system".
// For example to specify a value as a double, you should add a decimal (ie. `1`
// is an `int` while `1.0` is a `double`).
//
// *Note*: when a structure is serialized with #gst_structure_to_string, all
// values are explicitly typed.
//
// Some types have special delimiters:
//
// - [GstValueArray](GST_TYPE_ARRAY) are inside "less and greater than" (`<` and
//   `>`). For example `a-structure, array=<1, 2, 3>
// - Ranges are inside brackets (`[` and `]`). For example `a-structure,
//   range=[1, 6, 2]` 1 being the min value, 6 the maximum and 2 the step. To
//   specify a #GST_TYPE_INT64_RANGE you need to explicitly specify it like:
//   `a-structure, a-int64-range=(gint64) [1, 5]`
// - [GstValueList](GST_TYPE_LIST) are inside curly brackets (`{` and `}`).
//   For example `a-structure, list={1, 2, 3}`
// - [GStrv](G_TYPE_STRV) are inside "less and greater than" (`<` and
//   `>`) and each string is double-quoted.
//   For example `a-structure, strv=(GStrv)<"foo", "bar">`. Since 1.26.0.
//
// Structures are delimited either by a null character `\0` or a semicolon `;`
// the latter allowing to store multiple structures in the same string (see
// #GstCaps).
//
// Quotes are used as "default" delimiters and can be used around any types that
// don't use other delimiters (for example `a-struct, i=(int)"1"`). They are use
// to allow adding spaces or special characters (such as delimiters,
// semicolumns, etc..) inside strings and you can use backslashes `\` to escape
// characters inside them, for example:
//
// ```
// a-struct, special="\"{[(;)]}\" can be used inside quotes"
// ```
//
// They also allow for nested structure, such as:
//
// ```
// a-struct, nested=(GstStructure)"nested-struct, nested=true"
// ```
//
// Since 1.20, nested structures and caps can be specified using brackets (`[`
// and `]`), for example:
//
// ```
// a-struct, nested=[nested-struct, nested=true]
// ```
//
// > *note*: gst_structure_to_string() won't use that syntax for backward
// > compatibility reason, gst_structure_serialize_full() has been added for
// > that purpose.
Structure :: struct {
	// the GType of a structure
	type_: c.size_t,
	name:  glib.Quark,
}

SystemClockClass :: struct {
	parent_class:  ClockClass,
	_gst_reserved: [4]rawptr,
}

SystemClockPrivate :: struct {}

// List of tags and values used to describe media metadata.
//
// Strings in structures must be ASCII or UTF-8 encoded. Other encodings are
// not allowed. Strings must not be empty or %NULL.
TagList :: struct {
	// the parent type
	mini_object: MiniObject,
}

// #GstTagSetterInterface interface.
TagSetterInterface :: struct {
	// parent interface type.
	g_iface: gobject.TypeInterface,
}

TaskClass :: struct {
	parent_class:  ObjectClass,
	pool:          ^TaskPool,
	_gst_reserved: [4]rawptr,
}

// The #GstTaskPoolClass object.
TaskPoolClass :: struct {
	// the parent class structure
	parent_class:   ObjectClass,
	// prepare the threadpool
	prepare:        #type proc "c" (pool: ^TaskPool, error_: ^^glib.Error),
	// make sure all threads are stopped
	cleanup:        #type proc "c" (pool: ^TaskPool),
	// start a new thread
	push:           #type proc "c" (
		pool: ^TaskPool,
		func: TaskPoolFunction,
		user_data: rawptr,
		error_: ^^glib.Error,
	) -> rawptr,
	// join a thread
	join:           #type proc "c" (pool: ^TaskPool, id: rawptr),
	dispose_handle: #type proc "c" (pool: ^TaskPool, id: rawptr),
	_gst_reserved:  [3]rawptr,
}

TaskPrivate :: struct {}

// Structure for storing a timestamp and a value.
TimedValue :: struct {
	// timestamp of the value change
	timestamp: ClockTime,
	// the corresponding value
	value:     c.double,
}

// #GstToc functions are used to create/free #GstToc and #GstTocEntry structures.
// Also they are used to convert #GstToc into #GstStructure and vice versa.
//
// #GstToc lets you to inform other elements in pipeline or application that playing
// source has some kind of table of contents (TOC). These may be chapters, editions,
// angles or other types. For example: DVD chapters, Matroska chapters or cue sheet
// TOC. Such TOC will be useful for applications to display instead of just a
// playlist.
//
// Using TOC is very easy. Firstly, create #GstToc structure which represents root
// contents of the source. You can also attach TOC-specific tags to it. Then fill
// it with #GstTocEntry entries by appending them to the #GstToc using
// gst_toc_append_entry(), and appending subentries to a #GstTocEntry using
// gst_toc_entry_append_sub_entry().
//
// Note that root level of the TOC can contain only either editions or chapters. You
// should not mix them together at the same level. Otherwise you will get serialization
// /deserialization errors. Make sure that no one of the entries has negative start and
//  stop values.
//
// Use gst_event_new_toc() to create a new TOC #GstEvent, and gst_event_parse_toc() to
// parse received TOC event. Use gst_event_new_toc_select() to create a new TOC select #GstEvent,
// and gst_event_parse_toc_select() to parse received TOC select event. The same rule for
// the #GstMessage: gst_message_new_toc() to create new TOC #GstMessage, and
// gst_message_parse_toc() to parse received TOC message.
//
// TOCs can have global scope or current scope. Global scope TOCs contain
// all entries that can possibly be selected using a toc select event, and
// are what an application is usually interested in. TOCs with current scope
// only contain the parts of the TOC relevant to the currently selected/playing
// stream; the current scope TOC is used by downstream elements such as muxers
// to write correct TOC entries when transcoding files, for example. When
// playing a DVD, the global TOC would contain a hierarchy of all titles,
// chapters and angles, for example, while the current TOC would only contain
// the chapters for the currently playing title if playback of a specific
// title was requested.
//
// Applications and plugins should not rely on TOCs having a certain kind of
// structure, but should allow for different alternatives. For example, a
// simple CUE sheet embedded in a file may be presented as a flat list of
// track entries, or could have a top-level edition node (or some other
// alternative type entry) with track entries underneath that node; or even
// multiple top-level edition nodes (or some other alternative type entries)
// each with track entries underneath, in case the source file has extracted
// a track listing from different sources).
Toc :: struct {}

TocEntry :: struct {}

// #GstTocSetterInterface interface.
TocSetterInterface :: struct {
	// parent interface type.
	g_iface: gobject.TypeInterface,
}

TracerClass :: struct {
	parent_class:  ObjectClass,
	_gst_reserved: [4]rawptr,
}

TracerFactoryClass :: struct {}

TracerPrivate :: struct {}

TracerRecordClass :: struct {}

// The following functions allow you to detect the media type of an unknown
// stream.
TypeFind :: struct {
	// Method to peek data.
	peek:          #type proc "c" (data: rawptr, offset: i64, size: c.uint) -> ^u8,
	// Method to suggest #GstCaps with a given probability.
	suggest:       #type proc "c" (data: rawptr, probability: c.uint, caps: ^Caps),
	// The data used by the caller of the typefinding function.
	data:          rawptr,
	// Returns the length of current data.
	get_length:    #type proc "c" (data: rawptr) -> u64,
	_gst_reserved: [4]rawptr,
}

TypeFindFactoryClass :: struct {}

// Any #GstElement using this interface should implement these methods.
URIHandlerInterface :: struct {
	// The parent interface type
	parent:        gobject.TypeInterface,
	// Method to tell whether the element handles source or sink URI.
	get_type:      #type proc "c" (type_: c.size_t) -> URIType,
	// Method to return the list of protocols handled by the element.
	get_protocols: #type proc "c" (type_: c.size_t) -> [^]cstring,
	// Method to return the URI currently handled by the element.
	get_uri:       #type proc "c" (handler: ^URIHandler) -> cstring,
	// Method to set a new URI.
	set_uri:       #type proc "c" (
		handler: ^URIHandler,
		uri: cstring,
		error_: ^^glib.Error,
	) -> b32,
}

// A #GstUri object can be used to parse and split a URI string into its
// constituent parts. Two #GstUri objects can be joined to make a new #GstUri
// using the algorithm described in RFC3986.
Uri :: struct {}

// VTable for the #GValue @type.
ValueTable :: struct {
	// a #GType
	type_:                  c.size_t,
	// a #GstValueCompareFunc
	compare:                ValueCompareFunc,
	// a #GstValueSerializeFunc
	serialize:              ValueSerializeFunc,
	// a #GstValueDeserializeFunc
	deserialize:            ValueDeserializeFunc,
	// a #GstValueDeserializeWithPSpecFunc
	deserialize_with_pspec: ValueDeserializeWithPSpecFunc,
	// a #GstValueHashFunc
	hash:                   ValueHashFunc,
	_gst_reserved:          [2]rawptr,
}

// #GstVecDeque is an object that provides standard double-ended queue (deque)
// functionality based on an array instead of linked lists. This reduces the
// overhead caused by memory management by a large factor.
VecDeque :: struct {}

// Memory is usually created by allocators with a gst_allocator_alloc()
// method call. When %NULL is used as the allocator, the default allocator will
// be used.
//
// New allocators can be registered with gst_allocator_register().
// Allocators are identified by name and can be retrieved with
// gst_allocator_find(). gst_allocator_set_default() can be used to change the
// default allocator.
//
// New memory can be created with gst_memory_new_wrapped() that wraps the memory
// allocated elsewhere.
// parent: Object
Allocator :: struct {
	using _:                 Object,
	mem_type:                cstring,
	// the implementation of the GstMemoryMapFunction
	mem_map:                 MemoryMapFunction,
	// the implementation of the GstMemoryUnmapFunction
	mem_unmap:               MemoryUnmapFunction,
	// the implementation of the GstMemoryCopyFunction
	mem_copy:                MemoryCopyFunction,
	// the implementation of the GstMemoryShareFunction
	mem_share:               MemoryShareFunction,
	// the implementation of the GstMemoryIsSpanFunction
	mem_is_span:             MemoryIsSpanFunction,
	// the implementation of the GstMemoryMapFullFunction.
	//      Will be used instead of @mem_map if present. (Since: 1.6)
	mem_map_full:            MemoryMapFullFunction,
	// the implementation of the GstMemoryUnmapFullFunction.
	//      Will be used instead of @mem_unmap if present. (Since: 1.6)
	mem_unmap_full:          MemoryUnmapFullFunction,
	_gst_reserved_Allocator: [2]rawptr,
	priv:                    ^AllocatorPrivate,
}

// #GstBin is an element that can contain other #GstElement, allowing them to be
// managed as a group.
// Pads from the child elements can be ghosted to the bin, see #GstGhostPad.
// This makes the bin look like any other elements and enables creation of
// higher-level abstraction elements.
//
// A new #GstBin is created with gst_bin_new(). Use a #GstPipeline instead if you
// want to create a toplevel bin because a normal bin doesn't have a bus or
// handle clock distribution of its own.
//
// After the bin has been created you will typically add elements to it with
// gst_bin_add(). You can remove elements with gst_bin_remove().
//
// An element can be retrieved from a bin with gst_bin_get_by_name(), using the
// elements name. gst_bin_get_by_name_recurse_up() is mainly used for internal
// purposes and will query the parent bins when the element is not found in the
// current bin.
//
// An iterator of elements in a bin can be retrieved with
// gst_bin_iterate_elements(). Various other iterators exist to retrieve the
// elements in a bin.
//
// gst_object_unref() is used to drop your reference to the bin.
//
// The #GstBin::element-added signal is fired whenever a new element is added to
// the bin. Likewise the #GstBin::element-removed signal is fired whenever an
// element is removed from the bin.
//
// A #GstBin internally intercepts every #GstMessage posted by its children and
// implements the following default behaviour for each of them:
//
// * %GST_MESSAGE_EOS: This message is only posted by sinks in the PLAYING
// state. If all sinks posted the EOS message, this bin will post and EOS
// message upwards.
//
// * %GST_MESSAGE_SEGMENT_START: Just collected and never forwarded upwards.
//   The messages are used to decide when all elements have completed playback
//   of their segment.
//
// * %GST_MESSAGE_SEGMENT_DONE: Is posted by #GstBin when all elements that posted
//   a SEGMENT_START have posted a SEGMENT_DONE.
//
// * %GST_MESSAGE_DURATION_CHANGED: Is posted by an element that detected a change
//   in the stream duration. The duration change is posted to the
//   application so that it can refetch the new duration with a duration
//   query.
//
//   Note that these messages can be posted before the bin is prerolled, in which
//   case the duration query might fail.
//
//   Note also that there might be a discrepancy (due to internal buffering/queueing)
//   between the stream being currently displayed and the returned duration query.
//
//   Applications might want to also query for duration (and changes) by
//   listening to the %GST_MESSAGE_STREAM_START message, signaling the active start
//   of a (new) stream.
//
// * %GST_MESSAGE_CLOCK_LOST: This message is posted by an element when it
//   can no longer provide a clock.
//
//   The default bin behaviour is to check if the lost clock was the one provided
//   by the bin. If so and the bin is currently in the PLAYING state, the message
//   is forwarded to the bin parent.
//
//   This message is also generated when a clock provider is removed from
//   the bin. If this message is received by the application, it should
//   PAUSE the pipeline and set it back to PLAYING to force a new clock
//   distribution.
//
// * %GST_MESSAGE_CLOCK_PROVIDE: This message is generated when an element
//   can provide a clock. This mostly happens when a new clock
//   provider is added to the bin.
//
//   The default behaviour of the bin is to mark the currently selected clock as
//   dirty, which will perform a clock recalculation the next time the bin is
//   asked to provide a clock.
//
//   This message is never sent to the application but is forwarded to
//   the parent of the bin.
//
// * OTHERS: posted upwards.
//
// A #GstBin implements the following default behaviour for answering to a
// #GstQuery:
//
// * %GST_QUERY_DURATION: The bin will forward the query to all sink
//   elements contained within and will return the maximum value.
//   If no sinks are available in the bin, the query fails.
//
// * %GST_QUERY_POSITION: The query is sent to all sink elements in the bin and the
//   MAXIMUM of all values is returned. If no sinks are available in the bin,
//   the query fails.
//
// * OTHERS: the query is forwarded to all sink elements, the result
//   of the first sink that answers the query successfully is returned. If no
//   sink is in the bin, the query fails.
//
// A #GstBin will by default forward any event sent to it to all sink
// ( %GST_EVENT_TYPE_UPSTREAM ) or source ( %GST_EVENT_TYPE_DOWNSTREAM ) elements
// depending on the event type.
//
// If all the elements return %TRUE, the bin will also return %TRUE, else %FALSE
// is returned. If no elements of the required type are in the bin, the event
// handler will return %TRUE.
// parent: Element
Bin :: struct {
	using _:           Element,
	// the number of children in this bin
	numchildren:       c.int,
	// the list of children in this bin
	children:          ^glib.List,
	// updated whenever @children changes
	children_cookie:   u32,
	// internal bus for handling child messages
	child_bus:         ^Bus,
	// queued and cached messages
	messages:          ^glib.List,
	// the bin is currently calculating its state
	polling:           b32,
	// the bin needs to recalculate its state (deprecated)
	state_dirty:       b32,
	// the bin needs to select a new clock
	clock_dirty:       b32,
	// the last clock selected
	provided_clock:    ^Clock,
	// the element that provided @provided_clock
	clock_provider:    ^Element,
	priv:              ^BinPrivate,
	_gst_reserved_Bin: [4]rawptr,
}

// A fundamental type that describes a 64-bit bitmask
Bitmask :: struct {}

// A #GstBufferPool is an object that can be used to pre-allocate and recycle
// buffers of the same size and with the same properties.
//
// A #GstBufferPool is created with gst_buffer_pool_new().
//
// Once a pool is created, it needs to be configured. A call to
// gst_buffer_pool_get_config() returns the current configuration structure from
// the pool. With gst_buffer_pool_config_set_params() and
// gst_buffer_pool_config_set_allocator() the bufferpool parameters and
// allocator can be configured. Other properties can be configured in the pool
// depending on the pool implementation.
//
// A bufferpool can have extra options that can be enabled with
// gst_buffer_pool_config_add_option(). The available options can be retrieved
// with gst_buffer_pool_get_options(). Some options allow for additional
// configuration properties to be set.
//
// After the configuration structure has been configured,
// gst_buffer_pool_set_config() updates the configuration in the pool. This can
// fail when the configuration structure is not accepted.
//
// After the pool has been configured, it can be activated with
// gst_buffer_pool_set_active(). This will preallocate the configured resources
// in the pool.
//
// When the pool is active, gst_buffer_pool_acquire_buffer() can be used to
// retrieve a buffer from the pool.
//
// Buffers allocated from a bufferpool will automatically be returned to the
// pool with gst_buffer_pool_release_buffer() when their refcount drops to 0.
//
// The bufferpool can be deactivated again with gst_buffer_pool_set_active().
// All further gst_buffer_pool_acquire_buffer() calls will return an error. When
// all buffers are returned to the pool they will be freed.
// parent: Object
BufferPool :: struct {
	// the parent structure
	using _:                  Object,
	// whether the pool is currently gathering back outstanding buffers
	flushing:                 c.int,
	priv:                     ^BufferPoolPrivate,
	_gst_reserved_BufferPool: [4]rawptr,
}

// The #GstBus is an object responsible for delivering #GstMessage packets in
// a first-in first-out way from the streaming threads (see #GstTask) to the
// application.
//
// Since the application typically only wants to deal with delivery of these
// messages from one thread, the GstBus will marshall the messages between
// different threads. This is important since the actual streaming of media
// is done in another thread than the application.
//
// The GstBus provides support for #GSource based notifications. This makes it
// possible to handle the delivery in the glib #GMainLoop.
//
// The #GSource callback function gst_bus_async_signal_func() can be used to
// convert all bus messages into signal emissions.
//
// A message is posted on the bus with the gst_bus_post() method. With the
// gst_bus_peek() and gst_bus_pop() methods one can look at or retrieve a
// previously posted message.
//
// The bus can be polled with the gst_bus_poll() method. This methods blocks
// up to the specified timeout value until one of the specified messages types
// is posted on the bus. The application can then gst_bus_pop() the messages
// from the bus to handle them.
// Alternatively the application can register an asynchronous bus function
// using gst_bus_add_watch_full() or gst_bus_add_watch(). This function will
// install a #GSource in the default glib main loop and will deliver messages
// a short while after they have been posted. Note that the main loop should
// be running for the asynchronous callbacks.
//
// It is also possible to get messages from the bus without any thread
// marshalling with the gst_bus_set_sync_handler() method. This makes it
// possible to react to a message in the same thread that posted the
// message on the bus. This should only be used if the application is able
// to deal with messages from different threads.
//
// Every #GstPipeline has one bus.
//
// Note that a #GstPipeline will set its bus into flushing state when changing
// from READY to NULL state.
// parent: Object
Bus :: struct {
	// the parent structure
	using _:           Object,
	priv:              ^BusPrivate,
	_gst_reserved_Bus: [4]rawptr,
}

// GStreamer uses a global clock to synchronize the plugins in a pipeline.
// Different clock implementations are possible by implementing this abstract
// base class or, more conveniently, by subclassing #GstSystemClock.
//
// The #GstClock returns a monotonically increasing time with the method
// gst_clock_get_time(). Its accuracy and base time depend on the specific
// clock implementation but time is always expressed in nanoseconds. Since the
// baseline of the clock is undefined, the clock time returned is not
// meaningful in itself, what matters are the deltas between two clock times.
// The time returned by a clock is called the absolute time.
//
// The pipeline uses the clock to calculate the running time. Usually all
// renderers synchronize to the global clock using the buffer timestamps, the
// #GST_EVENT_SEGMENT events and the element's base time, see #GstPipeline.
//
// A clock implementation can support periodic and single shot clock
// notifications both synchronous and asynchronous.
//
// One first needs to create a #GstClockID for the periodic or single shot
// notification using gst_clock_new_single_shot_id() or
// gst_clock_new_periodic_id().
//
// To perform a blocking wait for the specific time of the #GstClockID use
// gst_clock_id_wait(). To receive a callback when the specific time is reached
// in the clock use gst_clock_id_wait_async(). Both these calls can be
// interrupted with the gst_clock_id_unschedule() call. If the blocking wait is
// unscheduled a return value of #GST_CLOCK_UNSCHEDULED is returned.
//
// Periodic callbacks scheduled async will be repeatedly called automatically
// until they are unscheduled. To schedule a sync periodic callback,
// gst_clock_id_wait() should be called repeatedly.
//
// The async callbacks can happen from any thread, either provided by the core
// or from a streaming thread. The application should be prepared for this.
//
// A #GstClockID that has been unscheduled cannot be used again for any wait
// operation, a new #GstClockID should be created and the old unscheduled one
// should be destroyed with gst_clock_id_unref().
//
// It is possible to perform a blocking wait on the same #GstClockID from
// multiple threads. However, registering the same #GstClockID for multiple
// async notifications is not possible, the callback will only be called for
// the thread registering the entry last.
//
// None of the wait operations unref the #GstClockID, the owner is responsible
// for unreffing the ids itself. This holds for both periodic and single shot
// notifications. The reason being that the owner of the #GstClockID has to
// keep a handle to the #GstClockID to unblock the wait on FLUSHING events or
// state changes and if the entry would be unreffed automatically, the handle
// might become invalid without any notification.
//
// These clock operations do not operate on the running time, so the callbacks
// will also occur when not in PLAYING state as if the clock just keeps on
// running. Some clocks however do not progress when the element that provided
// the clock is not PLAYING.
//
// When a clock has the #GST_CLOCK_FLAG_CAN_SET_MASTER flag set, it can be
// slaved to another #GstClock with gst_clock_set_master(). The clock will
// then automatically be synchronized to this master clock by repeatedly
// sampling the master clock and the slave clock and recalibrating the slave
// clock with gst_clock_set_calibration(). This feature is mostly useful for
// plugins that have an internal clock but must operate with another clock
// selected by the #GstPipeline.  They can track the offset and rate difference
// of their internal clock relative to the master clock by using the
// gst_clock_get_calibration() function.
//
// The master/slave synchronisation can be tuned with the #GstClock:timeout,
// #GstClock:window-size and #GstClock:window-threshold properties.
// The #GstClock:timeout property defines the interval to sample the master
// clock and run the calibration functions. #GstClock:window-size defines the
// number of samples to use when calibrating and #GstClock:window-threshold
// defines the minimum number of samples before the calibration is performed.
// parent: Object
Clock :: struct {
	// the parent structure
	using _:             Object,
	priv:                ^ClockPrivate,
	_gst_reserved_Clock: [4]rawptr,
}

// A base class for value mapping objects that attaches control sources to #GObject
// properties. Such an object is taking one or more #GstControlSource instances,
// combines them and maps the resulting value to the type and value range of the
// bound property.
// parent: Object
ControlBinding :: struct {
	// the parent structure
	using _:             Object,
	// name of the property of this binding
	name_ControlBinding: cstring,
	// #GParamSpec for this property
	pspec:               ^gobject.ParamSpec,
	object:              ^Object,
	disabled:            b32,
	ABI:                 struct #raw_union {
		abi:           struct {
			priv: ^ControlBindingPrivate,
		},
		_gst_reserved: [4]rawptr,
	},
}

// The #GstControlSource is a base class for control value sources that could
// be used to get timestamp-value pairs. A control source essentially is a
// function over time.
//
// A #GstControlSource is used by first getting an instance of a specific
// control-source, creating a binding for the control-source to the target property
// of the element and then adding the binding to the element. The binding will
// convert the data types and value range to fit to the bound property.
//
// For implementing a new #GstControlSource one has to implement
// #GstControlSourceGetValue and #GstControlSourceGetValueArray functions.
// These are then used by gst_control_source_get_value() and
// gst_control_source_get_value_array() to get values for specific timestamps.
// parent: Object
ControlSource :: struct {
	// the parent structure
	using _:                     Object,
	// Function for returning a value for a given timestamp
	get_value:                   ControlSourceGetValue,
	// Function for returning a values array for a given timestamp
	get_value_array:             ControlSourceGetValueArray,
	_gst_reserved_ControlSource: [4]rawptr,
}

// #GstDevice are objects representing a device, they contain
// relevant metadata about the device, such as its class and the #GstCaps
// representing the media types it can produce or handle.
//
// #GstDevice are created by #GstDeviceProvider objects which can be
// aggregated by #GstDeviceMonitor objects.
// parent: Object
Device :: struct {
	// The parent #GstObject structure.
	using _:              Object,
	priv:                 ^DevicePrivate,
	_gst_reserved_Device: [4]rawptr,
}

// Applications should create a #GstDeviceMonitor when they want
// to probe, list and monitor devices of a specific type. The
// #GstDeviceMonitor will create the appropriate
// #GstDeviceProvider objects and manage them. It will then post
// messages on its #GstBus for devices that have been added and
// removed.
//
// The device monitor will monitor all devices matching the filters that
// the application has set.
//
// The basic use pattern of a device monitor is as follows:
// |[
//   static gboolean
//   my_bus_func (GstBus * bus, GstMessage * message, gpointer user_data)
//   {
//      GstDevice *device;
//      gchar *name;
//
//      switch (GST_MESSAGE_TYPE (message)) {
//        case GST_MESSAGE_DEVICE_ADDED:
//          gst_message_parse_device_added (message, &device);
//          name = gst_device_get_display_name (device);
//          g_print("Device added: %s\n", name);
//          g_free (name);
//          gst_object_unref (device);
//          break;
//        case GST_MESSAGE_DEVICE_REMOVED:
//          gst_message_parse_device_removed (message, &device);
//          name = gst_device_get_display_name (device);
//          g_print("Device removed: %s\n", name);
//          g_free (name);
//          gst_object_unref (device);
//          break;
//        default:
//          break;
//      }
//
//      return G_SOURCE_CONTINUE;
//   }
//
//   GstDeviceMonitor *
//   setup_raw_video_source_device_monitor (void) {
//      GstDeviceMonitor *monitor;
//      GstBus *bus;
//      GstCaps *caps;
//
//      monitor = gst_device_monitor_new ();
//
//      bus = gst_device_monitor_get_bus (monitor);
//      gst_bus_add_watch (bus, my_bus_func, NULL);
//      gst_object_unref (bus);
//
//      caps = gst_caps_new_empty_simple ("video/x-raw");
//      gst_device_monitor_add_filter (monitor, "Video/Source", caps);
//      gst_caps_unref (caps);
//
//      gst_device_monitor_start (monitor);
//
//      return monitor;
//   }
// ]|
// parent: Object
DeviceMonitor :: struct {
	// the parent #GstObject structure
	using _:                     Object,
	priv:                        ^DeviceMonitorPrivate,
	_gst_reserved_DeviceMonitor: [4]rawptr,
}

// A #GstDeviceProvider subclass is provided by a plugin that handles devices
// if there is a way to programmatically list connected devices. It can also
// optionally provide updates to the list of connected devices.
//
// Each #GstDeviceProvider subclass is a singleton, a plugin should
// normally provide a single subclass for all devices.
//
// Applications would normally use a #GstDeviceMonitor to monitor devices
// from all relevant providers.
// parent: Object
DeviceProvider :: struct {
	// The parent #GstObject
	using _:                      Object,
	// a #GList of the #GstDevice objects
	devices:                      ^glib.List,
	priv:                         ^DeviceProviderPrivate,
	_gst_reserved_DeviceProvider: [4]rawptr,
}

// #GstDeviceProviderFactory is used to create instances of device providers. A
// GstDeviceProviderfactory can be added to a #GstPlugin as it is also a
// #GstPluginFeature.
//
// Use the gst_device_provider_factory_find() and
// gst_device_provider_factory_get() functions to create device
// provider instances or use gst_device_provider_factory_get_by_name() as a
// convenient shortcut.
// parent: PluginFeature
DeviceProviderFactory :: struct {
	using _: PluginFeature,
}

// A fundamental type that describes a #gdouble range
DoubleRange :: struct {}

// #GstDynamicTypeFactory is used to represent a type that can be
// automatically loaded the first time it is used. For example,
// a non-standard type for use in caps fields.
//
// In general, applications and plugins don't need to use the factory
// beyond registering the type in a plugin init function. Once that is
// done, the type is stored in the registry, and ready as soon as the
// registry is loaded.
//
// ## Registering a type for dynamic loading
//
// |[<!-- language="C" -->
//
// static gboolean
// plugin_init (GstPlugin * plugin)
// {
//   return gst_dynamic_type_register (plugin, GST_TYPE_CUSTOM_CAPS_FIELD);
// }
// ]|
// parent: PluginFeature
DynamicTypeFactory :: struct {
	using _: PluginFeature,
}

// GstElement is the abstract base class needed to construct an element that
// can be used in a GStreamer pipeline. Please refer to the plugin writers
// guide for more information on creating #GstElement subclasses.
//
// The name of a #GstElement can be get with gst_element_get_name() and set with
// gst_element_set_name().  For speed, GST_ELEMENT_NAME() can be used in the
// core when using the appropriate locking. Do not use this in plug-ins or
// applications in order to retain ABI compatibility.
//
// Elements can have pads (of the type #GstPad).  These pads link to pads on
// other elements.  #GstBuffer flow between these linked pads.
// A #GstElement has a #GList of #GstPad structures for all their input (or sink)
// and output (or source) pads.
// Core and plug-in writers can add and remove pads with gst_element_add_pad()
// and gst_element_remove_pad().
//
// An existing pad of an element can be retrieved by name with
// gst_element_get_static_pad(). A new dynamic pad can be created using
// gst_element_request_pad() with a #GstPadTemplate.
// An iterator of all pads can be retrieved with gst_element_iterate_pads().
//
// Elements can be linked through their pads.
// If the link is straightforward, use the gst_element_link()
// convenience function to link two elements, or gst_element_link_many()
// for more elements in a row.
// Use gst_element_link_filtered() to link two elements constrained by
// a specified set of #GstCaps.
// For finer control, use gst_element_link_pads() and
// gst_element_link_pads_filtered() to specify the pads to link on
// each element by name.
//
// Each element has a state (see #GstState).  You can get and set the state
// of an element with gst_element_get_state() and gst_element_set_state().
// Setting a state triggers a #GstStateChange. To get a string representation
// of a #GstState, use gst_state_get_name().
//
// You can get and set a #GstClock on an element using gst_element_get_clock()
// and gst_element_set_clock().
// Some elements can provide a clock for the pipeline if
// the #GST_ELEMENT_FLAG_PROVIDE_CLOCK flag is set. With the
// gst_element_provide_clock() method one can retrieve the clock provided by
// such an element.
// Not all elements require a clock to operate correctly. If the
// #GST_ELEMENT_FLAG_REQUIRE_CLOCK() flag is set, a clock should be set on the
// element with gst_element_set_clock().
//
// Note that clock selection and distribution is normally handled by the
// toplevel #GstPipeline so the clock functions are only to be used in very
// specific situations.
// parent: Object
Element :: struct {
	using _:               Object,
	// Used to serialize execution of gst_element_set_state()
	state_lock:            glib.RecMutex,
	// Used to signal completion of a state change
	state_cond:            glib.Cond,
	// Used to detect concurrent execution of
	// gst_element_set_state() and gst_element_get_state()
	state_cookie:          u32,
	// the target state of an element as set by the application
	target_state:          State,
	// the current state of an element
	current_state:         State,
	// the next state of an element, can be #GST_STATE_VOID_PENDING if
	// the element is in the correct state.
	next_state:            State,
	// the final state the element should go to, can be
	// #GST_STATE_VOID_PENDING if the element is in the correct state
	pending_state:         State,
	// the last return value of an element state change
	last_return:           StateChangeReturn,
	// the bus of the element. This bus is provided to the element by the
	// parent element or the application. A #GstPipeline has a bus of its own.
	bus:                   ^Bus,
	// the clock of the element. This clock is usually provided to the
	// element by the toplevel #GstPipeline.
	clock:                 ^Clock,
	// the time of the clock right before the element is set to
	// PLAYING. Subtracting @base_time from the current clock time in the PLAYING
	// state will yield the running_time against the clock.
	base_time:             ClockTimeDiff,
	// the running_time of the last PAUSED state
	start_time:            ClockTime,
	// number of pads of the element, includes both source and sink pads.
	numpads:               u16,
	// list of pads
	pads:                  ^glib.List,
	// number of source pads of the element.
	numsrcpads:            u16,
	// list of source pads
	srcpads:               ^glib.List,
	// number of sink pads of the element.
	numsinkpads:           u16,
	// list of sink pads
	sinkpads:              ^glib.List,
	// updated whenever the a pad is added or removed
	pads_cookie:           u32,
	// list of contexts
	contexts:              ^glib.List,
	_gst_reserved_Element: [3]rawptr,
}

// #GstElementFactory is used to create instances of elements. A
// GstElementFactory can be added to a #GstPlugin as it is also a
// #GstPluginFeature.
//
// Use the gst_element_factory_find() and gst_element_factory_create()
// functions to create element instances or use gst_element_factory_make() as a
// convenient shortcut.
//
// The following code example shows you how to create a GstFileSrc element.
//
// ## Using an element factory
// |[<!-- language="C" -->
//   #include <gst/gst.h>
//
//   GstElement *src;
//   GstElementFactory *srcfactory;
//
//   gst_init (&argc, &argv);
//
//   srcfactory = gst_element_factory_find ("filesrc");
//   g_return_if_fail (srcfactory != NULL);
//   src = gst_element_factory_create (srcfactory, "src");
//   g_return_if_fail (src != NULL);
//   ...
// ]|
// parent: PluginFeature
ElementFactory :: struct {
	using _: PluginFeature,
}

// A fundamental type that describes a 32-bit flag bitfield, with 32-bit
// mask indicating which of the bits in the field are explicitly set.
FlagSet :: struct {}

// A fundamental type that describes a fraction of an integer numerator
// over an integer denominator
Fraction :: struct {}

// A fundamental type that describes a #GstFractionRange range
FractionRange :: struct {}

// GhostPads are useful when organizing pipelines with #GstBin like elements.
// The idea here is to create hierarchical element graphs. The bin element
// contains a sub-graph. Now one would like to treat the bin-element like any
// other #GstElement. This is where GhostPads come into play. A GhostPad acts as
// a proxy for another pad. Thus the bin can have sink and source ghost-pads
// that are associated with sink and source pads of the child elements.
//
// If the target pad is known at creation time, gst_ghost_pad_new() is the
// function to use to get a ghost-pad. Otherwise one can use gst_ghost_pad_new_no_target()
// to create the ghost-pad and use gst_ghost_pad_set_target() to establish the
// association later on.
//
// Note that GhostPads add overhead to the data processing of a pipeline.
// parent: ProxyPad
GhostPad :: struct {
	using _:       ProxyPad,
	priv_GhostPad: ^GhostPadPrivate,
}

// A fundamental type that describes a #gint64 range
Int64Range :: struct {}

// A fundamental type that describes a #gint range
IntRange :: struct {}

// Register a #GstMetaInfo that can be automatically loaded the first time it is
// used.
//
// In general, applications and plugins don't need to use the factory
// beyond registering the meta in a plugin init function. Once that is
// done, the meta is stored in the registry, and ready as soon as the
// registry is loaded.
//
// ## Registering a meta for dynamic loading
//
// |[<!-- language="C" -->
//
// static gboolean
// plugin_init (GstPlugin * plugin)
// {
//   return gst_meta_factory_register (plugin, my_meta_get_info());
// }
// ]|
// parent: PluginFeature
MetaFactory :: struct {
	using _: PluginFeature,
}

// #GstObject provides a root for the object hierarchy tree filed in by the
// GStreamer library.  It is currently a thin wrapper on top of
// #GInitiallyUnowned. It is an abstract class that is not very usable on its own.
//
// #GstObject gives us basic refcounting, parenting functionality and locking.
// Most of the functions are just extended for special GStreamer needs and can be
// found under the same name in the base class of #GstObject which is #GObject
// (e.g. g_object_ref() becomes gst_object_ref()).
//
// Since #GstObject derives from #GInitiallyUnowned, it also inherits the
// floating reference. Be aware that functions such as gst_bin_add() and
// gst_element_add_pad() take ownership of the floating reference.
//
// In contrast to #GObject instances, #GstObject adds a name property. The functions
// gst_object_set_name() and gst_object_get_name() are used to set/get the name
// of the object.
//
// ## controlled properties
//
// Controlled properties offers a lightweight way to adjust gobject properties
// over stream-time. It works by using time-stamped value pairs that are queued
// for element-properties. At run-time the elements continuously pull value
// changes for the current stream-time.
//
// What needs to be changed in a #GstElement?
// Very little - it is just two steps to make a plugin controllable!
//
//   * mark gobject-properties paramspecs that make sense to be controlled,
//     by GST_PARAM_CONTROLLABLE.
//
//   * when processing data (get, chain, loop function) at the beginning call
//     gst_object_sync_values(element,timestamp).
//     This will make the controller update all GObject properties that are
//     under its control with the current values based on the timestamp.
//
// What needs to be done in applications? Again it's not a lot to change.
//
//   * create a #GstControlSource.
//     csource = gst_interpolation_control_source_new ();
//     g_object_set (csource, "mode", GST_INTERPOLATION_MODE_LINEAR, NULL);
//
//   * Attach the #GstControlSource on the controller to a property.
//     gst_object_add_control_binding (object, gst_direct_control_binding_new (object, "prop1", csource));
//
//   * Set the control values
//     gst_timed_value_control_source_set ((GstTimedValueControlSource *)csource,0 * GST_SECOND, value1);
//     gst_timed_value_control_source_set ((GstTimedValueControlSource *)csource,1 * GST_SECOND, value2);
//
//   * start your pipeline
// parent: GObject.InitiallyUnowned
Object :: struct {
	using _:          gobject.InitiallyUnowned,
	// object LOCK
	lock:             glib.Mutex,
	// The name of the object
	name:             cstring,
	// this object's parent, weak ref
	parent:           ^Object,
	// flags for this object
	flags:            u32,
	control_bindings: ^glib.List,
	control_rate:     u64,
	last_sync:        u64,
	_gst_reserved:    rawptr,
}

// A #GstElement is linked to other elements via "pads", which are extremely
// light-weight generic link points.
//
// Pads have a #GstPadDirection, source pads produce data, sink pads consume
// data.
//
// Pads are typically created from a #GstPadTemplate with
// gst_pad_new_from_template() and are then added to a #GstElement. This usually
// happens when the element is created but it can also happen dynamically based
// on the data that the element is processing or based on the pads that the
// application requests.
//
// Pads without pad templates can be created with gst_pad_new(),
// which takes a direction and a name as an argument.  If the name is %NULL,
// then a guaranteed unique name will be assigned to it.
//
// A #GstElement creating a pad will typically use the various
// gst_pad_set_*_function\() calls to register callbacks for events, queries or
// dataflow on the pads.
//
// gst_pad_get_parent() will retrieve the #GstElement that owns the pad.
//
// After two pads are retrieved from an element by gst_element_get_static_pad(),
// the pads can be linked with gst_pad_link(). (For quick links,
// you can also use gst_element_link(), which will make the obvious
// link for you if it's straightforward.). Pads can be unlinked again with
// gst_pad_unlink(). gst_pad_get_peer() can be used to check what the pad is
// linked to.
//
// Before dataflow is possible on the pads, they need to be activated with
// gst_pad_set_active().
//
// gst_pad_query() and gst_pad_peer_query() can be used to query various
// properties of the pad and the stream.
//
// To send a #GstEvent on a pad, use gst_pad_send_event() and
// gst_pad_push_event(). Some events will be sticky on the pad, meaning that
// after they pass on the pad they can be queried later with
// gst_pad_get_sticky_event() and gst_pad_sticky_events_foreach().
// gst_pad_get_current_caps() and gst_pad_has_current_caps() are convenience
// functions to query the current sticky CAPS event on a pad.
//
// GstElements will use gst_pad_push() and gst_pad_pull_range() to push out
// or pull in a buffer.
//
// The dataflow, events and queries that happen on a pad can be monitored with
// probes that can be installed with gst_pad_add_probe(). gst_pad_is_blocked()
// can be used to check if a block probe is installed on the pad.
// gst_pad_is_blocking() checks if the blocking probe is currently blocking the
// pad. gst_pad_remove_probe() is used to remove a previously installed probe
// and unblock blocking probes if any.
//
// Pad have an offset that can be retrieved with gst_pad_get_offset(). This
// offset will be applied to the running_time of all data passing over the pad.
// gst_pad_set_offset() can be used to change the offset.
//
// Convenience functions exist to start, pause and stop the task on a pad with
// gst_pad_start_task(), gst_pad_pause_task() and gst_pad_stop_task()
// respectively.
// parent: Object
Pad :: struct {
	using _:            Object,
	// private data owned by the parent element
	element_private:    rawptr,
	// padtemplate for this pad
	padtemplate:        ^PadTemplate,
	// the direction of the pad, cannot change after creating
	//             the pad.
	direction:          PadDirection,
	stream_rec_lock:    glib.RecMutex,
	task:               ^Task,
	block_cond:         glib.Cond,
	probes:             glib.HookList,
	mode:               PadMode,
	activatefunc:       PadActivateFunction,
	activatedata:       rawptr,
	activatenotify:     glib.DestroyNotify,
	activatemodefunc:   PadActivateModeFunction,
	activatemodedata:   rawptr,
	activatemodenotify: glib.DestroyNotify,
	peer:               ^Pad,
	linkfunc:           PadLinkFunction,
	linkdata:           rawptr,
	linknotify:         glib.DestroyNotify,
	unlinkfunc:         PadUnlinkFunction,
	unlinkdata:         rawptr,
	unlinknotify:       glib.DestroyNotify,
	chainfunc:          PadChainFunction,
	chaindata:          rawptr,
	chainnotify:        glib.DestroyNotify,
	chainlistfunc:      PadChainListFunction,
	chainlistdata:      rawptr,
	chainlistnotify:    glib.DestroyNotify,
	getrangefunc:       PadGetRangeFunction,
	getrangedata:       rawptr,
	getrangenotify:     glib.DestroyNotify,
	eventfunc:          PadEventFunction,
	eventdata:          rawptr,
	eventnotify:        glib.DestroyNotify,
	offset:             i64,
	queryfunc:          PadQueryFunction,
	querydata:          rawptr,
	querynotify:        glib.DestroyNotify,
	iterintlinkfunc:    PadIterIntLinkFunction,
	iterintlinkdata:    rawptr,
	iterintlinknotify:  glib.DestroyNotify,
	num_probes:         c.int,
	num_blocked:        c.int,
	priv:               ^PadPrivate,
	ABI:                struct #raw_union {
		_gst_reserved: [4]rawptr,
		abi:           struct {
			last_flowret:  FlowReturn,
			eventfullfunc: PadEventFullFunction,
		},
	},
}

// Padtemplates describe the possible media types a pad or an elementfactory can
// handle. This allows for both inspection of handled types before loading the
// element plugin as well as identifying pads on elements that are not yet
// created (request or sometimes pads).
//
// Pad and PadTemplates have #GstCaps attached to it to describe the media type
// they are capable of dealing with. gst_pad_template_get_caps() or
// GST_PAD_TEMPLATE_CAPS() are used to get the caps of a padtemplate. It's not
// possible to modify the caps of a padtemplate after creation.
//
// PadTemplates have a #GstPadPresence property which identifies the lifetime
// of the pad and that can be retrieved with GST_PAD_TEMPLATE_PRESENCE(). Also
// the direction of the pad can be retrieved from the #GstPadTemplate with
// GST_PAD_TEMPLATE_DIRECTION().
//
// The GST_PAD_TEMPLATE_NAME_TEMPLATE () is important for GST_PAD_REQUEST pads
// because it has to be used as the name in the gst_element_request_pad_simple()
// call to instantiate a pad from this template.
//
// Padtemplates can be created with gst_pad_template_new() or with
// gst_static_pad_template_get (), which creates a #GstPadTemplate from a
// #GstStaticPadTemplate that can be filled with the
// convenient GST_STATIC_PAD_TEMPLATE() macro.
//
// A padtemplate can be used to create a pad (see gst_pad_new_from_template()
// or gst_pad_new_from_static_template ()) or to add to an element class
// (see gst_element_class_add_static_pad_template ()).
//
// The following code example shows the code to create a pad from a padtemplate.
// |[<!-- language="C" -->
//   GstStaticPadTemplate my_template =
//   GST_STATIC_PAD_TEMPLATE (
//     "sink",          // the name of the pad
//     GST_PAD_SINK,    // the direction of the pad
//     GST_PAD_ALWAYS,  // when this pad will be present
//     GST_STATIC_CAPS (        // the capabilities of the padtemplate
//       "audio/x-raw, "
//         "channels = (int) [ 1, 6 ]"
//     )
//   );
//   void
//   my_method (void)
//   {
//     GstPad *pad;
//     pad = gst_pad_new_from_static_template (&my_template, "sink");
//     ...
//   }
// ]|
//
// The following example shows you how to add the padtemplate to an
// element class, this is usually done in the class_init of the class:
// |[<!-- language="C" -->
//   static void
//   my_element_class_init (GstMyElementClass *klass)
//   {
//     GstElementClass *gstelement_class = GST_ELEMENT_CLASS (klass);
//
//     gst_element_class_add_static_pad_template (gstelement_class, &my_template);
//   }
// ]|
// parent: Object
PadTemplate :: struct {
	using _:       Object,
	name_template: cstring,
	direction:     PadDirection,
	presence:      PadPresence,
	caps:          ^Caps,
	ABI:           struct #raw_union {
		_gst_reserved: [4]rawptr,
		abi:           struct {
			gtype:              c.size_t,
			documentation_caps: ^Caps,
		},
	},
}

// A fundamental type that describes a #GParamSpec for arrays of
// values
// parent: GObject.ParamSpec
ParamArray :: struct {
	using _: gobject.ParamSpec,
}

// A fundamental type that describes a #GParamSpec for fractional
// properties
// parent: GObject.ParamSpec
ParamFraction :: struct {
	using _: gobject.ParamSpec,
}

// A #GstPipeline is a special #GstBin used as the toplevel container for
// the filter graph. The #GstPipeline will manage the selection and
// distribution of a global #GstClock as well as provide a #GstBus to the
// application.
//
// gst_pipeline_new() is used to create a pipeline. when you are done with
// the pipeline, use gst_object_unref() to free its resources including all
// added #GstElement objects (if not otherwise referenced).
//
// Elements are added and removed from the pipeline using the #GstBin
// methods like gst_bin_add() and gst_bin_remove() (see #GstBin).
//
// Before changing the state of the #GstPipeline (see #GstElement) a #GstBus
// should be retrieved with gst_pipeline_get_bus(). This #GstBus should then
// be used to receive #GstMessage from the elements in the pipeline. Listening
// to the #GstBus is necessary for retrieving error messages from the
// #GstPipeline and otherwise the #GstPipeline might stop without any
// indication, why. Furthermore, the #GstPipeline posts messages even if
// nobody listens on the #GstBus, which will pile up and use up memory.
//
// By default, a #GstPipeline will automatically flush the pending #GstBus
// messages when going to the NULL state to ensure that no circular
// references exist when no messages are read from the #GstBus. This
// behaviour can be changed with gst_pipeline_set_auto_flush_bus().
//
// When the #GstPipeline performs the PAUSED to PLAYING state change it will
// select a clock for the elements. The clock selection algorithm will by
// default select a clock provided by an element that is most upstream
// (closest to the source). For live pipelines (ones that return
// #GST_STATE_CHANGE_NO_PREROLL from the gst_element_set_state() call) this
// will select the clock provided by the live source. For normal pipelines
// this will select a clock provided by the sinks (most likely the audio
// sink). If no element provides a clock, a default #GstSystemClock is used.
//
// The clock selection can be controlled with the gst_pipeline_use_clock()
// method, which will enforce a given clock on the pipeline. With
// gst_pipeline_auto_clock() the default clock selection algorithm can be
// restored.
//
// A #GstPipeline maintains a running time for the elements. The running
// time is defined as the difference between the current clock time and
// the base time. When the pipeline goes to READY or a flushing seek is
// performed on it, the running time is reset to 0. When the pipeline is
// set from PLAYING to PAUSED, the current clock time is sampled and used to
// configure the base time for the elements when the pipeline is set
// to PLAYING again. The effect is that the running time (as the difference
// between the clock time and the base time) will count how much time was spent
// in the PLAYING state. This default behaviour can be changed with the
// gst_element_set_start_time() method.
// parent: Bin
Pipeline :: struct {
	using _:                Bin,
	// The fixed clock of the pipeline, used when
	//               GST_PIPELINE_FLAG_FIXED_CLOCK is set.
	fixed_clock:            ^Clock,
	// The stream time of the pipeline. A better name for this
	//         property would be the running_time, the total time spent in the
	//         PLAYING state without being flushed. (deprecated, use the start_time
	//         on GstElement).
	stream_time:            ClockTime,
	// Extra delay added to base_time to compensate for computing delays
	//         when setting elements to PLAYING.
	delay:                  ClockTime,
	priv_Pipeline:          ^PipelinePrivate,
	_gst_reserved_Pipeline: [4]rawptr,
}

// GStreamer is extensible, so #GstElement instances can be loaded at runtime.
// A plugin system can provide one or more of the basic GStreamer
// #GstPluginFeature subclasses.
//
// A plugin should export a symbol `gst_plugin_desc` that is a
// struct of type #GstPluginDesc.
// the plugin loader will check the version of the core library the plugin was
// linked against and will create a new #GstPlugin. It will then call the
// #GstPluginInitFunc function that was provided in the
// `gst_plugin_desc`.
//
// Once you have a handle to a #GstPlugin (e.g. from the #GstRegistry), you
// can add any object that subclasses #GstPluginFeature.
//
// Usually plugins are always automatically loaded so you don't need to call
// gst_plugin_load() explicitly to bring it into memory. There are options to
// statically link plugins to an app or even use GStreamer without a plugin
// repository in which case gst_plugin_load() can be needed to bring the plugin
// into memory.
// parent: Object
Plugin :: struct {
	using _: Object,
}

// This is a base class for anything that can be added to a #GstPlugin.
// parent: Object
PluginFeature :: struct {
	using _: Object,
}

// parent: Pad
ProxyPad :: struct {
	using _:       Pad,
	priv_ProxyPad: ^ProxyPadPrivate,
}

// One registry holds the metadata of a set of plugins.
//
// <emphasis role="bold">Design:</emphasis>
//
// The #GstRegistry object is a list of plugins and some functions for dealing
// with them. Each #GstPlugin is matched 1-1 with a file on disk, and may or may
// not be loaded at a given time.
//
// The primary source, at all times, of plugin information is each plugin file
// itself. Thus, if an application wants information about a particular plugin,
// or wants to search for a feature that satisfies given criteria, the primary
// means of doing so is to load every plugin and look at the resulting
// information that is gathered in the default registry. Clearly, this is a time
// consuming process, so we cache information in the registry file. The format
// and location of the cache file is internal to gstreamer.
//
// On startup, plugins are searched for in the plugin search path. The following
// locations are checked in this order:
//
// * location from --gst-plugin-path commandline option.
// * the GST_PLUGIN_PATH environment variable.
// * the GST_PLUGIN_SYSTEM_PATH environment variable.
// * default locations (if GST_PLUGIN_SYSTEM_PATH is not set).
//   Those default locations are:
//   `$XDG_DATA_HOME/gstreamer-$GST_API_VERSION/plugins/`
//   and `$prefix/libs/gstreamer-$GST_API_VERSION/`.
//   [$XDG_DATA_HOME](http://standards.freedesktop.org/basedir-spec/basedir-spec-latest.html) defaults to
//   `$HOME/.local/share`.
//
// The registry cache file is loaded from
// `$XDG_CACHE_HOME/gstreamer-$GST_API_VERSION/registry-$ARCH.bin`
// (where $XDG_CACHE_HOME defaults to `$HOME/.cache`) or the file listed in the `GST_REGISTRY`
// env var. One reason to change the registry location is for testing.
//
// For each plugin that is found in the plugin search path, there could be 3
// possibilities for cached information:
//
//   * the cache may not contain information about a given file.
//   * the cache may have stale information.
//   * the cache may have current information.
//
// In the first two cases, the plugin is loaded and the cache updated. In
// addition to these cases, the cache may have entries for plugins that are not
// relevant to the current process. These are marked as not available to the
// current process. If the cache is updated for whatever reason, it is marked
// dirty.
//
// A dirty cache is written out at the end of initialization. Each entry is
// checked to make sure the information is minimally valid. If not, the entry is
// simply dropped.
//
// ## Implementation notes:
//
// The "cache" and "registry" are different concepts and can represent
// different sets of plugins. For various reasons, at init time, the cache is
// stored in the default registry, and plugins not relevant to the current
// process are marked with the %GST_PLUGIN_FLAG_CACHED bit. These plugins are
// removed at the end of initialization.
// parent: Object
Registry :: struct {
	using _: Object,
	priv:    ^RegistryPrivate,
}

// The #GstSharedTaskPool object.
// parent: TaskPool
SharedTaskPool :: struct {
	using _:                      TaskPool,
	priv:                         ^SharedTaskPoolPrivate,
	_gst_reserved_SharedTaskPool: [4]rawptr,
}

// A high-level object representing a single stream. It might be backed, or
// not, by an actual flow of data in a pipeline (#GstPad).
//
// A #GstStream does not care about data changes (such as decoding, encoding,
// parsing,...) as long as the underlying data flow corresponds to the same
// high-level flow (ex: a certain audio track).
//
// A #GstStream contains all the information pertinent to a stream, such as
// stream-id, tags, caps, type, ...
//
// Elements can subclass a #GstStream for internal usage (to contain information
// pertinent to streams of data).
// parent: Object
Stream :: struct {
	using _:              Object,
	// The Stream Identifier for this #GstStream
	stream_id:            cstring,
	priv:                 ^StreamPrivate,
	_gst_reserved_Stream: [4]rawptr,
}

// A collection of #GstStream that are available.
//
// A #GstStreamCollection will be provided by elements that can make those
// streams available. Applications can use the collection to show the user
// what streams are available by using %gst_stream_collection_get_stream()
//
// Once posted, a #GstStreamCollection is immutable. Updates are made by sending
// a new #GstStreamCollection message, which may or may not share some of
// the #GstStream objects from the collection it replaces. The receiver can check
// the sender of a stream collection message to know which collection is
// obsoleted.
//
// Several elements in a pipeline can provide #GstStreamCollection.
//
// Applications can activate streams from a collection by using the
// #GST_EVENT_SELECT_STREAMS event on a pipeline, bin or element.
// parent: Object
StreamCollection :: struct {
	using _:                        Object,
	upstream_id:                    cstring,
	priv:                           ^StreamCollectionPrivate,
	_gst_reserved_StreamCollection: [4]rawptr,
}

// The GStreamer core provides a GstSystemClock based on the system time.
// Asynchronous callbacks are scheduled from an internal thread.
//
// Clock implementors are encouraged to subclass this systemclock as it
// implements the async notification.
//
// Subclasses can however override all of the important methods for sync and
// async notifications to implement their own callback methods or blocking
// wait operations.
// parent: Clock
SystemClock :: struct {
	using _:                   Clock,
	priv_SystemClock:          ^SystemClockPrivate,
	_gst_reserved_SystemClock: [4]rawptr,
}

// #GstTask is used by #GstElement and #GstPad to provide the data passing
// threads in a #GstPipeline.
//
// A #GstPad will typically start a #GstTask to push or pull data to/from the
// peer pads. Most source elements start a #GstTask to push data. In some cases
// a demuxer element can start a #GstTask to pull data from a peer element. This
// is typically done when the demuxer can perform random access on the upstream
// peer element for improved performance.
//
// Although convenience functions exist on #GstPad to start/pause/stop tasks, it
// might sometimes be needed to create a #GstTask manually if it is not related to
// a #GstPad.
//
// Before the #GstTask can be run, it needs a #GRecMutex that can be set with
// gst_task_set_lock().
//
// The task can be started, paused and stopped with gst_task_start(), gst_task_pause()
// and gst_task_stop() respectively or with the gst_task_set_state() function.
//
// A #GstTask will repeatedly call the #GstTaskFunction with the user data
// that was provided when creating the task with gst_task_new(). While calling
// the function it will acquire the provided lock. The provided lock is released
// when the task pauses or stops.
//
// Stopping a task with gst_task_stop() will not immediately make sure the task is
// not running anymore. Use gst_task_join() to make sure the task is completely
// stopped and the thread is stopped.
//
// After creating a #GstTask, use gst_object_unref() to free its resources. This can
// only be done when the task is not running anymore.
//
// Task functions can send a #GstMessage to send out-of-band data to the
// application. The application can receive messages from the #GstBus in its
// mainloop.
//
// For debugging purposes, the task will configure its object name as the thread
// name on Linux. Please note that the object name should be configured before the
// task is started; changing the object name after the task has been started, has
// no effect on the thread name.
// parent: Object
Task :: struct {
	using _:            Object,
	// the state of the task
	state:              TaskState,
	// used to pause/resume the task
	cond:               glib.Cond,
	// The lock taken when iterating the task function
	lock_Task:          ^glib.RecMutex,
	// the function executed by this task
	func:               TaskFunction,
	// user_data passed to the task function
	user_data:          rawptr,
	// GDestroyNotify for @user_data
	notify:             glib.DestroyNotify,
	// a flag indicating that the task is running
	running:            b32,
	thread:             ^glib.Thread,
	priv:               ^TaskPrivate,
	_gst_reserved_Task: [4]rawptr,
}

// This object provides an abstraction for creating threads. The default
// implementation uses a regular GThreadPool to start tasks.
//
// Subclasses can be made to create custom threads.
// parent: Object
TaskPool :: struct {
	using _:                Object,
	pool:                   ^glib.ThreadPool,
	_gst_reserved_TaskPool: [4]rawptr,
}

// Tracing modules will subclass #GstTracer and register through
// gst_tracer_register(). Modules can attach to various hook-types - see
// gst_tracing_register_hook(). When invoked they receive hook specific
// contextual data, which they must not modify.
// parent: Object
Tracer :: struct {
	using _:              Object,
	priv:                 ^TracerPrivate,
	_gst_reserved_Tracer: [4]rawptr,
}

// Use gst_tracer_factory_get_list() to get a list of tracer factories known to
// GStreamer.
// parent: PluginFeature
TracerFactory :: struct {
	using _: PluginFeature,
}

// Tracing modules will create instances of this class to announce the data they
// will log and create a log formatter.
// parent: Object
TracerRecord :: struct {
	using _: Object,
}

// These functions allow querying information about registered typefind
// functions. How to create and register these functions is described in
// the section <link linkend="gstreamer-Writing-typefind-functions">
// "Writing typefind functions"</link>.
//
// The following example shows how to write a very simple typefinder that
// identifies the given data. You can get quite a bit more complicated than
// that though.
// |[<!-- language="C" -->
//   typedef struct {
//     guint8 *data;
//     guint size;
//     guint probability;
//     GstCaps *data;
//   } MyTypeFind;
//   static void
//   my_peek (gpointer data, gint64 offset, guint size)
//   {
//     MyTypeFind *find = (MyTypeFind *) data;
//     if (offset >= 0 && offset + size <= find->size) {
//       return find->data + offset;
//     }
//     return NULL;
//   }
//   static void
//   my_suggest (gpointer data, guint probability, GstCaps *caps)
//   {
//     MyTypeFind *find = (MyTypeFind *) data;
//     if (probability > find->probability) {
//       find->probability = probability;
//       gst_caps_replace (&find->caps, caps);
//     }
//   }
//   static GstCaps *
//   find_type (guint8 *data, guint size)
//   {
//     GList *walk, *type_list;
//     MyTypeFind find = {data, size, 0, NULL};
//     GstTypeFind gst_find = {my_peek, my_suggest, &find, };
//     walk = type_list = gst_type_find_factory_get_list ();
//     while (walk) {
//       GstTypeFindFactory *factory = GST_TYPE_FIND_FACTORY (walk->data);
//       walk = g_list_next (walk)
//       gst_type_find_factory_call_function (factory, &gst_find);
//     }
//     g_list_free (type_list);
//     return find.caps;
//   };
// ]|
// parent: PluginFeature
TypeFindFactory :: struct {
	using _: PluginFeature,
}

// A fundamental type that describes an ordered list of #GValue
ValueArray :: struct {}

// A fundamental type that describes an unordered list of #GValue
ValueList :: struct {}

// A fundamental type that describes a set of #GValue
ValueUniqueList :: struct {}

// This interface abstracts handling of property sets for elements with
// children. Imagine elements such as mixers or polyphonic generators. They all
// have multiple #GstPad or some kind of voice objects. Another use case are
// container elements like #GstBin.
// The element implementing the interface acts as a parent for those child
// objects.
//
// By implementing this interface the child properties can be accessed from the
// parent element by using gst_child_proxy_get() and gst_child_proxy_set().
//
// Property names are written as `child-name::property-name`. The whole naming
// scheme is recursive. Thus `child1::child2::property` is valid too, if
// `child1` and `child2` implement the #GstChildProxy interface.
ChildProxy :: struct {}

// This interface offers methods to query and manipulate parameter preset sets.
// A preset is a bunch of property settings, together with meta data and a name.
// The name of a preset serves as key for subsequent method calls to manipulate
// single presets.
// All instances of one type will share the list of presets. The list is created
// on demand, if presets are not used, the list is not created.
//
// The interface comes with a default implementation that serves most plugins.
// Wrapper plugins will override most methods to implement support for the
// native preset format of those wrapped plugins.
// One method that is useful to be overridden is gst_preset_get_property_names().
// With that one can control which properties are saved and in which order.
// When implementing support for read-only presets, one should set the vmethods
// for gst_preset_save_preset() and gst_preset_delete_preset() to %NULL.
// Applications can use gst_preset_is_editable() to check for that.
//
// The default implementation supports presets located in a system directory,
// application specific directory and in the users home directory. When getting
// a list of presets individual presets are read and overlaid in 1) system,
// 2) application and 3) user order. Whenever an earlier entry is newer, the
// later entries will be updated. Since 1.8 you can also provide extra paths
// where to find presets through the GST_PRESET_PATH environment variable.
// Presets found in those paths will be considered as "app presets".
Preset :: struct {}

// Element interface that allows setting of media metadata.
//
// Elements that support changing a stream's metadata will implement this
// interface. Examples of such elements are 'vorbisenc', 'theoraenc' and
// 'id3v2mux'.
//
// If you just want to retrieve metadata in your application then all you
// need to do is watch for tag messages on your pipeline's bus. This
// interface is only for setting metadata, not for extracting it. To set tags
// from the application, find tagsetter elements and set tags using e.g.
// gst_tag_setter_merge_tags() or gst_tag_setter_add_tags(). Also consider
// setting the #GstTagMergeMode that is used for tag events that arrive at the
// tagsetter element (default mode is to keep existing tags).
// The application should do that before the element goes to %GST_STATE_PAUSED.
//
// Elements implementing the #GstTagSetter interface often have to merge
// any tags received from upstream and the tags set by the application via
// the interface. This can be done like this:
//
// |[<!-- language="C" -->
// GstTagMergeMode merge_mode;
// const GstTagList *application_tags;
// const GstTagList *event_tags;
// GstTagSetter *tagsetter;
// GstTagList *result;
//
// tagsetter = GST_TAG_SETTER (element);
//
// merge_mode = gst_tag_setter_get_tag_merge_mode (tagsetter);
// application_tags = gst_tag_setter_get_tag_list (tagsetter);
// event_tags = (const GstTagList *) element->event_tags;
//
// GST_LOG_OBJECT (tagsetter, "merging tags, merge mode = %d", merge_mode);
// GST_LOG_OBJECT (tagsetter, "event tags: %" GST_PTR_FORMAT, event_tags);
// GST_LOG_OBJECT (tagsetter, "set   tags: %" GST_PTR_FORMAT, application_tags);
//
// result = gst_tag_list_merge (application_tags, event_tags, merge_mode);
//
// GST_LOG_OBJECT (tagsetter, "final tags: %" GST_PTR_FORMAT, result);
// ]|
TagSetter :: struct {}

// Element interface that allows setting of the TOC.
//
// Elements that support some kind of chapters or editions (or tracks like in
// the FLAC cue sheet) will implement this interface.
//
// If you just want to retrieve the TOC in your application then all you
// need to do is watch for TOC messages on your pipeline's bus (or you can
// perform TOC query). This interface is only for setting TOC data, not for
// extracting it. To set TOC from the application, find proper tocsetter element
// and set TOC using gst_toc_setter_set_toc().
//
// Elements implementing the #GstTocSetter interface can extend existing TOC
// by getting extend UID for that (you can use gst_toc_find_entry() to retrieve it)
// with any TOC entries received from downstream.
TocSetter :: struct {}

// The #GstURIHandler is an interface that is implemented by Source and Sink
// #GstElement to unify handling of URI.
//
// An application can use the following functions to quickly get an element
// that handles the given URI for reading or writing
// (gst_element_make_from_uri()).
//
// Source and Sink plugins should implement this interface when possible.
URIHandler :: struct {}

// The allocator name for the default system memory allocator
ALLOCATOR_SYSMEM :: "SystemMemory"
// Combination of all possible fields that can be copied with
// gst_buffer_copy_into().
BUFFER_COPY_ALL :: 15
// Combination of all possible metadata fields that can be copied with
// gst_buffer_copy_into().
BUFFER_COPY_METADATA :: 7
// Constant for no-offset return results.
BUFFER_OFFSET_NONE :: 18446744073709551615
CAN_INLINE :: 1
CAPS_FEATURE_MEMORY_SYSTEM_MEMORY :: "memory:SystemMemory"
// Constant to define an undefined clock time.
CLOCK_TIME_NONE :: 18446744073709551615
DEBUG_BG_MASK :: 240
DEBUG_FG_MASK :: 15
DEBUG_FORMAT_MASK :: 65280
ELEMENT_FACTORY_KLASS_DECODER :: "Decoder"
ELEMENT_FACTORY_KLASS_DECRYPTOR :: "Decryptor"
ELEMENT_FACTORY_KLASS_DEMUXER :: "Demuxer"
ELEMENT_FACTORY_KLASS_DEPAYLOADER :: "Depayloader"
ELEMENT_FACTORY_KLASS_ENCODER :: "Encoder"
ELEMENT_FACTORY_KLASS_ENCRYPTOR :: "Encryptor"
ELEMENT_FACTORY_KLASS_FORMATTER :: "Formatter"
// Elements interacting with hardware devices should specify this classifier in
// their metadata. You may need to put the element in "READY" state to test if
// the hardware is present in the system.
ELEMENT_FACTORY_KLASS_HARDWARE :: "Hardware"
ELEMENT_FACTORY_KLASS_MEDIA_AUDIO :: "Audio"
ELEMENT_FACTORY_KLASS_MEDIA_IMAGE :: "Image"
ELEMENT_FACTORY_KLASS_MEDIA_METADATA :: "Metadata"
ELEMENT_FACTORY_KLASS_MEDIA_SUBTITLE :: "Subtitle"
ELEMENT_FACTORY_KLASS_MEDIA_VIDEO :: "Video"
ELEMENT_FACTORY_KLASS_MUXER :: "Muxer"
ELEMENT_FACTORY_KLASS_PARSER :: "Parser"
ELEMENT_FACTORY_KLASS_PAYLOADER :: "Payloader"
ELEMENT_FACTORY_KLASS_SINK :: "Sink"
ELEMENT_FACTORY_KLASS_SRC :: "Source"
// Elements of any of the defined GST_ELEMENT_FACTORY_LIST types
ELEMENT_FACTORY_TYPE_ANY :: 562949953421311
// All sinks handling audio, video or image media types
ELEMENT_FACTORY_TYPE_AUDIOVIDEO_SINKS :: 3940649673949188
// All encoders handling audio media types
ELEMENT_FACTORY_TYPE_AUDIO_ENCODER :: 1125899906842626
// All elements used to 'decode' streams (decoders, demuxers, parsers, depayloaders)
ELEMENT_FACTORY_TYPE_DECODABLE :: 1377
ELEMENT_FACTORY_TYPE_DECODER :: 1
ELEMENT_FACTORY_TYPE_DECRYPTOR :: 1024
ELEMENT_FACTORY_TYPE_DEMUXER :: 32
ELEMENT_FACTORY_TYPE_DEPAYLOADER :: 256
ELEMENT_FACTORY_TYPE_ENCODER :: 2
ELEMENT_FACTORY_TYPE_ENCRYPTOR :: 2048
ELEMENT_FACTORY_TYPE_FORMATTER :: 512
ELEMENT_FACTORY_TYPE_HARDWARE :: 4096
ELEMENT_FACTORY_TYPE_MAX_ELEMENTS :: 281474976710656
// Elements matching any of the defined GST_ELEMENT_FACTORY_TYPE_MEDIA types
//
// Note: Do not use this if you wish to not filter against any of the defined
// media types. If you wish to do this, simply don't specify any
// GST_ELEMENT_FACTORY_TYPE_MEDIA flag.
ELEMENT_FACTORY_TYPE_MEDIA_ANY :: 18446462598732840960
ELEMENT_FACTORY_TYPE_MEDIA_AUDIO :: 1125899906842624
ELEMENT_FACTORY_TYPE_MEDIA_IMAGE :: 2251799813685248
ELEMENT_FACTORY_TYPE_MEDIA_METADATA :: 9007199254740992
ELEMENT_FACTORY_TYPE_MEDIA_SUBTITLE :: 4503599627370496
ELEMENT_FACTORY_TYPE_MEDIA_VIDEO :: 562949953421312
ELEMENT_FACTORY_TYPE_MUXER :: 16
ELEMENT_FACTORY_TYPE_PARSER :: 64
ELEMENT_FACTORY_TYPE_PAYLOADER :: 128
ELEMENT_FACTORY_TYPE_SINK :: 4
ELEMENT_FACTORY_TYPE_SRC :: 8
// Timestamp correcting elements
ELEMENT_FACTORY_TYPE_TIMESTAMPER :: 8192
// All encoders handling video or image media types
ELEMENT_FACTORY_TYPE_VIDEO_ENCODER :: 2814749767106562
// Name and contact details of the author(s). Use \n to separate
// multiple author details.
// E.g: "Joe Bloggs &lt;joe.blogs at foo.com&gt;"
ELEMENT_METADATA_AUTHOR :: "author"
// Sentence describing the purpose of the element.
// E.g: "Write stream to a file"
ELEMENT_METADATA_DESCRIPTION :: "description"
// Set uri pointing to user documentation. Applications can use this to show
// help for e.g. effects to users.
ELEMENT_METADATA_DOC_URI :: "doc-uri"
// Elements that bridge to certain other products can include an icon of that
// used product. Application can show the icon in menus/selectors to help
// identifying specific elements.
ELEMENT_METADATA_ICON_NAME :: "icon-name"
// String describing the type of element, as an unordered list
// separated with slashes ('/'). See draft-klass.txt of the design docs
// for more details and common types. E.g: "Sink/File"
ELEMENT_METADATA_KLASS :: "klass"
// The long English name of the element. E.g. "File Sink"
ELEMENT_METADATA_LONGNAME :: "long-name"
// Builds a string using errno describing the previously failed system
// call.  To be used as the debug argument in #GST_ELEMENT_ERROR.
ERROR_SYSTEM :: "system error: %s"
EVENT_NUM_SHIFT :: 8
// The same thing as #GST_EVENT_TYPE_UPSTREAM | #GST_EVENT_TYPE_DOWNSTREAM.
EVENT_TYPE_BOTH :: 3
// A mask value with all bits set, for use as a
// GstFlagSet mask where all flag bits must match
// exactly
FLAG_SET_MASK_EXACT :: 4294967295
// The PERCENT format is between 0 and this value
FORMAT_PERCENT_MAX :: 1000000
// The value used to scale down the reported PERCENT format value to
// its real value.
FORMAT_PERCENT_SCALE :: 10000
// Can be used together with #GST_FOURCC_ARGS to properly output a
// #guint32 fourcc value in a printf\()-style text message.
//
// |[
// printf ("fourcc: %" GST_FOURCC_FORMAT "\n", GST_FOURCC_ARGS (fcc));
// ]|
FOURCC_FORMAT :: "c%c%c%c"
// A value which is guaranteed to never be returned by
// gst_util_group_id_next().
//
// Can be used as a default value in variables used to store group_id.
GROUP_ID_INVALID :: 0
// To be used in GST_PLUGIN_DEFINE if unsure about the licence.
LICENSE_UNKNOWN :: "unknown"
// GstLockFlags value alias for GST_LOCK_FLAG_READ | GST_LOCK_FLAG_WRITE
LOCK_FLAG_READWRITE :: 3
// GstMapFlags value alias for GST_MAP_READ | GST_MAP_WRITE
MAP_READWRITE :: 3
// This metadata stays relevant until a deep copy is made.
META_TAG_MEMORY_REFERENCE_STR :: "memory-reference"
// This metadata stays relevant as long as memory layout is unchanged.
// In hindsight, this tag should have been called "memory-layout".
META_TAG_MEMORY_STR :: "memory"
// Constant that defines one GStreamer millisecond.
MSECOND :: 1000000
// Constant that defines one GStreamer nanosecond
NSECOND :: 1
// Use this flag on GObject properties of GstObject to indicate that
// they might not be available depending on environment such as OS, device, etc,
// so such properties will be installed conditionally only if the GstObject is
// able to support it.
PARAM_CONDITIONALLY_AVAILABLE :: 16384
// Use this flag on GObject properties to signal they can make sense to be.
// controlled over time. This hint is used by the GstController.
PARAM_CONTROLLABLE :: 512
// Use this flag on GObject properties of GstObject to indicate that
// during `gst-inspect` and friends, the default value should be used
// as default instead of the current value.
PARAM_DOC_SHOW_DEFAULT :: 8192
// Use this flag on GObject properties of GstElements to indicate that
// they can be changed when the element is in the PAUSED or lower state.
// This flag implies GST_PARAM_MUTABLE_READY.
PARAM_MUTABLE_PAUSED :: 2048
// Use this flag on GObject properties of GstElements to indicate that
// they can be changed when the element is in the PLAYING or lower state.
// This flag implies GST_PARAM_MUTABLE_PAUSED.
PARAM_MUTABLE_PLAYING :: 4096
// Use this flag on GObject properties of GstElements to indicate that
// they can be changed when the element is in the READY or lower state.
PARAM_MUTABLE_READY :: 1024
// Bits based on GST_PARAM_USER_SHIFT can be used by 3rd party applications.
PARAM_USER_SHIFT :: 65536
// The field name in a GstCaps that is used to signal the UUID of the protection
// system.
PROTECTION_SYSTEM_ID_CAPS_FIELD :: "protection-system"
// The protection system value of the unspecified UUID.
// In some cases the system protection ID is not present in the contents or in their
// metadata, as encrypted WebM.
// This define is used to set the value of the "system_id" field in GstProtectionEvent,
// with this value, the application will use an external information to choose which
// protection system to use.
//
// Example: The matroskademux uses this value in the case of encrypted WebM,
// the application will choose the appropriate protection system based on the information
// received through EME API.
PROTECTION_UNSPECIFIED_SYSTEM_ID :: "unspecified-system-id"
// printf format type used to debug GStreamer types. You can use this in
// combination with GStreamer's debug logging system as well as the functions
// gst_info_vasprintf(), gst_info_strdup_vprintf() and gst_info_strdup_printf()
// to pretty-print the following types: #GstCaps, #GstStructure,
// #GstCapsFeatures, #GstTagList, #GstDateTime, #GstBuffer, #GstBufferList,
// #GstMessage, #GstEvent, #GstQuery, #GstContext, #GstPad, #GstObject. All
// #GObject types will be printed as typename plus pointer, and everything
// else will simply be printed as pointer address.
//
// This can only be used on types whose size is >= sizeof(gpointer).
PTR_FORMAT :: "paA"
QUERY_NUM_SHIFT :: 8
// The same thing as #GST_QUERY_TYPE_UPSTREAM | #GST_QUERY_TYPE_DOWNSTREAM.
QUERY_TYPE_BOTH :: 3
// Constant that defines one GStreamer second.
SECOND :: 1000000000
// printf format type used to debug GStreamer segments. You can use this in
// combination with GStreamer's debug logging system as well as the functions
// gst_info_vasprintf(), gst_info_strdup_vprintf() and gst_info_strdup_printf()
// to pretty-print #GstSegment structures.
// This can only be used on pointers to GstSegment structures.
SEGMENT_FORMAT :: "paB"
SEGMENT_INSTANT_FLAGS :: 912
// A value which is guaranteed to never be returned by
// gst_util_seqnum_next().
//
// Can be used as a default value in variables used to store seqnum.
SEQNUM_INVALID :: 0
// printf format type used to debug GStreamer signed time value pointers. You
// can use this in combination with GStreamer's debug logging system as well as
// the functions gst_info_vasprintf(), gst_info_strdup_vprintf() and
// gst_info_strdup_printf() to pretty-print signed time (pointers to
// #GstClockTimeDiff or #gint64).
STIMEP_FORMAT :: "paS"
// A string that can be used in printf-like format strings to display a signed
// #GstClockTimeDiff or #gint64 value in `h:m:s` format.  Use GST_TIME_ARGS() to
// construct the matching arguments.
//
// Example:
//
// ``` C
// printf("%" GST_STIME_FORMAT "\n", GST_STIME_ARGS(ts));
// ```
STIME_FORMAT :: "c%"
// album containing this data (string)
//
// The album name as it should be displayed, e.g. 'The Jazz Guitar'
TAG_ALBUM :: "album"
// The artist of the entire album, as it should be displayed.
TAG_ALBUM_ARTIST :: "album-artist"
// The artist of the entire album, as it should be sorted.
TAG_ALBUM_ARTIST_SORTNAME :: "album-artist-sortname"
// album gain in dB (double)
TAG_ALBUM_GAIN :: "replaygain-album-gain"
// track gain in dB (double)
TAG_ALBUM_GAIN_R128 :: "r128-album-gain"
// peak of the album (double)
TAG_ALBUM_PEAK :: "replaygain-album-peak"
// album containing this data, as used for sorting (string)
//
// The album name as it should be sorted, e.g. 'Jazz Guitar, The'
TAG_ALBUM_SORTNAME :: "album-sortname"
// count of discs inside collection this disc belongs to (unsigned integer)
TAG_ALBUM_VOLUME_COUNT :: "album-disc-count"
// disc number inside a collection (unsigned integer)
TAG_ALBUM_VOLUME_NUMBER :: "album-disc-number"
// Arbitrary application data (sample)
//
// Some formats allow applications to add their own arbitrary data
// into files. This data is application dependent.
TAG_APPLICATION_DATA :: "application-data"
// Name of the application used to create the media (string)
TAG_APPLICATION_NAME :: "application-name"
// person(s) responsible for the recording (string)
//
// The artist name as it should be displayed, e.g. 'Jimi Hendrix' or
// 'The Guitar Heroes'
TAG_ARTIST :: "artist"
// person(s) responsible for the recording, as used for sorting (string)
//
// The artist name as it should be sorted, e.g. 'Hendrix, Jimi' or
// 'Guitar Heroes, The'
TAG_ARTIST_SORTNAME :: "artist-sortname"
// generic file attachment (sample) (sample taglist should specify the content
// type and if possible set "filename" to the file name of the
// attachment)
TAG_ATTACHMENT :: "attachment"
// codec the audio data is stored in (string)
TAG_AUDIO_CODEC :: "audio-codec"
// number of beats per minute in audio (double)
TAG_BEATS_PER_MINUTE :: "beats-per-minute"
// exact or average bitrate in bits/s (unsigned integer)
TAG_BITRATE :: "bitrate"
// codec the data is stored in (string)
TAG_CODEC :: "codec"
// free text commenting the data (string)
TAG_COMMENT :: "comment"
// person(s) who composed the recording (string)
TAG_COMPOSER :: "composer"
// The composer's name, used for sorting (string)
TAG_COMPOSER_SORTNAME :: "composer-sortname"
// conductor/performer refinement (string)
TAG_CONDUCTOR :: "conductor"
// contact information (string)
TAG_CONTACT :: "contact"
// container format the data is stored in (string)
TAG_CONTAINER_FORMAT :: "container-format"
// Unique identifier for the audio, video or text track this tag is associated
// with. The mappings for several container formats are defined in the [Sourcing
// In-band Media Resource Tracks from Media Containers into HTML
// specification](https://dev.w3.org/html5/html-sourcing-inband-tracks/).
TAG_CONTAINER_SPECIFIC_TRACK_ID :: "container-specific-track-id"
// copyright notice of the data (string)
TAG_COPYRIGHT :: "copyright"
// URI to location where copyright details can be found (string)
TAG_COPYRIGHT_URI :: "copyright-uri"
// date the data was created (#GDate structure)
TAG_DATE :: "date"
// date and time the data was created (#GstDateTime structure)
TAG_DATE_TIME :: "datetime"
// short text describing the content of the data (string)
TAG_DESCRIPTION :: "description"
// Manufacturer of the device used to create the media (string)
TAG_DEVICE_MANUFACTURER :: "device-manufacturer"
// Model of the device used to create the media (string)
TAG_DEVICE_MODEL :: "device-model"
// length in GStreamer time units (nanoseconds) (unsigned 64-bit integer)
TAG_DURATION :: "duration"
// name of the person or organisation that encoded the file. May contain a
// copyright message if the person or organisation also holds the copyright
// (string)
//
// Note: do not use this field to describe the encoding application. Use
// #GST_TAG_APPLICATION_NAME or #GST_TAG_COMMENT for that.
TAG_ENCODED_BY :: "encoded-by"
// encoder used to encode this stream (string)
TAG_ENCODER :: "encoder"
// version of the encoder used to encode this stream (unsigned integer)
TAG_ENCODER_VERSION :: "encoder-version"
// key/value text commenting the data (string)
//
// Must be in the form of 'key=comment' or
// 'key[lc]=comment' where 'lc' is an ISO-639
// language code.
//
// This tag is used for unknown Vorbis comment tags,
// unknown APE tags and certain ID3v2 comment fields.
TAG_EXTENDED_COMMENT :: "extended-comment"
// genre this data belongs to (string)
TAG_GENRE :: "genre"
// Indicates the direction the device is pointing to when capturing
// a media. It is represented as degrees in floating point representation,
// 0 means the geographic north, and increases clockwise (double from 0 to 360)
//
// See also #GST_TAG_GEO_LOCATION_MOVEMENT_DIRECTION
TAG_GEO_LOCATION_CAPTURE_DIRECTION :: "geo-location-capture-direction"
// The city (english name) where the media has been produced (string).
TAG_GEO_LOCATION_CITY :: "geo-location-city"
// The country (english name) where the media has been produced (string).
TAG_GEO_LOCATION_COUNTRY :: "geo-location-country"
// geo elevation of where the media has been recorded or produced in meters
// according to WGS84 (zero is average sea level) (double).
TAG_GEO_LOCATION_ELEVATION :: "geo-location-elevation"
// Represents the expected error on the horizontal positioning in
// meters (double).
TAG_GEO_LOCATION_HORIZONTAL_ERROR :: "geo-location-horizontal-error"
// geo latitude location of where the media has been recorded or produced in
// degrees according to WGS84 (zero at the equator, negative values for southern
// latitudes) (double).
TAG_GEO_LOCATION_LATITUDE :: "geo-location-latitude"
// geo longitude location of where the media has been recorded or produced in
// degrees according to WGS84 (zero at the prime meridian in Greenwich/UK,
// negative values for western longitudes). (double).
TAG_GEO_LOCATION_LONGITUDE :: "geo-location-longitude"
// Indicates the movement direction of the device performing the capture
// of a media. It is represented as degrees in floating point representation,
// 0 means the geographic north, and increases clockwise (double from 0 to 360)
//
// See also #GST_TAG_GEO_LOCATION_CAPTURE_DIRECTION
TAG_GEO_LOCATION_MOVEMENT_DIRECTION :: "geo-location-movement-direction"
// Speed of the capturing device when performing the capture.
// Represented in m/s. (double)
//
// See also #GST_TAG_GEO_LOCATION_MOVEMENT_DIRECTION
TAG_GEO_LOCATION_MOVEMENT_SPEED :: "geo-location-movement-speed"
// human readable descriptive location of where the media has been recorded or
// produced. (string).
TAG_GEO_LOCATION_NAME :: "geo-location-name"
// A location 'smaller' than GST_TAG_GEO_LOCATION_CITY that specifies better
// where the media has been produced. (e.g. the neighborhood) (string).
//
// This tag has been added as this is how it is handled/named in XMP's
// Iptc4xmpcore schema.
TAG_GEO_LOCATION_SUBLOCATION :: "geo-location-sublocation"
// Groups together media that are related and spans multiple tracks. An
// example are multiple pieces of a concerto. (string)
TAG_GROUPING :: "grouping"
// Homepage for this media (i.e. artist or movie homepage) (string)
TAG_HOMEPAGE :: "homepage"
// image (sample) (sample taglist should specify the content type and preferably
// also set "image-type" field as `GstTagImageType`)
TAG_IMAGE :: "image"
// Represents the 'Orientation' tag from EXIF. Defines how the image
// should be rotated and mirrored for display. (string)
//
// This tag has a predefined set of allowed values:
//   "rotate-0"
//   "rotate-90"
//   "rotate-180"
//   "rotate-270"
//   "flip-rotate-0"
//   "flip-rotate-90"
//   "flip-rotate-180"
//   "flip-rotate-270"
//
// The naming is adopted according to a possible transformation to perform
// on the image to fix its orientation, obviously equivalent operations will
// yield the same result.
//
// Rotations indicated by the values are in clockwise direction and
// 'flip' means an horizontal mirroring.
TAG_IMAGE_ORIENTATION :: "image-orientation"
// Information about the people behind a remix and similar
// interpretations of another existing piece (string)
TAG_INTERPRETED_BY :: "interpreted-by"
// International Standard Recording Code - see http://www.ifpi.org/isrc/ (string)
TAG_ISRC :: "isrc"
// comma separated keywords describing the content (string).
TAG_KEYWORDS :: "keywords"
// ISO-639-2 or ISO-639-1 code for the language the content is in (string)
//
// There is utility API in libgsttag in gst-plugins-base to obtain a translated
// language name from the language code: `gst_tag_get_language_name()`
TAG_LANGUAGE_CODE :: "language-code"
// Name of the language the content is in (string)
//
// Free-form name of the language the content is in, if a language code
// is not available. This tag should not be set in addition to a language
// code. It is undefined what language or locale the language name is in.
TAG_LANGUAGE_NAME :: "language-name"
// license of data (string)
TAG_LICENSE :: "license"
// URI to location where license details can be found (string)
TAG_LICENSE_URI :: "license-uri"
// Origin of media as a URI (location, where the original of the file or stream
// is hosted) (string)
TAG_LOCATION :: "location"
// The lyrics of the media (string)
TAG_LYRICS :: "lyrics"
// maximum bitrate in bits/s (unsigned integer)
TAG_MAXIMUM_BITRATE :: "maximum-bitrate"
// [Midi note number](http://en.wikipedia.org/wiki/Note#Note_designation_in_accordance_with_octave_name)
// of the audio track. This is useful for sample instruments and in particular
// for multi-samples.
TAG_MIDI_BASE_NOTE :: "midi-base-note"
// minimum bitrate in bits/s (unsigned integer)
TAG_MINIMUM_BITRATE :: "minimum-bitrate"
// nominal bitrate in bits/s (unsigned integer). The actual bitrate might be
// different from this target bitrate.
TAG_NOMINAL_BITRATE :: "nominal-bitrate"
// organization (string)
TAG_ORGANIZATION :: "organization"
// person(s) performing (string)
TAG_PERFORMER :: "performer"
// image that is meant for preview purposes, e.g. small icon-sized version
// (sample) (sample taglist should specify the content type)
TAG_PREVIEW_IMAGE :: "preview-image"
// Any private data that may be contained in tags (sample).
//
// It is represented by #GstSample in which #GstBuffer contains the
// binary data and the sample's info #GstStructure may contain any
// extra information that identifies the origin or meaning of the data.
//
// Private frames in ID3v2 tags ('PRIV' frames) will be represented
// using this tag, in which case the GstStructure will be named
// "ID3PrivateFrame" and contain a field named "owner" of type string
// which contains the owner-identification string from the tag.
TAG_PRIVATE_DATA :: "private-data"
// Name of the label or publisher (string)
TAG_PUBLISHER :: "publisher"
// reference level of track and album gain values (double)
TAG_REFERENCE_LEVEL :: "replaygain-reference-level"
// serial number of track (unsigned integer)
TAG_SERIAL :: "serial"
// Number of the episode within a season/show (unsigned integer)
TAG_SHOW_EPISODE_NUMBER :: "show-episode-number"
// Name of the show, used for displaying (string)
TAG_SHOW_NAME :: "show-name"
// Number of the season of a show/series (unsigned integer)
TAG_SHOW_SEASON_NUMBER :: "show-season-number"
// Name of the show, used for sorting (string)
TAG_SHOW_SORTNAME :: "show-sortname"
// codec/format the subtitle data is stored in (string)
TAG_SUBTITLE_CODEC :: "subtitle-codec"
// commonly used title (string)
//
// The title as it should be displayed, e.g. 'The Doll House'
TAG_TITLE :: "title"
// commonly used title, as used for sorting (string)
//
// The title as it should be sorted, e.g. 'Doll House, The'
TAG_TITLE_SORTNAME :: "title-sortname"
// count of tracks inside collection this track belongs to (unsigned integer)
TAG_TRACK_COUNT :: "track-count"
// track gain in dB (double)
TAG_TRACK_GAIN :: "replaygain-track-gain"
// track gain in dB (double)
TAG_TRACK_GAIN_R128 :: "r128-track-gain"
// track number inside a collection (unsigned integer)
TAG_TRACK_NUMBER :: "track-number"
// peak of the track (double)
TAG_TRACK_PEAK :: "replaygain-track-peak"
// Rating attributed by a person (likely the application user).
// The higher the value, the more the user likes this media
// (unsigned int from 0 to 100)
TAG_USER_RATING :: "user-rating"
// version of this data (string)
TAG_VERSION :: "version"
// codec the video data is stored in (string)
TAG_VIDEO_CODEC :: "video-codec"
// The well-known context type for sharing a #GstTaskPool between elements
// in a pipeline.
//
// Elements that support this context will post a %GST_MESSAGE_NEED_CONTEXT
// message on the bus when they need a task pool. Applications can respond
// by setting the context on the element or the pipeline. Elements will not
// query neighbors for this context type as the task pool is optional and
// elements will fall back to their default behavior if no pool is provided.
TASK_POOL_CONTEXT_TYPE :: "gst.task.pool"
// printf format type used to debug GStreamer ClockTime pointers. You can use
// this in combination with GStreamer's debug logging system as well as the
// functions gst_info_vasprintf(), gst_info_strdup_vprintf() and
// gst_info_strdup_printf() to pretty-print #GstClockTime pointers. This can
// only be used on pointers to GstClockTime values.
TIMEP_FORMAT :: "paT"
// A string that can be used in printf-like format strings to display a
// #GstClockTime value in `h:m:s` format.  Use GST_TIME_ARGS() to construct
// the matching arguments.
//
// Example:
//
// ``` C
// printf("%" GST_TIME_FORMAT "\n", GST_TIME_ARGS(ts));
// ```
TIME_FORMAT :: "u:%02u:%02u.%09u"
// Special value for the repeat_count set in gst_toc_entry_set_loop() or
// returned by gst_toc_entry_set_loop() to indicate infinite looping.
TOC_REPEAT_COUNT_INFINITE :: -1
// Value for #GstUri<!-- -->.port to indicate no port number.
URI_NO_PORT :: 0
// Constant that defines one GStreamer microsecond.
USECOND :: 1000
// Indicates that the first value provided to a comparison function
// (gst_value_compare()) is equal to the second one.
VALUE_EQUAL :: 0
// Indicates that the first value provided to a comparison function
// (gst_value_compare()) is greater than the second one.
VALUE_GREATER_THAN :: 1
// Indicates that the first value provided to a comparison function
// (gst_value_compare()) is lesser than the second one.
VALUE_LESS_THAN :: -1
// Indicates that the comparison function (gst_value_compare()) can not
// determine a order for the two provided values.
VALUE_UNORDERED :: 2
// The major version of GStreamer at compile time:
VERSION_MAJOR :: 1
// The micro version of GStreamer at compile time:
VERSION_MICRO :: 6
// The minor version of GStreamer at compile time:
VERSION_MINOR :: 28
// The nano version of GStreamer at compile time:
// Actual releases have 0, GIT versions have 1, prerelease versions have 2-...
VERSION_NANO :: 0

foreign import lib "system:gstreamer-1.0"

foreign lib {
	// Gets the maximum amount of memory blocks that a buffer can hold. This is a
	// compile time constant that can be queried with the function.
	//
	// When more memory blocks are added, existing memory blocks will be merged
	// together to make room for the new block.
	@(link_name = "gst_buffer_get_max_memory")
	buffer_get_max_memory :: proc() -> c.uint ---
	// Modifies a pointer to a #GstBufferList to point to a different
	// #GstBufferList. The modification is done atomically (so this is useful for
	// ensuring thread safety in some cases), and the reference counts are updated
	// appropriately (the old buffer list is unreffed, the new is reffed).
	//
	// Either @new_list or the #GstBufferList pointed to by @old_list may be %NULL.
	@(link_name = "gst_buffer_list_replace")
	buffer_list_replace :: proc(old_list: ^^BufferList, new_list: ^BufferList) -> b32 ---
	// Modifies a pointer to a #GstBufferList to point to a different
	// #GstBufferList. This function is similar to gst_buffer_list_replace() except
	// that it takes ownership of @new_list.
	@(link_name = "gst_buffer_list_take")
	buffer_list_take :: proc(old_list: ^^BufferList, new_list: ^BufferList) -> b32 ---
	// Calls @func from another thread and passes @user_data to it.
	@(link_name = "gst_call_async")
	call_async :: proc(func: CallAsyncFunc, user_data: rawptr) ---
	// Creates a #GstCapsFeatures from a string representation.
	// return transfer: full, nullable: true
	@(link_name = "gst_caps_features_from_string")
	caps_features_from_string :: proc(features: cstring) -> ^CapsFeatures ---
	// Converts @caps from a string representation.
	//
	// The implementation of serialization up to 1.20 would lead to unexpected results
	// when there were nested #GstCaps / #GstStructure deeper than one level.
	// return transfer: full, nullable: true
	@(link_name = "gst_caps_from_string")
	caps_from_string :: proc(string_: cstring) -> ^Caps ---
	// Applications might want to check if the runtime GStreamer version is greater
	// or equal to the version specified using @major, @minor and @micro.
	@(link_name = "gst_check_version")
	check_version :: proc(major: c.uint, minor: c.uint, micro: c.uint) -> b32 ---
	// Modifies a pointer to a #GstContext to point to a different #GstContext. The
	// modification is done atomically (so this is useful for ensuring thread safety
	// in some cases), and the reference counts are updated appropriately (the old
	// context is unreffed, the new one is reffed).
	//
	// Either @new_context or the #GstContext pointed to by @old_context may be %NULL.
	@(link_name = "gst_context_replace")
	context_replace :: proc(old_context: ^^Context, new_context: ^Context) -> b32 ---
	@(link_name = "gst_core_error_quark")
	core_error_quark :: proc() -> glib.Quark ---
	@(link_name = "gst_cpuid_supports_arm_neon")
	cpuid_supports_arm_neon :: proc() -> b32 ---
	@(link_name = "gst_cpuid_supports_arm_neon64")
	cpuid_supports_arm_neon64 :: proc() -> b32 ---
	@(link_name = "gst_cpuid_supports_x86_3dnow")
	cpuid_supports_x86_3dnow :: proc() -> b32 ---
	@(link_name = "gst_cpuid_supports_x86_avx")
	cpuid_supports_x86_avx :: proc() -> b32 ---
	@(link_name = "gst_cpuid_supports_x86_avx2")
	cpuid_supports_x86_avx2 :: proc() -> b32 ---
	@(link_name = "gst_cpuid_supports_x86_mmx")
	cpuid_supports_x86_mmx :: proc() -> b32 ---
	@(link_name = "gst_cpuid_supports_x86_mmxext")
	cpuid_supports_x86_mmxext :: proc() -> b32 ---
	@(link_name = "gst_cpuid_supports_x86_sse2")
	cpuid_supports_x86_sse2 :: proc() -> b32 ---
	@(link_name = "gst_cpuid_supports_x86_sse3")
	cpuid_supports_x86_sse3 :: proc() -> b32 ---
	@(link_name = "gst_cpuid_supports_x86_sse4_1")
	cpuid_supports_x86_sse4_1 :: proc() -> b32 ---
	@(link_name = "gst_cpuid_supports_x86_sse4_2")
	cpuid_supports_x86_sse4_2 :: proc() -> b32 ---
	@(link_name = "gst_cpuid_supports_x86_ssse3")
	cpuid_supports_x86_ssse3 :: proc() -> b32 ---
	// Adds the logging function to the list of logging functions.
	// Be sure to use #G_GNUC_NO_INSTRUMENT on that function, it is needed.
	@(link_name = "gst_debug_add_log_function")
	debug_add_log_function :: proc(func: LogFunction, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Adds a memory ringbuffer based debug logger that stores up to
	// @max_size_per_thread bytes of logs per thread and times out threads after
	// @thread_timeout seconds of inactivity.
	//
	// Logs can be fetched with gst_debug_ring_buffer_logger_get_logs() and the
	// logger can be removed again with gst_debug_remove_ring_buffer_logger().
	// Only one logger at a time is possible.
	@(link_name = "gst_debug_add_ring_buffer_logger")
	debug_add_ring_buffer_logger :: proc(max_size_per_thread: c.uint, thread_timeout: c.uint) ---
	// To aid debugging applications one can use this method to obtain the whole
	// network of gstreamer elements that form the pipeline into a dot file.
	// This data can be processed with graphviz to get an image.
	// return transfer: full, nullable: false
	@(link_name = "gst_debug_bin_to_dot_data")
	debug_bin_to_dot_data :: proc(bin: ^Bin, details: DebugGraphDetails) -> cstring ---
	// To aid debugging applications one can use this method to write out the whole
	// network of gstreamer elements that form the pipeline into a dot file.
	// This file can be processed with graphviz to get an image.
	//
	// ``` shell
	//  dot -Tpng -oimage.png graph_lowlevel.dot
	// ```
	@(link_name = "gst_debug_bin_to_dot_file")
	debug_bin_to_dot_file :: proc(bin: ^Bin, details: DebugGraphDetails, file_name: cstring) ---
	// This works like gst_debug_bin_to_dot_file(), but adds the current timestamp
	// to the filename, so that it can be used to take multiple snapshots.
	@(link_name = "gst_debug_bin_to_dot_file_with_ts")
	debug_bin_to_dot_file_with_ts :: proc(bin: ^Bin, details: DebugGraphDetails, file_name: cstring) ---
	// Constructs a string that can be used for getting the desired color in color
	// terminals.
	// You need to free the string after use.
	// return transfer: full, nullable: false
	@(link_name = "gst_debug_construct_term_color")
	debug_construct_term_color :: proc(colorinfo: c.uint) -> cstring ---
	// Constructs an integer that can be used for getting the desired color in
	// windows' terminals (cmd.exe). As there is no mean to underline, we simply
	// ignore this attribute.
	//
	// This function returns 0 on non-windows machines.
	@(link_name = "gst_debug_construct_win_color")
	debug_construct_win_color :: proc(colorinfo: c.uint) -> c.int ---
	// Returns a snapshot of a all categories that are currently in use . This list
	// may change anytime.
	// The caller has to free the list after use.
	// return transfer: container, nullable: false
	@(link_name = "gst_debug_get_all_categories")
	debug_get_all_categories :: proc() -> ^glib.SList ---
	// Changes the coloring mode for debug output.
	@(link_name = "gst_debug_get_color_mode")
	debug_get_color_mode :: proc() -> DebugColorMode ---
	// Returns the default threshold that is used for new categories.
	@(link_name = "gst_debug_get_default_threshold")
	debug_get_default_threshold :: proc() -> DebugLevel ---
	// return transfer: full, nullable: true
	@(link_name = "gst_debug_get_stack_trace")
	debug_get_stack_trace :: proc(flags: StackTraceFlags) -> cstring ---
	// Checks if debugging output is activated.
	@(link_name = "gst_debug_is_active")
	debug_is_active :: proc() -> b32 ---
	// Checks if the debugging output should be colored.
	@(link_name = "gst_debug_is_colored")
	debug_is_colored :: proc() -> b32 ---
	// Get the string representation of a debugging level
	@(link_name = "gst_debug_level_get_name")
	debug_level_get_name :: proc(level: DebugLevel) -> cstring ---
	// The default logging handler used by GStreamer. Logging functions get called
	// whenever a macro like GST_DEBUG or similar is used. By default this function
	// is setup to output the message and additional info to stderr (or the log file
	// specified via the GST_DEBUG_FILE environment variable) as received via
	// @user_data.
	//
	// You can add other handlers by using gst_debug_add_log_function().
	// And you can remove this handler by calling
	// gst_debug_remove_log_function(gst_debug_log_default);
	@(link_name = "gst_debug_log_default")
	debug_log_default :: proc(category: ^DebugCategory, level: DebugLevel, file: cstring, function: cstring, line: c.int, object: ^gobject.Object, message: ^DebugMessage, user_data: rawptr) ---
	// Returns the string representation for the specified debug log message
	// formatted in the same way as gst_debug_log_default() (the default handler),
	// without color. The purpose is to make it easy for custom log output
	// handlers to get a log output that is identical to what the default handler
	// would write out.
	// return transfer: full, nullable: false
	@(link_name = "gst_debug_log_get_line")
	debug_log_get_line :: proc(category: ^DebugCategory, level: DebugLevel, file: cstring, function: cstring, line: c.int, object: ^gobject.Object, message: ^DebugMessage) -> cstring ---
	// Logs the given message using the currently registered debugging handlers.
	@(link_name = "gst_debug_log_id_literal")
	debug_log_id_literal :: proc(category: ^DebugCategory, level: DebugLevel, file: cstring, function: cstring, line: c.int, id: cstring, message_string: cstring) ---
	// Logs a message with the specified context and ID. If the context has already
	// seen this message based on its flags configuration, the message will not be
	// logged.
	//
	// @level >= %GST_LEVEL_MEMDUMP is not supported.
	@(link_name = "gst_debug_log_id_literal_with_context")
	debug_log_id_literal_with_context :: proc(ctx: ^LogContext, level: DebugLevel, file: cstring, function: cstring, line: c.int, id: cstring, message: cstring) ---
	// Logs the given message using the currently registered debugging handlers.
	@(link_name = "gst_debug_log_literal")
	debug_log_literal :: proc(category: ^DebugCategory, level: DebugLevel, file: cstring, function: cstring, line: c.int, object: ^gobject.Object, message_string: cstring) ---
	// Logs a literal message with the specified context. Depending on the context
	// state, the message may not be logged at all.
	//
	// @level >= %GST_LEVEL_MEMDUMP is not supported.
	@(link_name = "gst_debug_log_literal_with_context")
	debug_log_literal_with_context :: proc(ctx: ^LogContext, level: DebugLevel, file: cstring, function: cstring, line: c.int, object: ^gobject.Object, message: cstring) ---
	// Returns a string that represents @ptr. This is safe to call with
	// %GstStructure, %GstCapsFeatures, %GstMiniObject s (e.g. %GstCaps,
	// %GstBuffer or %GstMessage), and %GObjects (e.g. %GstElement or %GstPad).
	//
	// The string representation is meant to be used for debugging purposes and
	// might change between GStreamer versions.
	//
	// Passing other kind of pointers might or might not work and is generally
	// unsafe to do.
	// return transfer: full, nullable: false
	@(link_name = "gst_debug_print_object")
	debug_print_object :: proc(ptr: rawptr) -> cstring ---
	// Returns a string that represents @segments.
	//
	// The string representation is meant to be used for debugging purposes and
	// might change between GStreamer versions.
	// return transfer: full, nullable: false
	@(link_name = "gst_debug_print_segment")
	debug_print_segment :: proc(segment: ^Segment) -> cstring ---
	// If libunwind, glibc backtrace or DbgHelp are present
	// a stack trace is printed.
	@(link_name = "gst_debug_print_stack_trace")
	debug_print_stack_trace :: proc() ---
	// Removes all registered instances of the given logging functions.
	@(link_name = "gst_debug_remove_log_function")
	debug_remove_log_function :: proc(func: LogFunction) -> c.uint ---
	// Removes all registered instances of log functions with the given user data.
	@(link_name = "gst_debug_remove_log_function_by_data")
	debug_remove_log_function_by_data :: proc(data: rawptr) -> c.uint ---
	// Removes any previously added ring buffer logger with
	// gst_debug_add_ring_buffer_logger().
	@(link_name = "gst_debug_remove_ring_buffer_logger")
	debug_remove_ring_buffer_logger :: proc() ---
	// Fetches the current logs per thread from the ring buffer logger. See
	// gst_debug_add_ring_buffer_logger() for details.
	// return transfer: full, nullable: false
	@(link_name = "gst_debug_ring_buffer_logger_get_logs")
	debug_ring_buffer_logger_get_logs :: proc() -> [^]cstring ---
	// If activated, debugging messages are sent to the debugging
	// handlers.
	// It makes sense to deactivate it for speed issues.
	// > This function is not threadsafe. It makes sense to only call it
	// during initialization.
	@(link_name = "gst_debug_set_active")
	debug_set_active :: proc(active: b32) ---
	// Changes the coloring mode for debug output.
	//
	// This function may be called before gst_init().
	@(link_name = "gst_debug_set_color_mode")
	debug_set_color_mode :: proc(mode: DebugColorMode) ---
	// Changes the coloring mode for debug output.
	//
	// This function may be called before gst_init().
	@(link_name = "gst_debug_set_color_mode_from_string")
	debug_set_color_mode_from_string :: proc(mode: cstring) ---
	// Sets or unsets the use of coloured debugging output.
	// Same as gst_debug_set_color_mode () with the argument being
	// being GST_DEBUG_COLOR_MODE_ON or GST_DEBUG_COLOR_MODE_OFF.
	//
	// This function may be called before gst_init().
	@(link_name = "gst_debug_set_colored")
	debug_set_colored :: proc(colored: b32) ---
	// Sets the default threshold to the given level and updates all categories to
	// use this threshold.
	//
	// This function may be called before gst_init().
	@(link_name = "gst_debug_set_default_threshold")
	debug_set_default_threshold :: proc(level: DebugLevel) ---
	// Sets all categories which match the given glob style pattern to the given
	// level.
	@(link_name = "gst_debug_set_threshold_for_name")
	debug_set_threshold_for_name :: proc(name: cstring, level: DebugLevel) ---
	// Sets the debug logging wanted in the same form as with the GST_DEBUG
	// environment variable. You can use wildcards such as `*`, but note that
	// the order matters when you use wild cards, e.g. `foosrc:6,*src:3,*:2` sets
	// everything to log level 2.
	@(link_name = "gst_debug_set_threshold_from_string")
	debug_set_threshold_from_string :: proc(list: cstring, reset: b32) ---
	// Resets all categories with the given name back to the default level.
	@(link_name = "gst_debug_unset_threshold_for_name")
	debug_unset_threshold_for_name :: proc(name: cstring) ---
	// Clean up any resources created by GStreamer in gst_init().
	//
	// It is normally not needed to call this function in a normal application
	// as the resources will automatically be freed when the program terminates.
	// This function is therefore mostly used by testsuites and other memory
	// profiling tools.
	//
	// After this call GStreamer (including this method) should not be used anymore.
	@(link_name = "gst_deinit")
	deinit :: proc() ---
	// Registers a new #GstDynamicTypeFactory in the registry
	@(link_name = "gst_dynamic_type_register")
	dynamic_type_register :: proc(plugin: ^Plugin, type_: c.size_t) -> b32 ---
	// Get a string describing the error message in the current locale.
	// return transfer: full, nullable: false
	@(link_name = "gst_error_get_message")
	error_get_message :: proc(domain: glib.Quark, code: c.int) -> cstring ---
	// Gets the #GstEventTypeFlags associated with @type.
	@(link_name = "gst_event_type_get_flags")
	event_type_get_flags :: proc(type_: EventType) -> EventTypeFlags ---
	// Get a printable name for the given event type. Do not modify or free.
	@(link_name = "gst_event_type_get_name")
	event_type_get_name :: proc(type_: EventType) -> cstring ---
	// Get the unique quark for the given event type.
	@(link_name = "gst_event_type_to_quark")
	event_type_to_quark :: proc(type_: EventType) -> glib.Quark ---
	// Converts the #GstEventType to an unsigned integer that
	// represents the ordering of sticky events when re-sending them.
	// A lower value represents a higher-priority event.
	@(link_name = "gst_event_type_to_sticky_ordering")
	event_type_to_sticky_ordering :: proc(type_: EventType) -> c.uint ---
	// Similar to g_filename_to_uri(), but attempts to handle relative file paths
	// as well. Before converting @filename into an URI, it will be prefixed by
	// the current working directory if it is a relative path, and then the path
	// will be canonicalised so that it doesn't contain any './' or '../' segments.
	//
	// On Windows @filename should be in UTF-8 encoding.
	// return transfer: full, nullable: true
	@(link_name = "gst_filename_to_uri")
	filename_to_uri_c :: proc(filename: cstring, error_: ^^glib.Error) -> cstring ---
	// Gets a string representing the given flow return.
	@(link_name = "gst_flow_get_name")
	flow_get_name :: proc(ret: FlowReturn) -> cstring ---
	// Get the unique quark for the given GstFlowReturn.
	@(link_name = "gst_flow_to_quark")
	flow_to_quark :: proc(ret: FlowReturn) -> glib.Quark ---
	// Return the format registered with the given nick.
	@(link_name = "gst_format_get_by_nick")
	format_get_by_nick :: proc(nick: cstring) -> Format ---
	// Get details about the given format.
	// return transfer: none, nullable: true
	@(link_name = "gst_format_get_details")
	format_get_details :: proc(format: Format) -> ^FormatDefinition ---
	// Get a printable name for the given format. Do not modify or free.
	// return transfer: none, nullable: true
	@(link_name = "gst_format_get_name")
	format_get_name :: proc(format: Format) -> cstring ---
	// Iterate all the registered formats. The format definition is read
	// only.
	// return transfer: full, nullable: false
	@(link_name = "gst_format_iterate_definitions")
	format_iterate_definitions :: proc() -> ^Iterator ---
	// Create a new GstFormat based on the nick or return an
	// already registered format with that nick.
	@(link_name = "gst_format_register")
	format_register :: proc(nick: cstring, description: cstring) -> Format ---
	// Get the unique quark for the given format.
	@(link_name = "gst_format_to_quark")
	format_to_quark :: proc(format: Format) -> glib.Quark ---
	// See if the given format is inside the format array.
	@(link_name = "gst_formats_contains")
	formats_contains :: proc(formats: [^]Format, format: Format) -> b32 ---
	// This helper is mostly helpful for plugins that need to
	// inspect the folder of the main executable to determine
	// their set of features.
	//
	// When a plugin is initialized from the gst-plugin-scanner
	// external process, the returned path will be the same as from the
	// parent process.
	// return transfer: none, nullable: true
	@(link_name = "gst_get_main_executable_path")
	get_main_executable_path :: proc() -> cstring ---
	// Initializes the GStreamer library, setting up internal path lists,
	// registering built-in elements, and loading standard plugins.
	//
	// Unless the plugin registry is disabled at compile time, the registry will be
	// loaded. By default this will also check if the registry cache needs to be
	// updated and rescan all plugins if needed. See gst_update_registry() for
	// details and section
	// <link linkend="gst-running">Running GStreamer Applications</link>
	// for how to disable automatic registry updates.
	//
	// WARNING: This function will terminate your program if it was unable to
	// initialize GStreamer for some reason. If you want your program to fall back,
	// use gst_init_check() instead.
	@(link_name = "gst_init")
	init :: proc(argc: ^c.int, argv: ^[^]^cstring) ---
	// Initializes the GStreamer library, setting up internal path lists,
	// registering built-in elements, and loading standard plugins.
	//
	// This function will return %FALSE if GStreamer could not be initialized
	// for some reason.  If you want your program to fail fatally,
	// use gst_init() instead.
	@(link_name = "gst_init_check")
	init_check_c :: proc(argc: ^c.int, argv: ^[^]^cstring, error_: ^^glib.Error) -> b32 ---
	// Checks if @obj is a #GstCapsFeatures
	@(link_name = "gst_is_caps_features")
	is_caps_features :: proc(obj: rawptr) -> b32 ---
	// Use this function to check if GStreamer has been initialized with gst_init()
	// or gst_init_check().
	@(link_name = "gst_is_initialized")
	is_initialized :: proc() -> b32 ---
	@(link_name = "gst_library_error_quark")
	library_error_quark :: proc() -> glib.Quark ---
	// Modifies a pointer to a #GstMessage to point to a different #GstMessage. This
	// function is similar to gst_message_replace() except that it takes ownership
	// of @new_message.
	@(link_name = "gst_message_take")
	message_take :: proc(old_message: ^^Message, new_message: ^Message) -> b32 ---
	// Get a printable name for the given message type. Do not modify or free.
	@(link_name = "gst_message_type_get_name")
	message_type_get_name :: proc(type_: MessageType) -> cstring ---
	// Get the unique quark for the given message type.
	@(link_name = "gst_message_type_to_quark")
	message_type_to_quark :: proc(type_: MessageType) -> glib.Quark ---
	// When a element like `tee` decides the allocation, each downstream element may
	// fill different parameters and pass them to gst_query_add_allocation_meta().
	// In order to keep these parameters, a merge operation is needed. This
	// aggregate function can combine the parameters from @params0 and @param1, and
	// write the result back into @aggregated_params.
	@(link_name = "gst_meta_api_type_aggregate_params")
	meta_api_type_aggregate_params :: proc(api: c.size_t, aggregated_params: ^^Structure, params0: ^Structure, params1: ^Structure) -> b32 ---
	@(link_name = "gst_meta_api_type_get_tags")
	meta_api_type_get_tags :: proc(api: c.size_t) -> [^]cstring ---
	// Check if @api was registered with @tag.
	@(link_name = "gst_meta_api_type_has_tag")
	meta_api_type_has_tag :: proc(api: c.size_t, tag: glib.Quark) -> b32 ---
	// Register and return a GType for the @api and associate it with
	// @tags.
	@(link_name = "gst_meta_api_type_register")
	meta_api_type_register_c :: proc(api: cstring, tags: [^]cstring) -> c.size_t ---
	// This function sets the aggregator function for a specific API type.
	@(link_name = "gst_meta_api_type_set_params_aggregator")
	meta_api_type_set_params_aggregator :: proc(api: c.size_t, aggregator: AllocationMetaParamsAggregator) ---
	@(link_name = "gst_meta_api_type_tags_contain_only")
	meta_api_type_tags_contain_only_c :: proc(api: c.size_t, valid_tags: [^]cstring) -> b32 ---
	// Recreate a #GstMeta from serialized data returned by
	// gst_meta_serialize() and add it to @buffer.
	//
	// Note that the meta must have been previously registered by calling one of
	// `gst_*_meta_get_info ()` functions.
	//
	// @consumed is set to the number of bytes that can be skipped from @data to
	// find the next meta serialization, if any. In case of parsing error that does
	// not allow to determine that size, @consumed is set to 0.
	// return transfer: none, nullable: true
	@(link_name = "gst_meta_deserialize")
	meta_deserialize_c :: proc(buffer: ^Buffer, data: [^]u8, size: c.size_t, consumed: ^u32) -> ^Meta ---
	// Lookup a previously registered meta info structure by its implementation name
	// @impl.
	// return transfer: none, nullable: true
	@(link_name = "gst_meta_get_info")
	meta_get_info :: proc(impl: cstring) -> ^MetaInfo ---
	// Register a new custom #GstMeta implementation, backed by an opaque
	// structure holding a #GstStructure.
	//
	// The registered info can be retrieved later with gst_meta_get_info() by using
	// @name as the key.
	//
	// The backing #GstStructure can be retrieved with
	// gst_custom_meta_get_structure(), its mutability is conditioned by the
	// writability of the buffer the meta is attached to.
	//
	// When @transform_func is %NULL, the meta and its backing #GstStructure
	// will always be copied when the transform operation is copy, other operations
	// are discarded, copy regions are ignored.
	@(link_name = "gst_meta_register_custom")
	meta_register_custom_c :: proc(name: cstring, tags: [^]cstring, transform_func: CustomMetaTransformFunction, user_data: rawptr, destroy_data: glib.DestroyNotify) -> ^MetaInfo ---
	// Simplified version of gst_meta_register_custom(), with no tags and no
	// transform function.
	@(link_name = "gst_meta_register_custom_simple")
	meta_register_custom_simple :: proc(name: cstring) -> ^MetaInfo ---
	// Atomically modifies a pointer to point to a new mini-object.
	// The reference count of @olddata is decreased and the reference count of
	// @newdata is increased.
	//
	// Either @newdata and the value pointed to by @olddata may be %NULL.
	@(link_name = "gst_mini_object_replace")
	mini_object_replace :: proc(olddata: ^^MiniObject, newdata: ^MiniObject) -> b32 ---
	// Modifies a pointer to point to a new mini-object. The modification
	// is done atomically. This version is similar to gst_mini_object_replace()
	// except that it does not increase the refcount of @newdata and thus
	// takes ownership of @newdata.
	//
	// Either @newdata and the value pointed to by @olddata may be %NULL.
	@(link_name = "gst_mini_object_take")
	mini_object_take :: proc(olddata: ^^MiniObject, newdata: ^MiniObject) -> b32 ---
	// Return the name of a pad mode, for use in debug messages mostly.
	@(link_name = "gst_pad_mode_get_name")
	pad_mode_get_name :: proc(mode: PadMode) -> cstring ---
	// This function creates a GstArray GParamSpec for use by objects/elements
	// that want to expose properties of GstArray type. This function is
	// typically * used in connection with g_object_class_install_property() in a
	// GObjects's instance_init function.
	// return transfer: full, nullable: false
	@(link_name = "gst_param_spec_array")
	param_spec_array :: proc(name: cstring, nick: cstring, blurb: cstring, element_spec: ^gobject.ParamSpec, flags: gobject.ParamFlags) -> ^gobject.ParamSpec ---
	// This function creates a fraction GParamSpec for use by objects/elements
	// that want to expose properties of fraction type. This function is typically
	// used in connection with g_object_class_install_property() in a GObjects's
	// instance_init function.
	// return transfer: full, nullable: true
	@(link_name = "gst_param_spec_fraction")
	param_spec_fraction :: proc(name: cstring, nick: cstring, blurb: cstring, min_num: c.int, min_denom: c.int, max_num: c.int, max_denom: c.int, default_num: c.int, default_denom: c.int, flags: gobject.ParamFlags) -> ^gobject.ParamSpec ---
	@(link_name = "gst_parent_buffer_meta_api_get_type")
	parent_buffer_meta_api_get_type :: proc() -> c.size_t ---
	// Gets the global #GstMetaInfo describing  the #GstParentBufferMeta meta.
	@(link_name = "gst_parent_buffer_meta_get_info")
	parent_buffer_meta_get_info :: proc() -> ^MetaInfo ---
	// This is a convenience wrapper around gst_parse_launch() to create a
	// #GstBin from a gst-launch-style pipeline description. See
	// gst_parse_launch() and the gst-launch man page for details about the
	// syntax. Ghost pads on the bin for unlinked source or sink pads
	// within the bin can automatically be created (but only a maximum of
	// one ghost pad for each direction will be created; if you expect
	// multiple unlinked source pads or multiple unlinked sink pads
	// and want them all ghosted, you will have to create the ghost pads
	// yourself).
	@(link_name = "gst_parse_bin_from_description")
	parse_bin_from_description_c :: proc(bin_description: cstring, ghost_unlinked_pads: b32, error_: ^^glib.Error) -> ^Bin ---
	// This is a convenience wrapper around gst_parse_launch() to create a
	// #GstBin from a gst-launch-style pipeline description. See
	// gst_parse_launch() and the gst-launch man page for details about the
	// syntax. Ghost pads on the bin for unlinked source or sink pads
	// within the bin can automatically be created (but only a maximum of
	// one ghost pad for each direction will be created; if you expect
	// multiple unlinked source pads or multiple unlinked sink pads
	// and want them all ghosted, you will have to create the ghost pads
	// yourself).
	@(link_name = "gst_parse_bin_from_description_full")
	parse_bin_from_description_full_c :: proc(bin_description: cstring, ghost_unlinked_pads: b32, context_: ^ParseContext, flags: ParseFlags, error_: ^^glib.Error) -> ^Element ---
	// Get the error quark used by the parsing subsystem.
	@(link_name = "gst_parse_error_quark")
	parse_error_quark :: proc() -> glib.Quark ---
	// Create a new pipeline based on command line syntax.
	// Please note that you might get a return value that is not %NULL even though
	// the @error is set. In this case there was a recoverable parsing error and you
	// can try to play the pipeline.
	//
	// To create a sub-pipeline (bin) for embedding into an existing pipeline
	// use gst_parse_bin_from_description().
	@(link_name = "gst_parse_launch")
	parse_launch_c :: proc(pipeline_description: cstring, error_: ^^glib.Error) -> ^Element ---
	// Create a new pipeline based on command line syntax.
	// Please note that you might get a return value that is not %NULL even though
	// the @error is set. In this case there was a recoverable parsing error and you
	// can try to play the pipeline.
	//
	// To create a sub-pipeline (bin) for embedding into an existing pipeline
	// use gst_parse_bin_from_description_full().
	@(link_name = "gst_parse_launch_full")
	parse_launch_full_c :: proc(pipeline_description: cstring, context_: ^ParseContext, flags: ParseFlags, error_: ^^glib.Error) -> ^Element ---
	// Create a new element based on command line syntax.
	// @error will contain an error message if an erroneous pipeline is specified.
	// An error does not mean that the pipeline could not be constructed.
	@(link_name = "gst_parse_launchv")
	parse_launchv_c :: proc(argv: [^]cstring, error_: ^^glib.Error) -> ^Element ---
	// Create a new element based on command line syntax.
	// @error will contain an error message if an erroneous pipeline is specified.
	// An error does not mean that the pipeline could not be constructed.
	@(link_name = "gst_parse_launchv_full")
	parse_launchv_full_c :: proc(argv: [^]cstring, context_: ^ParseContext, flags: ParseFlags, error_: ^^glib.Error) -> ^Element ---
	// Get the error quark.
	@(link_name = "gst_plugin_error_quark")
	plugin_error_quark :: proc() -> glib.Quark ---
	// Gets the directory for application specific presets if set by the
	// application.
	// return transfer: none, nullable: true
	@(link_name = "gst_preset_get_app_dir")
	preset_get_app_dir :: proc() -> cstring ---
	// Sets an extra directory as an absolute path that should be considered when
	// looking for presets. Any presets in the application dir will shadow the
	// system presets.
	@(link_name = "gst_preset_set_app_dir")
	preset_set_app_dir :: proc(app_dir: cstring) -> b32 ---
	// Iterates the supplied list of UUIDs and checks the GstRegistry for
	// all the decryptors supporting one of the supplied UUIDs.
	// return transfer: full, nullable: true
	@(link_name = "gst_protection_filter_systems_by_available_decryptors")
	protection_filter_systems_by_available_decryptors_c :: proc(system_identifiers: [^]cstring) -> [^]cstring ---
	@(link_name = "gst_protection_meta_api_get_type")
	protection_meta_api_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_protection_meta_get_info")
	protection_meta_get_info :: proc() -> ^MetaInfo ---
	// Iterates the supplied list of UUIDs and checks the GstRegistry for
	// an element that supports one of the supplied UUIDs. If more than one
	// element matches, the system ID of the highest ranked element is selected.
	// return transfer: none, nullable: true
	@(link_name = "gst_protection_select_system")
	protection_select_system_c :: proc(system_identifiers: [^]cstring) -> cstring ---
	// Modifies a pointer to a #GstQuery to point to a different #GstQuery. This
	// function is similar to gst_query_replace() except that it takes ownership of
	// @new_query.
	//
	// Either @new_query or the #GstQuery pointed to by @old_query may be %NULL.
	@(link_name = "gst_query_take")
	query_take :: proc(old_query: ^^Query, new_query: ^Query) -> b32 ---
	// Gets the #GstQueryTypeFlags associated with @type.
	@(link_name = "gst_query_type_get_flags")
	query_type_get_flags :: proc(type_: QueryType) -> QueryTypeFlags ---
	// Get a printable name for the given query type. Do not modify or free.
	@(link_name = "gst_query_type_get_name")
	query_type_get_name :: proc(type_: QueryType) -> cstring ---
	// Get the unique quark for the given query type.
	@(link_name = "gst_query_type_to_quark")
	query_type_to_quark :: proc(type_: QueryType) -> glib.Quark ---
	@(link_name = "gst_reference_timestamp_meta_api_get_type")
	reference_timestamp_meta_api_get_type :: proc() -> c.size_t ---
	// Gets the global #GstMetaInfo describing the #GstReferenceTimestampMeta meta.
	@(link_name = "gst_reference_timestamp_meta_get_info")
	reference_timestamp_meta_get_info :: proc() -> ^MetaInfo ---
	@(link_name = "gst_resource_error_quark")
	resource_error_quark :: proc() -> glib.Quark ---
	// Some functions in the GStreamer core might install a custom SIGSEGV handler
	// to better catch and report errors to the application. Currently this feature
	// is enabled by default when loading plugins.
	//
	// Applications might want to disable this behaviour with the
	// gst_segtrap_set_enabled() function. This is typically done if the application
	// wants to install its own handler without GStreamer interfering.
	@(link_name = "gst_segtrap_is_enabled")
	segtrap_is_enabled :: proc() -> b32 ---
	// Applications might want to disable/enable the SIGSEGV handling of
	// the GStreamer core. See gst_segtrap_is_enabled() for more information.
	@(link_name = "gst_segtrap_set_enabled")
	segtrap_set_enabled :: proc(enabled: b32) ---
	// Gets a string representing the given state transition.
	@(link_name = "gst_state_change_get_name")
	state_change_get_name :: proc(transition: StateChange) -> cstring ---
	// Gets a string representing the given state change result.
	@(link_name = "gst_state_change_return_get_name")
	state_change_return_get_name :: proc(state_ret: StateChangeReturn) -> cstring ---
	// Gets a string representing the given state.
	@(link_name = "gst_state_get_name")
	state_get_name :: proc(state: State) -> cstring ---
	@(link_name = "gst_stream_error_quark")
	stream_error_quark :: proc() -> glib.Quark ---
	// Get a descriptive string for a given #GstStreamType
	@(link_name = "gst_stream_type_get_name")
	stream_type_get_name :: proc(stype: StreamType) -> cstring ---
	// Atomically modifies a pointer to point to a new structure.
	// The #GstStructure @oldstr_ptr is pointing to is freed and
	// @newstr is taken ownership over.
	//
	// Either @newstr and the value pointed to by @oldstr_ptr may be %NULL.
	//
	// It is a programming error if both @newstr and the value pointed to by
	// @oldstr_ptr refer to the same, non-%NULL structure.
	@(link_name = "gst_structure_take")
	structure_take :: proc(oldstr_ptr: ^^Structure, newstr: ^Structure) -> b32 ---
	// Checks if the given type is already registered.
	@(link_name = "gst_tag_exists")
	tag_exists :: proc(tag: cstring) -> b32 ---
	// Returns the human-readable description of this tag, You must not change or
	// free this string.
	@(link_name = "gst_tag_get_description")
	tag_get_description :: proc(tag: cstring) -> cstring ---
	// Gets the flag of @tag.
	@(link_name = "gst_tag_get_flag")
	tag_get_flag :: proc(tag: cstring) -> TagFlag ---
	// Returns the human-readable name of this tag, You must not change or free
	// this string.
	@(link_name = "gst_tag_get_nick")
	tag_get_nick :: proc(tag: cstring) -> cstring ---
	// Gets the #GType used for this tag.
	@(link_name = "gst_tag_get_type")
	tag_get_type :: proc(tag: cstring) -> c.size_t ---
	// Checks if the given tag is fixed. A fixed tag can only contain one value.
	// Unfixed tags can contain lists of values.
	@(link_name = "gst_tag_is_fixed")
	tag_is_fixed :: proc(tag: cstring) -> b32 ---
	// Copies the contents for the given tag into the value,
	// merging multiple values into one if multiple values are associated
	// with the tag.
	// You must g_value_unset() the value after use.
	@(link_name = "gst_tag_list_copy_value")
	tag_list_copy_value_c :: proc(dest: ^gobject.Value, list: ^TagList, tag: cstring) -> b32 ---
	// Modifies a pointer to a #GstTagList to point to a different #GstTagList. The
	// modification is done atomically (so this is useful for ensuring thread
	// safety in some cases), and the reference counts are updated appropriately
	// (the old tag list is unreffed, the new is reffed).
	//
	// Either @new_taglist or the #GstTagList pointed to by @old_taglist may be
	// %NULL.
	@(link_name = "gst_tag_list_replace")
	tag_list_replace :: proc(old_taglist: ^^TagList, new_taglist: ^TagList) -> b32 ---
	// Modifies a pointer to a #GstTagList to point to a different #GstTagList.
	// This function is similar to gst_tag_list_replace() except that it takes
	// ownership of @new_taglist.
	@(link_name = "gst_tag_list_take")
	tag_list_take :: proc(old_taglist: ^^TagList, new_taglist: ^TagList) -> b32 ---
	// This is a convenience function for the func argument of gst_tag_register().
	// It concatenates all given strings using a comma. The tag must be registered
	// as a G_TYPE_STRING or this function will fail.
	@(link_name = "gst_tag_merge_strings_with_comma")
	tag_merge_strings_with_comma_c :: proc(dest: ^gobject.Value, src: ^gobject.Value) ---
	// This is a convenience function for the func argument of gst_tag_register().
	// It creates a copy of the first value from the list.
	@(link_name = "gst_tag_merge_use_first")
	tag_merge_use_first_c :: proc(dest: ^gobject.Value, src: ^gobject.Value) ---
	// Converts @type to a string representation.
	@(link_name = "gst_toc_entry_type_get_nick")
	toc_entry_type_get_nick :: proc(type_: TocEntryType) -> cstring ---
	// Get a list of all active tracer objects owned by the tracing framework for
	// the entirety of the run-time of the process or till gst_deinit() is called.
	// return transfer: full, nullable: false
	@(link_name = "gst_tracing_get_active_tracers")
	tracing_get_active_tracers :: proc() -> ^glib.List ---
	// Register @func to be called when the trace hook @detail is getting invoked.
	// Use %NULL for @detail to register to all hooks.
	@(link_name = "gst_tracing_register_hook")
	tracing_register_hook :: proc(tracer: ^Tracer, detail: cstring, func: gobject.Callback) ---
	// Registers a new typefind function to be used for typefinding. After
	// registering this function will be available for typefinding.
	// This function is typically called during an element's plugin initialization.
	@(link_name = "gst_type_find_register")
	type_find_register :: proc(plugin: ^Plugin, name: cstring, rank: c.uint, func: TypeFindFunction, extensions: cstring, possible_caps: ^Caps, data: rawptr, data_notify: glib.DestroyNotify) -> b32 ---
	// Checks if @type is plugin API. See gst_type_mark_as_plugin_api() for
	// details.
	@(link_name = "gst_type_is_plugin_api")
	type_is_plugin_api_c :: proc(type_: c.size_t, flags: ^PluginAPIFlags) -> b32 ---
	// Marks @type as plugin API. This should be called in `class_init` of
	// elements that expose new types (i.e. enums, flags or internal GObjects) via
	// properties, signals or pad templates.
	//
	// Types exposed by plugins are not automatically added to the documentation
	// as they might originate from another library and should in that case be
	// documented via that library instead.
	//
	// By marking a type as plugin API it will be included in the documentation of
	// the plugin that defines it.
	@(link_name = "gst_type_mark_as_plugin_api")
	type_mark_as_plugin_api :: proc(type_: c.size_t, flags: PluginAPIFlags) ---
	// Forces GStreamer to re-scan its plugin paths and update the default
	// plugin registry.
	//
	// Applications will almost never need to call this function, it is only
	// useful if the application knows new plugins have been installed (or old
	// ones removed) since the start of the application (or, to be precise, the
	// first call to gst_init()) and the application wants to make use of any
	// newly-installed plugins without restarting the application.
	//
	// Applications should assume that the registry update is neither atomic nor
	// thread-safe and should therefore not have any dynamic pipelines running
	// (including the playbin and decodebin elements) and should also not create
	// any elements or access the GStreamer registry while the update is in
	// progress.
	//
	// Note that this function may block for a significant amount of time.
	@(link_name = "gst_update_registry")
	update_registry :: proc() -> b32 ---
	// Constructs a URI for a given valid protocol and location.
	//
	// Free-function: g_free
	// return transfer: full, nullable: false
	@(link_name = "gst_uri_construct")
	uri_construct :: proc(protocol: cstring, location: cstring) -> cstring ---
	@(link_name = "gst_uri_error_quark")
	uri_error_quark :: proc() -> glib.Quark ---
	// Parses a URI string into a new #GstUri object. Will return NULL if the URI
	// cannot be parsed.
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_from_string")
	uri_from_string :: proc(uri: cstring) -> ^Uri ---
	// Parses a URI string into a new #GstUri object. Will return NULL if the URI
	// cannot be parsed. This is identical to gst_uri_from_string() except that
	// the userinfo and fragment components of the URI will not be unescaped while
	// parsing.
	//
	// Use this when you need to extract a username and password from the userinfo
	// such as https://user:password@example.com since either may contain
	// a URI-escaped ':' character. gst_uri_from_string() will unescape the entire
	// userinfo component, which will make it impossible to know which ':'
	// delineates the username and password.
	//
	// The same applies to the fragment component of the URI, such as
	// https://example.com/path#fragment which may contain a URI-escaped '#'.
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_from_string_escaped")
	uri_from_string_escaped :: proc(uri: cstring) -> ^Uri ---
	// Extracts the location out of a given valid URI, ie. the protocol and "://"
	// are stripped from the URI, which means that the location returned includes
	// the hostname if one is specified. The returned string must be freed using
	// g_free().
	//
	// Free-function: g_free
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_get_location")
	uri_get_location :: proc(uri: cstring) -> cstring ---
	// Extracts the protocol out of a given valid URI. The returned string must be
	// freed using g_free().
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_get_protocol")
	uri_get_protocol :: proc(uri: cstring) -> cstring ---
	// Checks if the protocol of a given valid URI matches @protocol.
	@(link_name = "gst_uri_has_protocol")
	uri_has_protocol :: proc(uri: cstring, protocol: cstring) -> b32 ---
	// Tests if the given string is a valid URI identifier. URIs start with a valid
	// scheme followed by ":" and maybe a string identifying the location.
	@(link_name = "gst_uri_is_valid")
	uri_is_valid :: proc(uri: cstring) -> b32 ---
	// This is a convenience function to join two URI strings and return the result.
	// The returned string should be g_free()'d after use.
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_join_strings")
	uri_join_strings :: proc(base_uri: cstring, ref_uri: cstring) -> cstring ---
	// Checks if an element exists that supports the given URI protocol. Note
	// that a positive return value does not imply that a subsequent call to
	// gst_element_make_from_uri() is guaranteed to work.
	@(link_name = "gst_uri_protocol_is_supported")
	uri_protocol_is_supported :: proc(type_: URIType, protocol: cstring) -> b32 ---
	// Tests if the given string is a valid protocol identifier. Protocols
	// must consist of alphanumeric characters, '+', '-' and '.' and must
	// start with a alphabetic character. See RFC 3986 Section 3.1.
	@(link_name = "gst_uri_protocol_is_valid")
	uri_protocol_is_valid :: proc(protocol: cstring) -> b32 ---
	// Searches inside @array for @search_data by using the comparison function
	// @search_func. @array must be sorted ascending.
	//
	// As @search_data is always passed as second argument to @search_func it's
	// not required that @search_data has the same type as the array elements.
	//
	// The complexity of this search function is O(log (num_elements)).
	// return transfer: none, nullable: true
	@(link_name = "gst_util_array_binary_search")
	util_array_binary_search :: proc(array: rawptr, num_elements: c.uint, element_size: c.size_t, search_func: glib.CompareDataFunc, mode: SearchMode, search_data: rawptr, user_data: rawptr) -> rawptr ---
	// Returns smallest integral value not less than log2(v).
	@(link_name = "gst_util_ceil_log2")
	util_ceil_log2 :: proc(v: u32) -> c.uint ---
	// Transforms a #gdouble to a fraction and simplifies
	// the result.
	@(link_name = "gst_util_double_to_fraction")
	util_double_to_fraction_c :: proc(src: c.double, dest_n: ^c.int, dest_d: ^c.int) ---
	// Dumps the buffer memory into a hex representation. Useful for debugging.
	@(link_name = "gst_util_dump_buffer")
	util_dump_buffer :: proc(buf: ^Buffer) ---
	// Dumps the memory block into a hex representation. Useful for debugging.
	@(link_name = "gst_util_dump_mem")
	util_dump_mem_c :: proc(mem: [^]u8, size: c.uint) ---
	// Compares the given filenames using natural ordering.
	@(link_name = "gst_util_filename_compare")
	util_filename_compare :: proc(a: cstring, b: cstring) -> c.int ---
	// Returns smallest integral value not bigger than log2(v).
	@(link_name = "gst_util_floor_log2")
	util_floor_log2 :: proc(v: u32) -> c.uint ---
	// Adds the fractions @a_n/@a_d and @b_n/@b_d and stores
	// the result in @res_n and @res_d.
	@(link_name = "gst_util_fraction_add")
	util_fraction_add_c :: proc(a_n: c.int, a_d: c.int, b_n: c.int, b_d: c.int, res_n: ^c.int, res_d: ^c.int) -> b32 ---
	// Compares the fractions @a_n/@a_d and @b_n/@b_d and returns
	// -1 if a < b, 0 if a = b and 1 if a > b.
	@(link_name = "gst_util_fraction_compare")
	util_fraction_compare :: proc(a_n: c.int, a_d: c.int, b_n: c.int, b_d: c.int) -> c.int ---
	// Multiplies the fractions @a_n/@a_d and @b_n/@b_d and stores
	// the result in @res_n and @res_d.
	@(link_name = "gst_util_fraction_multiply")
	util_fraction_multiply_c :: proc(a_n: c.int, a_d: c.int, b_n: c.int, b_d: c.int, res_n: ^c.int, res_d: ^c.int) -> b32 ---
	// Multiplies the fractions @a_n/@a_d and @b_n/@b_d and stores
	// the result in @res_n and @res_d.
	@(link_name = "gst_util_fraction_multiply_int64")
	util_fraction_multiply_int64_c :: proc(a_n: i64, a_d: i64, b_n: i64, b_d: i64, res_n: ^i64, res_d: ^i64) -> b32 ---
	// Transforms a fraction to a #gdouble.
	@(link_name = "gst_util_fraction_to_double")
	util_fraction_to_double_c :: proc(src_n: c.int, src_d: c.int, dest: ^c.double) ---
	@(link_name = "gst_util_gdouble_to_guint64")
	util_gdouble_to_guint64 :: proc(value: c.double) -> u64 ---
	// Get a property of type %GST_TYPE_ARRAY and transform it into a
	// #GValueArray. This allow language bindings to get GST_TYPE_ARRAY
	// properties which are otherwise not an accessible type.
	@(link_name = "gst_util_get_object_array")
	util_get_object_array_c :: proc(object: ^gobject.Object, name: cstring, array: ^^gobject.ValueArray) -> b32 ---
	// Get a timestamp as GstClockTime to be used for interval measurements.
	// The timestamp should not be interpreted in any other way.
	@(link_name = "gst_util_get_timestamp")
	util_get_timestamp :: proc() -> ClockTime ---
	// Calculates the greatest common divisor of @a
	// and @b.
	@(link_name = "gst_util_greatest_common_divisor")
	util_greatest_common_divisor :: proc(a: c.int, b: c.int) -> c.int ---
	// Calculates the greatest common divisor of @a
	// and @b.
	@(link_name = "gst_util_greatest_common_divisor_int64")
	util_greatest_common_divisor_int64 :: proc(a: i64, b: i64) -> i64 ---
	// Return a constantly incrementing group id.
	//
	// This function is used to generate a new group-id for the
	// stream-start event.
	//
	// This function never returns %GST_GROUP_ID_INVALID (which is 0)
	@(link_name = "gst_util_group_id_next")
	util_group_id_next :: proc() -> c.uint ---
	@(link_name = "gst_util_guint64_to_gdouble")
	util_guint64_to_gdouble :: proc(value: u64) -> c.double ---
	// Compare two sequence numbers, handling wraparound.
	//
	// The current implementation just returns (gint32)(@s1 - @s2).
	@(link_name = "gst_util_seqnum_compare")
	util_seqnum_compare :: proc(s1: u32, s2: u32) -> i32 ---
	// Return a constantly incrementing sequence number.
	//
	// This function is used internally to GStreamer to be able to determine which
	// events and messages are "the same". For example, elements may set the seqnum
	// on a segment-done message to be the same as that of the last seek event, to
	// indicate that event and the message correspond to the same segment.
	//
	// This function never returns %GST_SEQNUM_INVALID (which is 0).
	@(link_name = "gst_util_seqnum_next")
	util_seqnum_next :: proc() -> u32 ---
	// Converts the string value to the type of the objects argument and
	// sets the argument with it.
	//
	// Note that this function silently returns if @object has no property named
	// @name or when @value cannot be converted to the type of the property.
	@(link_name = "gst_util_set_object_arg")
	util_set_object_arg :: proc(object: ^gobject.Object, name: cstring, value: cstring) ---
	// Transfer a #GValueArray to %GST_TYPE_ARRAY and set this value on the
	// specified property name. This allow language bindings to set GST_TYPE_ARRAY
	// properties which are otherwise not an accessible type.
	@(link_name = "gst_util_set_object_array")
	util_set_object_array :: proc(object: ^gobject.Object, name: cstring, array: ^gobject.ValueArray) -> b32 ---
	// Converts the string to the type of the value and
	// sets the value with it.
	//
	// Note that this function is dangerous as it does not return any indication
	// if the conversion worked or not.
	@(link_name = "gst_util_set_value_from_string")
	util_set_value_from_string_c :: proc(value: ^gobject.Value, value_str: cstring) ---
	// Calculates the simpler representation of @numerator and @denominator and
	// update both values with the resulting simplified fraction.
	//
	// Simplify a fraction using a simple continued fraction decomposition.
	// The idea here is to convert fractions such as 333333/10000000 to 1/30
	// using 32 bit arithmetic only. The algorithm is not perfect and relies
	// upon two arbitrary parameters to remove non-significative terms from
	// the simple continued fraction decomposition. Using 8 and 333 for
	// @n_terms and @threshold respectively seems to give nice results.
	@(link_name = "gst_util_simplify_fraction")
	util_simplify_fraction :: proc(numerator: ^c.int, denominator: ^c.int, n_terms: c.uint, threshold: c.uint) ---
	// Scale @val by the rational number @num / @denom, avoiding overflows and
	// underflows and without loss of precision.
	//
	// This function can potentially be very slow if val and num are both
	// greater than G_MAXUINT32.
	@(link_name = "gst_util_uint64_scale")
	util_uint64_scale :: proc(val: u64, num: u64, denom: u64) -> u64 ---
	// Scale @val by the rational number @num / @denom, avoiding overflows and
	// underflows and without loss of precision.
	//
	// This function can potentially be very slow if val and num are both
	// greater than G_MAXUINT32.
	@(link_name = "gst_util_uint64_scale_ceil")
	util_uint64_scale_ceil :: proc(val: u64, num: u64, denom: u64) -> u64 ---
	// Scale @val by the rational number @num / @denom, avoiding overflows and
	// underflows and without loss of precision.  @num must be non-negative and
	// @denom must be positive.
	@(link_name = "gst_util_uint64_scale_int")
	util_uint64_scale_int :: proc(val: u64, num: c.int, denom: c.int) -> u64 ---
	// Scale @val by the rational number @num / @denom, avoiding overflows and
	// underflows and without loss of precision.  @num must be non-negative and
	// @denom must be positive.
	@(link_name = "gst_util_uint64_scale_int_ceil")
	util_uint64_scale_int_ceil :: proc(val: u64, num: c.int, denom: c.int) -> u64 ---
	// Scale @val by the rational number @num / @denom, avoiding overflows and
	// underflows and without loss of precision.  @num must be non-negative and
	// @denom must be positive.
	@(link_name = "gst_util_uint64_scale_int_round")
	util_uint64_scale_int_round :: proc(val: u64, num: c.int, denom: c.int) -> u64 ---
	// Scale @val by the rational number @num / @denom, avoiding overflows and
	// underflows and without loss of precision.
	//
	// This function can potentially be very slow if val and num are both
	// greater than G_MAXUINT32.
	@(link_name = "gst_util_uint64_scale_round")
	util_uint64_scale_round :: proc(val: u64, num: u64, denom: u64) -> u64 ---
	// Determines if @value1 and @value2 can be compared.
	@(link_name = "gst_value_can_compare")
	value_can_compare :: proc(value1: ^gobject.Value, value2: ^gobject.Value) -> b32 ---
	// Determines if intersecting two values will produce a valid result.
	// Two values will produce a valid intersection if they have the same
	// type.
	@(link_name = "gst_value_can_intersect")
	value_can_intersect :: proc(value1: ^gobject.Value, value2: ^gobject.Value) -> b32 ---
	// Checks if it's possible to subtract @subtrahend from @minuend.
	@(link_name = "gst_value_can_subtract")
	value_can_subtract :: proc(minuend: ^gobject.Value, subtrahend: ^gobject.Value) -> b32 ---
	// Determines if @value1 and @value2 can be non-trivially unioned.
	// Any two values can be trivially unioned by adding both of them
	// to a GstValueList.  However, certain types have the possibility
	// to be unioned in a simpler way.  For example, an integer range
	// and an integer can be unioned if the integer is a subset of the
	// integer range.  If there is the possibility that two values can
	// be unioned, this function returns %TRUE.
	@(link_name = "gst_value_can_union")
	value_can_union :: proc(value1: ^gobject.Value, value2: ^gobject.Value) -> b32 ---
	// Compares @value1 and @value2.  If @value1 and @value2 cannot be
	// compared, the function returns GST_VALUE_UNORDERED.  Otherwise,
	// if @value1 is greater than @value2, GST_VALUE_GREATER_THAN is returned.
	// If @value1 is less than @value2, GST_VALUE_LESS_THAN is returned.
	// If the values are equal, GST_VALUE_EQUAL is returned.
	@(link_name = "gst_value_compare")
	value_compare :: proc(value1: ^gobject.Value, value2: ^gobject.Value) -> c.int ---
	// Tries to deserialize a string into the type specified by the given GValue.
	// If the operation succeeds, %TRUE is returned, %FALSE otherwise.
	@(link_name = "gst_value_deserialize")
	value_deserialize_c :: proc(dest: ^gobject.Value, src: cstring) -> b32 ---
	// Tries to deserialize a string into the type specified by the given GValue.
	// @pspec may be used to guide the deserializing of nested members.
	// If the operation succeeds, %TRUE is returned, %FALSE otherwise.
	@(link_name = "gst_value_deserialize_with_pspec")
	value_deserialize_with_pspec_c :: proc(dest: ^gobject.Value, src: cstring, pspec: ^gobject.ParamSpec) -> b32 ---
	// Fixate @src into a new value @dest.
	// For ranges, the first element is taken. For lists and arrays, the
	// first item is fixated and returned.
	// If @src is already fixed, this function returns %FALSE.
	@(link_name = "gst_value_fixate")
	value_fixate :: proc(dest: ^gobject.Value, src: ^gobject.Value) -> b32 ---
	// Multiplies the two #GValue items containing a #GST_TYPE_FRACTION and sets
	// @product to the product of the two fractions.
	@(link_name = "gst_value_fraction_multiply")
	value_fraction_multiply :: proc(product: ^gobject.Value, factor1: ^gobject.Value, factor2: ^gobject.Value) -> b32 ---
	// Subtracts the @subtrahend from the @minuend and sets @dest to the result.
	@(link_name = "gst_value_fraction_subtract")
	value_fraction_subtract :: proc(dest: ^gobject.Value, minuend: ^gobject.Value, subtrahend: ^gobject.Value) -> b32 ---
	// Gets the bitmask specified by @value.
	@(link_name = "gst_value_get_bitmask")
	value_get_bitmask :: proc(value: ^gobject.Value) -> u64 ---
	// Gets the contents of @value. The reference count of the returned
	// #GstCaps will not be modified, therefore the caller must take one
	// before getting rid of the @value.
	@(link_name = "gst_value_get_caps")
	value_get_caps :: proc(value: ^gobject.Value) -> ^Caps ---
	// Gets the contents of @value.
	@(link_name = "gst_value_get_caps_features")
	value_get_caps_features :: proc(value: ^gobject.Value) -> ^CapsFeatures ---
	// Gets the maximum of the range specified by @value.
	@(link_name = "gst_value_get_double_range_max")
	value_get_double_range_max :: proc(value: ^gobject.Value) -> c.double ---
	// Gets the minimum of the range specified by @value.
	@(link_name = "gst_value_get_double_range_min")
	value_get_double_range_min :: proc(value: ^gobject.Value) -> c.double ---
	// Retrieve the flags field of a GstFlagSet @value.
	@(link_name = "gst_value_get_flagset_flags")
	value_get_flagset_flags :: proc(value: ^gobject.Value) -> c.uint ---
	// Retrieve the mask field of a GstFlagSet @value.
	@(link_name = "gst_value_get_flagset_mask")
	value_get_flagset_mask :: proc(value: ^gobject.Value) -> c.uint ---
	// Gets the denominator of the fraction specified by @value.
	@(link_name = "gst_value_get_fraction_denominator")
	value_get_fraction_denominator :: proc(value: ^gobject.Value) -> c.int ---
	// Gets the numerator of the fraction specified by @value.
	@(link_name = "gst_value_get_fraction_numerator")
	value_get_fraction_numerator :: proc(value: ^gobject.Value) -> c.int ---
	// Gets the maximum of the range specified by @value.
	// return transfer: none, nullable: true
	@(link_name = "gst_value_get_fraction_range_max")
	value_get_fraction_range_max :: proc(value: ^gobject.Value) -> ^gobject.Value ---
	// Gets the minimum of the range specified by @value.
	// return transfer: none, nullable: true
	@(link_name = "gst_value_get_fraction_range_min")
	value_get_fraction_range_min :: proc(value: ^gobject.Value) -> ^gobject.Value ---
	// Gets the maximum of the range specified by @value.
	@(link_name = "gst_value_get_int64_range_max")
	value_get_int64_range_max :: proc(value: ^gobject.Value) -> i64 ---
	// Gets the minimum of the range specified by @value.
	@(link_name = "gst_value_get_int64_range_min")
	value_get_int64_range_min :: proc(value: ^gobject.Value) -> i64 ---
	// Gets the step of the range specified by @value.
	@(link_name = "gst_value_get_int64_range_step")
	value_get_int64_range_step :: proc(value: ^gobject.Value) -> i64 ---
	// Gets the maximum of the range specified by @value.
	@(link_name = "gst_value_get_int_range_max")
	value_get_int_range_max :: proc(value: ^gobject.Value) -> c.int ---
	// Gets the minimum of the range specified by @value.
	@(link_name = "gst_value_get_int_range_min")
	value_get_int_range_min :: proc(value: ^gobject.Value) -> c.int ---
	// Gets the step of the range specified by @value.
	@(link_name = "gst_value_get_int_range_step")
	value_get_int_range_step :: proc(value: ^gobject.Value) -> c.int ---
	// Gets the contents of @value.
	@(link_name = "gst_value_get_structure")
	value_get_structure :: proc(value: ^gobject.Value) -> ^Structure ---
	// Compute a hash value of @value.
	// #GValue considered as equals by gst_value_compare() will have the same hash value.
	@(link_name = "gst_value_hash")
	value_hash_c :: proc(value: ^gobject.Value, res: ^c.uint) -> b32 ---
	// Initialises the target value to be of the same type as source and then copies
	// the contents from source to target.
	@(link_name = "gst_value_init_and_copy")
	value_init_and_copy_c :: proc(dest: ^gobject.Value, src: ^gobject.Value) ---
	// Calculates the intersection of two values.  If the values have
	// a non-empty intersection, the value representing the intersection
	// is placed in @dest, unless %NULL.  If the intersection is non-empty,
	// @dest is not modified.
	@(link_name = "gst_value_intersect")
	value_intersect_c :: proc(dest: ^gobject.Value, value1: ^gobject.Value, value2: ^gobject.Value) -> b32 ---
	// Tests if the given GValue, if available in a GstStructure (or any other
	// container) contains a "fixed" (which means: one value) or an "unfixed"
	// (which means: multiple possible values, such as data lists or data
	// ranges) value.
	@(link_name = "gst_value_is_fixed")
	value_is_fixed :: proc(value: ^gobject.Value) -> b32 ---
	// Check that @value1 is a subset of @value2. If @value1 and @value2 is are
	// fixed value, value1 must be a subset of value2 and not equal to @value2 to
	// be a subset of @value2.
	@(link_name = "gst_value_is_subset")
	value_is_subset :: proc(value1: ^gobject.Value, value2: ^gobject.Value) -> b32 ---
	// Registers functions to perform calculations on #GValue items of a given
	// type. Each type can only be added once.
	@(link_name = "gst_value_register")
	value_register :: proc(table: ^ValueTable) ---
	// tries to transform the given @value into a string representation that allows
	// getting back this string later on using gst_value_deserialize().
	//
	// Free-function: g_free
	// return transfer: full, nullable: true
	@(link_name = "gst_value_serialize")
	value_serialize :: proc(value: ^gobject.Value) -> cstring ---
	// Sets @value to the bitmask specified by @bitmask.
	@(link_name = "gst_value_set_bitmask")
	value_set_bitmask :: proc(value: ^gobject.Value, bitmask: u64) ---
	// Sets the contents of @value to @caps. A reference to the
	// provided @caps will be taken by the @value.
	@(link_name = "gst_value_set_caps")
	value_set_caps :: proc(value: ^gobject.Value, caps: ^Caps) ---
	// Sets the contents of @value to @features.
	@(link_name = "gst_value_set_caps_features")
	value_set_caps_features :: proc(value: ^gobject.Value, features: ^CapsFeatures) ---
	// Sets @value to the range specified by @start and @end.
	@(link_name = "gst_value_set_double_range")
	value_set_double_range :: proc(value: ^gobject.Value, start: c.double, end: c.double) ---
	// Sets @value to the flags and mask values provided in @flags and @mask.
	// The @flags value indicates the values of flags, the @mask represents
	// which bits in the flag value have been set, and which are "don't care"
	@(link_name = "gst_value_set_flagset")
	value_set_flagset :: proc(value: ^gobject.Value, flags: c.uint, mask: c.uint) ---
	// Sets @value to the fraction specified by @numerator over @denominator.
	// The fraction gets reduced to the smallest numerator and denominator,
	// and if necessary the sign is moved to the numerator.
	@(link_name = "gst_value_set_fraction")
	value_set_fraction :: proc(value: ^gobject.Value, numerator: c.int, denominator: c.int) ---
	// Sets @value to the range specified by @start and @end.
	@(link_name = "gst_value_set_fraction_range")
	value_set_fraction_range :: proc(value: ^gobject.Value, start: ^gobject.Value, end: ^gobject.Value) ---
	// Sets @value to the range specified by @numerator_start/@denominator_start
	// and @numerator_end/@denominator_end.
	@(link_name = "gst_value_set_fraction_range_full")
	value_set_fraction_range_full :: proc(value: ^gobject.Value, numerator_start: c.int, denominator_start: c.int, numerator_end: c.int, denominator_end: c.int) ---
	// Sets @value to the range specified by @start and @end.
	@(link_name = "gst_value_set_int64_range")
	value_set_int64_range :: proc(value: ^gobject.Value, start: i64, end: i64) ---
	// Sets @value to the range specified by @start, @end and @step.
	@(link_name = "gst_value_set_int64_range_step")
	value_set_int64_range_step :: proc(value: ^gobject.Value, start: i64, end: i64, step: i64) ---
	// Sets @value to the range specified by @start and @end.
	@(link_name = "gst_value_set_int_range")
	value_set_int_range :: proc(value: ^gobject.Value, start: c.int, end: c.int) ---
	// Sets @value to the range specified by @start, @end and @step.
	@(link_name = "gst_value_set_int_range_step")
	value_set_int_range_step :: proc(value: ^gobject.Value, start: c.int, end: c.int, step: c.int) ---
	// Sets the contents of @value to @structure.
	@(link_name = "gst_value_set_structure")
	value_set_structure :: proc(value: ^gobject.Value, structure: ^Structure) ---
	// Subtracts @subtrahend from @minuend and stores the result in @dest.
	// Note that this means subtraction as in sets, not as in mathematics.
	@(link_name = "gst_value_subtract")
	value_subtract_c :: proc(dest: ^gobject.Value, minuend: ^gobject.Value, subtrahend: ^gobject.Value) -> b32 ---
	// Creates a GValue corresponding to the union of @value1 and @value2.
	@(link_name = "gst_value_union")
	value_union_c :: proc(dest: ^gobject.Value, value1: ^gobject.Value, value2: ^gobject.Value) -> b32 ---
	// Gets the version number of the GStreamer library.
	@(link_name = "gst_version")
	version_c :: proc(major: ^c.uint, minor: ^c.uint, micro: ^c.uint, nano: ^c.uint) ---
	// This function returns a string that is useful for describing this version
	// of GStreamer to the outside world: user agent strings, logging, ...
	// return transfer: full, nullable: false
	@(link_name = "gst_version_string")
	version_string :: proc() -> cstring ---
	@(link_name = "gst_buffering_mode_get_type")
	buffering_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_bus_sync_reply_get_type")
	bus_sync_reply_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_caps_intersect_mode_get_type")
	caps_intersect_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_clock_entry_type_get_type")
	clock_entry_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_clock_return_get_type")
	clock_return_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_clock_type_get_type")
	clock_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_core_error_get_type")
	core_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_debug_color_mode_get_type")
	debug_color_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_debug_level_get_type")
	debug_level_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_event_type_get_type")
	event_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_flow_return_get_type")
	flow_return_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_format_get_type")
	format_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_iterator_item_get_type")
	iterator_item_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_iterator_result_get_type")
	iterator_result_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_library_error_get_type")
	library_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_pad_direction_get_type")
	pad_direction_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_pad_link_return_get_type")
	pad_link_return_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_pad_mode_get_type")
	pad_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_pad_presence_get_type")
	pad_presence_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_pad_probe_return_get_type")
	pad_probe_return_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_parse_error_get_type")
	parse_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_plugin_error_get_type")
	plugin_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_progress_type_get_type")
	progress_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_promise_result_get_type")
	promise_result_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_qos_type_get_type")
	qos_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_query_type_get_type")
	query_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_rank_get_type")
	rank_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_resource_error_get_type")
	resource_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_search_mode_get_type")
	search_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_seek_type_get_type")
	seek_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_state_get_type")
	state_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_state_change_get_type")
	state_change_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_state_change_return_get_type")
	state_change_return_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_stream_error_get_type")
	stream_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_stream_status_type_get_type")
	stream_status_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_structure_change_type_get_type")
	structure_change_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_tag_flag_get_type")
	tag_flag_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_tag_merge_mode_get_type")
	tag_merge_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_tag_scope_get_type")
	tag_scope_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_task_state_get_type")
	task_state_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_toc_entry_type_get_type")
	toc_entry_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_toc_loop_type_get_type")
	toc_loop_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_toc_scope_get_type")
	toc_scope_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_tracer_value_scope_get_type")
	tracer_value_scope_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_type_find_probability_get_type")
	type_find_probability_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_uri_error_get_type")
	uri_error_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_uri_type_get_type")
	uri_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_allocator_flags_get_type")
	allocator_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_bin_flags_get_type")
	bin_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_buffer_copy_flags_get_type")
	buffer_copy_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_buffer_flags_get_type")
	buffer_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_buffer_pool_acquire_flags_get_type")
	buffer_pool_acquire_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_bus_flags_get_type")
	bus_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_caps_flags_get_type")
	caps_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_clock_flags_get_type")
	clock_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_debug_color_flags_get_type")
	debug_color_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_debug_graph_details_get_type")
	debug_graph_details_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_element_flags_get_type")
	element_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_event_type_flags_get_type")
	event_type_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_gap_flags_get_type")
	gap_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_lock_flags_get_type")
	lock_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_log_context_flags_get_type")
	log_context_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_log_context_hash_flags_get_type")
	log_context_hash_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_map_flags_get_type")
	map_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_memory_flags_get_type")
	memory_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_message_type_get_type")
	message_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_meta_flags_get_type")
	meta_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_mini_object_flags_get_type")
	mini_object_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_object_flags_get_type")
	object_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_pad_flags_get_type")
	pad_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_pad_link_check_get_type")
	pad_link_check_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_pad_probe_type_get_type")
	pad_probe_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_pad_template_flags_get_type")
	pad_template_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_parse_flags_get_type")
	parse_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_pipeline_flags_get_type")
	pipeline_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_plugin_api_flags_get_type")
	plugin_api_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_plugin_dependency_flags_get_type")
	plugin_dependency_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_plugin_flags_get_type")
	plugin_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_query_type_flags_get_type")
	query_type_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_scheduling_flags_get_type")
	scheduling_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_seek_flags_get_type")
	seek_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_segment_flags_get_type")
	segment_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_serialize_flags_get_type")
	serialize_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_stack_trace_flags_get_type")
	stack_trace_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_stream_flags_get_type")
	stream_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_stream_type_get_type")
	stream_type_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_tracer_value_flags_get_type")
	tracer_value_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_allocation_params_get_type")
	allocation_params_get_type :: proc() -> c.size_t ---
	// Create a new #GstAllocationParams on the heap.  This function is for
	// use in GStreamer language bindings.  In your own code, you can just
	// declare a #GstAllocationParams on the stack or in a struct, and
	// call gst_allocation_params_init() to initialize it.
	//
	// You do not need to call gst_allocation_params_init() on the instance
	// returned by this function.
	// return transfer: full, nullable: false
	@(link_name = "gst_allocation_params_new")
	allocation_params_new :: proc() -> ^AllocationParams ---
	// Create a copy of @params.
	// return transfer: full, nullable: true
	@(link_name = "gst_allocation_params_copy")
	allocation_params_copy :: proc(params: ^AllocationParams) -> ^AllocationParams ---
	// Free @params
	@(link_name = "gst_allocation_params_free")
	allocation_params_free :: proc(params: ^AllocationParams) ---
	// Initialize @params to its default values
	@(link_name = "gst_allocation_params_init")
	allocation_params_init :: proc(params: ^AllocationParams) ---
	@(link_name = "gst_atomic_queue_get_type")
	atomic_queue_get_type :: proc() -> c.size_t ---
	// Create a new atomic queue instance. @initial_size will be rounded up to the
	// nearest power of 2 and used as the initial size of the queue.
	// return transfer: full, nullable: false
	@(link_name = "gst_atomic_queue_new")
	atomic_queue_new :: proc(initial_size: c.uint) -> ^AtomicQueue ---
	// Get the amount of items in the queue.
	@(link_name = "gst_atomic_queue_length")
	atomic_queue_length :: proc(queue: ^AtomicQueue) -> c.uint ---
	// Peek the head element of the queue without removing it from the queue.
	// return transfer: none, nullable: true
	@(link_name = "gst_atomic_queue_peek")
	atomic_queue_peek :: proc(queue: ^AtomicQueue) -> rawptr ---
	// Get the head element of the queue.
	// return transfer: full, nullable: true
	@(link_name = "gst_atomic_queue_pop")
	atomic_queue_pop :: proc(queue: ^AtomicQueue) -> rawptr ---
	// Append @data to the tail of the queue.
	@(link_name = "gst_atomic_queue_push")
	atomic_queue_push :: proc(queue: ^AtomicQueue, data: rawptr) ---
	// Increase the refcount of @queue.
	@(link_name = "gst_atomic_queue_ref")
	atomic_queue_ref :: proc(queue: ^AtomicQueue) ---
	// Unref @queue and free the memory when the refcount reaches 0.
	@(link_name = "gst_atomic_queue_unref")
	atomic_queue_unref :: proc(queue: ^AtomicQueue) ---
	@(link_name = "gst_buffer_get_type")
	buffer_get_type :: proc() -> c.size_t ---
	// Creates a newly allocated buffer without any data.
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_new")
	buffer_new :: proc() -> ^Buffer ---
	// Tries to create a newly allocated buffer with data of the given size and
	// extra parameters from @allocator. If the requested amount of memory can't be
	// allocated, %NULL will be returned. The allocated buffer memory is not cleared.
	//
	// When @allocator is %NULL, the default memory allocator will be used.
	//
	// Note that when @size == 0, the buffer will not have memory associated with it.
	// return transfer: full, nullable: true
	@(link_name = "gst_buffer_new_allocate")
	buffer_new_allocate :: proc(allocator: ^Allocator, size: c.size_t, params: ^AllocationParams) -> ^Buffer ---
	// Creates a new buffer of size @size and fills it with a copy of @data.
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_new_memdup")
	buffer_new_memdup_c :: proc(data: [^]u8, size: c.size_t) -> ^Buffer ---
	// Creates a new buffer that wraps the given @data. The memory will be freed
	// with g_free() and will be marked writable.
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_new_wrapped")
	buffer_new_wrapped_c :: proc(data: [^]u8, size: c.size_t) -> ^Buffer ---
	// Creates a new #GstBuffer that wraps the given @bytes. The data inside
	// @bytes cannot be %NULL and the resulting buffer will be marked as read only.
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_new_wrapped_bytes")
	buffer_new_wrapped_bytes :: proc(bytes: ^glib.Bytes) -> ^Buffer ---
	// Allocates a new buffer that wraps the given memory. @data must point to
	// @maxsize of memory, the wrapped buffer will have the region from @offset and
	// @size visible.
	//
	// When the buffer is destroyed, @notify will be called with @user_data.
	//
	// The prefix/padding must be filled with 0 if @flags contains
	// #GST_MEMORY_FLAG_ZERO_PREFIXED and #GST_MEMORY_FLAG_ZERO_PADDED respectively.
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_new_wrapped_full")
	buffer_new_wrapped_full_c :: proc(flags: MemoryFlags, data: [^]u8, maxsize: c.size_t, offset: c.size_t, size: c.size_t, user_data: rawptr, notify: glib.DestroyNotify) -> ^Buffer ---
	// Creates and adds a #GstCustomMeta for the desired @name. @name must have
	// been successfully registered with gst_meta_register_custom().
	// return transfer: none, nullable: true
	@(link_name = "gst_buffer_add_custom_meta")
	buffer_add_custom_meta :: proc(buffer: ^Buffer, name: cstring) -> ^CustomMeta ---
	// Adds metadata for @info to @buffer using the parameters in @params.
	// return transfer: none, nullable: true
	@(link_name = "gst_buffer_add_meta")
	buffer_add_meta :: proc(buffer: ^Buffer, info: ^MetaInfo, params: rawptr) -> ^Meta ---
	// Adds a #GstParentBufferMeta to @buffer that holds a reference on
	// @ref until the buffer is freed.
	// return transfer: none, nullable: true
	@(link_name = "gst_buffer_add_parent_buffer_meta")
	buffer_add_parent_buffer_meta :: proc(buffer: ^Buffer, ref: ^Buffer) -> ^ParentBufferMeta ---
	// Attaches protection metadata to a #GstBuffer.
	@(link_name = "gst_buffer_add_protection_meta")
	buffer_add_protection_meta :: proc(buffer: ^Buffer, info: ^Structure) -> ^ProtectionMeta ---
	// Adds a #GstReferenceTimestampMeta to @buffer that holds a @timestamp and
	// optionally @duration based on a specific timestamp @reference. See the
	// documentation of #GstReferenceTimestampMeta for details.
	// return transfer: none, nullable: true
	@(link_name = "gst_buffer_add_reference_timestamp_meta")
	buffer_add_reference_timestamp_meta :: proc(buffer: ^Buffer, reference: ^Caps, timestamp: ClockTime, duration: ClockTime) -> ^ReferenceTimestampMeta ---
	// Appends all the memory from @buf2 to @buf1. The result buffer will contain a
	// concatenation of the memory of @buf1 and @buf2.
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_append")
	buffer_append :: proc(buf1: ^Buffer, buf2: ^Buffer) -> ^Buffer ---
	// Appends the memory block @mem to @buffer. This function takes
	// ownership of @mem and thus doesn't increase its refcount.
	//
	// This function is identical to gst_buffer_insert_memory() with an index of -1.
	// See gst_buffer_insert_memory() for more details.
	@(link_name = "gst_buffer_append_memory")
	buffer_append_memory :: proc(buffer: ^Buffer, mem: ^Memory) ---
	// Appends @size bytes at @offset from @buf2 to @buf1. The result buffer will
	// contain a concatenation of the memory of @buf1 and the requested region of
	// @buf2.
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_append_region")
	buffer_append_region :: proc(buf1: ^Buffer, buf2: ^Buffer, offset: c.ssize_t, size: c.ssize_t) -> ^Buffer ---
	// Creates a copy of the given buffer. This will make a newly allocated
	// copy of the data the source buffer contains.
	// return transfer: full, nullable: true
	@(link_name = "gst_buffer_copy_deep")
	buffer_copy_deep :: proc(buf: ^Buffer) -> ^Buffer ---
	// Copies the information from @src into @dest.
	//
	// If @dest already contains memory and @flags contains GST_BUFFER_COPY_MEMORY,
	// the memory from @src will be appended to @dest.
	//
	// @flags indicate which fields will be copied.
	@(link_name = "gst_buffer_copy_into")
	buffer_copy_into :: proc(dest: ^Buffer, src: ^Buffer, flags: BufferCopyFlags, offset: c.size_t, size: c.size_t) -> b32 ---
	// Creates a sub-buffer from @parent at @offset and @size.
	// This sub-buffer uses the actual memory space of the parent buffer.
	// This function will copy the offset and timestamp fields when the
	// offset is 0. If not, they will be set to #GST_CLOCK_TIME_NONE and
	// #GST_BUFFER_OFFSET_NONE.
	// If @offset equals 0 and @size equals the total size of @buffer, the
	// duration and offset end fields are also copied. If not they will be set
	// to #GST_CLOCK_TIME_NONE and #GST_BUFFER_OFFSET_NONE.
	// return transfer: full, nullable: true
	@(link_name = "gst_buffer_copy_region")
	buffer_copy_region :: proc(parent: ^Buffer, flags: BufferCopyFlags, offset: c.size_t, size: c.size_t) -> ^Buffer ---
	// Copies @size bytes starting from @offset in @buffer to @dest.
	@(link_name = "gst_buffer_extract")
	buffer_extract :: proc(buffer: ^Buffer, offset: c.size_t, dest: ^[^]u8, size: c.size_t) -> c.size_t ---
	// Extracts a copy of at most @size bytes the data at @offset into
	// newly-allocated memory. @dest must be freed using g_free() when done.
	@(link_name = "gst_buffer_extract_dup")
	buffer_extract_dup :: proc(buffer: ^Buffer, offset: c.size_t, size: c.size_t, dest: [^]u8, dest_size: ^c.size_t) ---
	// Copies @size bytes from @src to @buffer at @offset.
	@(link_name = "gst_buffer_fill")
	buffer_fill_c :: proc(buffer: ^Buffer, offset: c.size_t, src: [^]u8, size: c.size_t) -> c.size_t ---
	// Finds the memory blocks that span @size bytes starting from @offset
	// in @buffer.
	//
	// When this function returns %TRUE, @idx will contain the index of the first
	// memory block where the byte for @offset can be found and @length contains the
	// number of memory blocks containing the @size remaining bytes. @skip contains
	// the number of bytes to skip in the memory block at @idx to get to the byte
	// for @offset.
	//
	// @size can be -1 to get all the memory blocks after @idx.
	@(link_name = "gst_buffer_find_memory")
	buffer_find_memory_c :: proc(buffer: ^Buffer, offset: c.size_t, size: c.size_t, idx: ^c.uint, length: ^c.uint, skip: ^c.size_t) -> b32 ---
	// Calls @func with @user_data for each meta in @buffer.
	//
	// @func can modify the passed meta pointer or its contents. The return value
	// of @func defines if this function returns or if the remaining metadata items
	// in the buffer should be skipped.
	@(link_name = "gst_buffer_foreach_meta")
	buffer_foreach_meta :: proc(buffer: ^Buffer, func: BufferForeachMetaFunc, user_data: rawptr) -> b32 ---
	// Gets all the memory blocks in @buffer. The memory blocks will be merged
	// into one large #GstMemory.
	// return transfer: full, nullable: true
	@(link_name = "gst_buffer_get_all_memory")
	buffer_get_all_memory :: proc(buffer: ^Buffer) -> ^Memory ---
	// Finds the first #GstCustomMeta on @buffer for the desired @name.
	// return transfer: none, nullable: true
	@(link_name = "gst_buffer_get_custom_meta")
	buffer_get_custom_meta :: proc(buffer: ^Buffer, name: cstring) -> ^CustomMeta ---
	// Gets the #GstBufferFlags flags set on this buffer.
	@(link_name = "gst_buffer_get_flags")
	buffer_get_flags :: proc(buffer: ^Buffer) -> BufferFlags ---
	// Gets the memory block at index @idx in @buffer.
	// return transfer: full, nullable: true
	@(link_name = "gst_buffer_get_memory")
	buffer_get_memory :: proc(buffer: ^Buffer, idx: c.uint) -> ^Memory ---
	// Gets @length memory blocks in @buffer starting at @idx. The memory blocks will
	// be merged into one large #GstMemory.
	//
	// If @length is -1, all memory starting from @idx is merged.
	// return transfer: full, nullable: true
	@(link_name = "gst_buffer_get_memory_range")
	buffer_get_memory_range :: proc(buffer: ^Buffer, idx: c.uint, length: c.int) -> ^Memory ---
	// Gets the metadata for @api on buffer. When there is no such metadata, %NULL is
	// returned. If multiple metadata with the given @api are attached to this
	// buffer only the first one is returned.  To handle multiple metadata with a
	// given API use gst_buffer_iterate_meta() or gst_buffer_foreach_meta() instead
	// and check the `meta->info.api` member for the API type.
	// return transfer: none, nullable: true
	@(link_name = "gst_buffer_get_meta")
	buffer_get_meta :: proc(buffer: ^Buffer, api: c.size_t) -> ^Meta ---
	@(link_name = "gst_buffer_get_n_meta")
	buffer_get_n_meta :: proc(buffer: ^Buffer, api_type: c.size_t) -> c.uint ---
	// Finds the first #GstReferenceTimestampMeta on @buffer that conforms to
	// @reference. Conformance is tested by checking if the meta's reference is a
	// subset of @reference.
	//
	// Buffers can contain multiple #GstReferenceTimestampMeta metadata items.
	// return transfer: none, nullable: true
	@(link_name = "gst_buffer_get_reference_timestamp_meta")
	buffer_get_reference_timestamp_meta :: proc(buffer: ^Buffer, reference: ^Caps) -> ^ReferenceTimestampMeta ---
	// Gets the total size of the memory blocks in @buffer.
	@(link_name = "gst_buffer_get_size")
	buffer_get_size :: proc(buffer: ^Buffer) -> c.size_t ---
	// Gets the total size of the memory blocks in @buffer.
	//
	// When not %NULL, @offset will contain the offset of the data in the
	// first memory block in @buffer and @maxsize will contain the sum of
	// the size and @offset and the amount of extra padding on the last
	// memory block.  @offset and @maxsize can be used to resize the
	// buffer memory blocks with gst_buffer_resize().
	@(link_name = "gst_buffer_get_sizes")
	buffer_get_sizes_c :: proc(buffer: ^Buffer, offset: ^c.size_t, maxsize: ^c.size_t) -> c.size_t ---
	// Gets the total size of @length memory blocks stating from @idx in @buffer.
	//
	// When not %NULL, @offset will contain the offset of the data in the
	// memory block in @buffer at @idx and @maxsize will contain the sum of the size
	// and @offset and the amount of extra padding on the memory block at @idx +
	// @length -1.
	// @offset and @maxsize can be used to resize the buffer memory blocks with
	// gst_buffer_resize_range().
	@(link_name = "gst_buffer_get_sizes_range")
	buffer_get_sizes_range_c :: proc(buffer: ^Buffer, idx: c.uint, length: c.int, offset: ^c.size_t, maxsize: ^c.size_t) -> c.size_t ---
	// Gives the status of a specific flag on a buffer.
	@(link_name = "gst_buffer_has_flags")
	buffer_has_flags :: proc(buffer: ^Buffer, flags: BufferFlags) -> b32 ---
	// Inserts the memory block @mem into @buffer at @idx. This function takes ownership
	// of @mem and thus doesn't increase its refcount.
	//
	// Only gst_buffer_get_max_memory() can be added to a buffer. If more memory is
	// added, existing memory blocks will automatically be merged to make room for
	// the new memory.
	@(link_name = "gst_buffer_insert_memory")
	buffer_insert_memory :: proc(buffer: ^Buffer, idx: c.int, mem: ^Memory) ---
	// Checks if all memory blocks in @buffer are writable.
	//
	// Note that this function does not check if @buffer is writable, use
	// gst_buffer_is_writable() to check that if needed.
	@(link_name = "gst_buffer_is_all_memory_writable")
	buffer_is_all_memory_writable :: proc(buffer: ^Buffer) -> b32 ---
	// Checks if @length memory blocks in @buffer starting from @idx are writable.
	//
	// @length can be -1 to check all the memory blocks after @idx.
	//
	// Note that this function does not check if @buffer is writable, use
	// gst_buffer_is_writable() to check that if needed.
	@(link_name = "gst_buffer_is_memory_range_writable")
	buffer_is_memory_range_writable :: proc(buffer: ^Buffer, idx: c.uint, length: c.int) -> b32 ---
	// Fills @info with the #GstMapInfo of all merged memory blocks in @buffer.
	//
	// @flags describe the desired access of the memory. When @flags is
	// #GST_MAP_WRITE, @buffer should be writable (as returned from
	// gst_buffer_is_writable()).
	//
	// When @buffer is writable but the memory isn't, a writable copy will
	// automatically be created and returned. The readonly copy of the
	// buffer memory will then also be replaced with this writable copy.
	//
	// The memory in @info should be unmapped with gst_buffer_unmap() after
	// usage.
	@(link_name = "gst_buffer_map")
	buffer_map_c :: proc(buffer: ^Buffer, info: ^MapInfo, flags: MapFlags) -> b32 ---
	// Fills @info with the #GstMapInfo of @length merged memory blocks
	// starting at @idx in @buffer. When @length is -1, all memory blocks starting
	// from @idx are merged and mapped.
	//
	// @flags describe the desired access of the memory. When @flags is
	// #GST_MAP_WRITE, @buffer should be writable (as returned from
	// gst_buffer_is_writable()).
	//
	// When @buffer is writable but the memory isn't, a writable copy will
	// automatically be created and returned. The readonly copy of the buffer memory
	// will then also be replaced with this writable copy.
	//
	// The memory in @info should be unmapped with gst_buffer_unmap() after usage.
	@(link_name = "gst_buffer_map_range")
	buffer_map_range_c :: proc(buffer: ^Buffer, idx: c.uint, length: c.int, info: ^MapInfo, flags: MapFlags) -> b32 ---
	// Compares @size bytes starting from @offset in @buffer with the memory in @mem.
	@(link_name = "gst_buffer_memcmp")
	buffer_memcmp_c :: proc(buffer: ^Buffer, offset: c.size_t, mem: [^]u8, size: c.size_t) -> c.int ---
	// Fills @buf with @size bytes with @val starting from @offset.
	@(link_name = "gst_buffer_memset")
	buffer_memset :: proc(buffer: ^Buffer, offset: c.size_t, val: u8, size: c.size_t) -> c.size_t ---
	// Gets the amount of memory blocks that this buffer has. This amount is never
	// larger than what gst_buffer_get_max_memory() returns.
	@(link_name = "gst_buffer_n_memory")
	buffer_n_memory :: proc(buffer: ^Buffer) -> c.uint ---
	// Gets the memory block at @idx in @buffer. The memory block stays valid until
	// the memory block in @buffer is removed, replaced or merged, typically with
	// any call that modifies the memory in @buffer.
	// return transfer: none, nullable: true
	@(link_name = "gst_buffer_peek_memory")
	buffer_peek_memory :: proc(buffer: ^Buffer, idx: c.uint) -> ^Memory ---
	// Prepends the memory block @mem to @buffer. This function takes
	// ownership of @mem and thus doesn't increase its refcount.
	//
	// This function is identical to gst_buffer_insert_memory() with an index of 0.
	// See gst_buffer_insert_memory() for more details.
	@(link_name = "gst_buffer_prepend_memory")
	buffer_prepend_memory :: proc(buffer: ^Buffer, mem: ^Memory) ---
	// Removes all the memory blocks in @buffer.
	@(link_name = "gst_buffer_remove_all_memory")
	buffer_remove_all_memory :: proc(buffer: ^Buffer) ---
	// Removes the memory block in @b at index @i.
	@(link_name = "gst_buffer_remove_memory")
	buffer_remove_memory :: proc(buffer: ^Buffer, idx: c.uint) ---
	// Removes @length memory blocks in @buffer starting from @idx.
	//
	// @length can be -1, in which case all memory starting from @idx is removed.
	@(link_name = "gst_buffer_remove_memory_range")
	buffer_remove_memory_range :: proc(buffer: ^Buffer, idx: c.uint, length: c.int) ---
	// Removes the metadata for @meta on @buffer.
	@(link_name = "gst_buffer_remove_meta")
	buffer_remove_meta :: proc(buffer: ^Buffer, meta: ^Meta) -> b32 ---
	// Replaces all memory in @buffer with @mem.
	@(link_name = "gst_buffer_replace_all_memory")
	buffer_replace_all_memory :: proc(buffer: ^Buffer, mem: ^Memory) ---
	// Replaces the memory block at index @idx in @buffer with @mem.
	@(link_name = "gst_buffer_replace_memory")
	buffer_replace_memory :: proc(buffer: ^Buffer, idx: c.uint, mem: ^Memory) ---
	// Replaces @length memory blocks in @buffer starting at @idx with @mem.
	//
	// If @length is -1, all memory starting from @idx will be removed and
	// replaced with @mem.
	//
	// @buffer should be writable.
	@(link_name = "gst_buffer_replace_memory_range")
	buffer_replace_memory_range :: proc(buffer: ^Buffer, idx: c.uint, length: c.int, mem: ^Memory) ---
	// Sets the offset and total size of the memory blocks in @buffer.
	@(link_name = "gst_buffer_resize")
	buffer_resize :: proc(buffer: ^Buffer, offset: c.ssize_t, size: c.ssize_t) ---
	// Sets the total size of the @length memory blocks starting at @idx in
	// @buffer
	@(link_name = "gst_buffer_resize_range")
	buffer_resize_range :: proc(buffer: ^Buffer, idx: c.uint, length: c.int, offset: c.ssize_t, size: c.ssize_t) -> b32 ---
	// Sets one or more buffer flags on a buffer.
	@(link_name = "gst_buffer_set_flags")
	buffer_set_flags :: proc(buffer: ^Buffer, flags: BufferFlags) -> b32 ---
	// Sets the total size of the memory blocks in @buffer.
	@(link_name = "gst_buffer_set_size")
	buffer_set_size :: proc(buffer: ^Buffer, size: c.ssize_t) ---
	// Releases the memory previously mapped with gst_buffer_map().
	@(link_name = "gst_buffer_unmap")
	buffer_unmap :: proc(buffer: ^Buffer, info: ^MapInfo) ---
	// Clears one or more buffer flags.
	@(link_name = "gst_buffer_unset_flags")
	buffer_unset_flags :: proc(buffer: ^Buffer, flags: BufferFlags) -> b32 ---
	@(link_name = "gst_buffer_list_get_type")
	buffer_list_get_type :: proc() -> c.size_t ---
	// Creates a new, empty #GstBufferList.
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_list_new")
	buffer_list_new :: proc() -> ^BufferList ---
	// Creates a new, empty #GstBufferList. The list will have @size space
	// preallocated so that memory reallocations can be avoided.
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_list_new_sized")
	buffer_list_new_sized :: proc(size: c.uint) -> ^BufferList ---
	// Calculates the size of the data contained in @list by adding the
	// size of all buffers.
	@(link_name = "gst_buffer_list_calculate_size")
	buffer_list_calculate_size :: proc(list: ^BufferList) -> c.size_t ---
	// Creates a copy of the given buffer list. This will make a newly allocated
	// copy of the buffers that the source buffer list contains.
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_list_copy_deep")
	buffer_list_copy_deep :: proc(list: ^BufferList) -> ^BufferList ---
	// Calls @func with @data for each buffer in @list.
	//
	// @func can modify the passed buffer pointer or its contents. The return value
	// of @func defines if this function returns or if the remaining buffers in
	// the list should be skipped.
	@(link_name = "gst_buffer_list_foreach")
	buffer_list_foreach :: proc(list: ^BufferList, func: BufferListFunc, user_data: rawptr) -> b32 ---
	// Gets the buffer at @idx.
	//
	// You must make sure that @idx does not exceed the number of
	// buffers available.
	@(link_name = "gst_buffer_list_get")
	buffer_list_get :: proc(list: ^BufferList, idx: c.uint) -> ^Buffer ---
	// Gets the buffer at @idx, ensuring it is a writable buffer.
	//
	// You must make sure that @idx does not exceed the number of
	// buffers available.
	@(link_name = "gst_buffer_list_get_writable")
	buffer_list_get_writable :: proc(list: ^BufferList, idx: c.uint) -> ^Buffer ---
	// Inserts @buffer at @idx in @list. Other buffers are moved to make room for
	// this new buffer.
	//
	// A -1 value for @idx will append the buffer at the end.
	@(link_name = "gst_buffer_list_insert")
	buffer_list_insert :: proc(list: ^BufferList, idx: c.int, buffer: ^Buffer) ---
	// Tests if you can safely modify @list. It is only safe to modify buffer list when
	// there is only one owner of the buffer list - ie, the object is writable.
	@(link_name = "gst_buffer_list_is_writable")
	buffer_list_is_writable :: proc(list: ^BufferList) -> b32 ---
	// Returns the number of buffers in @list.
	@(link_name = "gst_buffer_list_length")
	buffer_list_length :: proc(list: ^BufferList) -> c.uint ---
	// Returns a writable copy of @list.
	//
	// If there is only one reference count on @list, the caller must be the owner,
	// and so this function will return the buffer list object unchanged. If on the other
	// hand there is more than one reference on the object, a new buffer list object will
	// be returned. The caller's reference on @list will be removed, and instead the
	// caller will own a reference to the returned object.
	//
	// In short, this function unrefs the buffer_list in the argument and refs the buffer list
	// that it returns. Don't access the argument after calling this function. See
	// also: gst_buffer_list_ref().
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_list_make_writable")
	buffer_list_make_writable :: proc(list: ^BufferList) -> ^BufferList ---
	// Removes @length buffers starting from @idx in @list. The following buffers
	// are moved to close the gap.
	@(link_name = "gst_buffer_list_remove")
	buffer_list_remove :: proc(list: ^BufferList, idx: c.uint, length: c.uint) ---
	@(link_name = "gst_caps_get_type")
	caps_get_type :: proc() -> c.size_t ---
	// Creates a new #GstCaps that indicates that it is compatible with
	// any media format.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_new_any")
	caps_new_any :: proc() -> ^Caps ---
	// Creates a new #GstCaps that is empty.  That is, the returned
	// #GstCaps contains no media formats.
	// The #GstCaps is guaranteed to be writable.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_new_empty")
	caps_new_empty :: proc() -> ^Caps ---
	// Creates a new #GstCaps that contains one #GstStructure with name
	// @media_type.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_new_empty_simple")
	caps_new_empty_simple :: proc(media_type: cstring) -> ^Caps ---
	// Creates a new #GstCaps that contains one #GstStructure with name
	// @media_type.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_new_id_str_empty_simple")
	caps_new_id_str_empty_simple :: proc(media_type: ^IdStr) -> ^Caps ---
	// Creates a new #GstCaps that contains one #GstStructure with name
	// @media_type.
	//
	// @media_type needs to be valid for the remaining lifetime of the process, e.g.
	// has to be a static string.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_new_static_str_empty_simple")
	caps_new_static_str_empty_simple :: proc(media_type: cstring) -> ^Caps ---
	// Appends the structures contained in @caps2 to @caps1. The structures in
	// @caps2 are not copied -- they are transferred to @caps1, and then @caps2 is
	// freed. If either caps is ANY, the resulting caps will be ANY.
	@(link_name = "gst_caps_append")
	caps_append :: proc(caps1: ^Caps, caps2: ^Caps) ---
	// Appends @structure to @caps.  The structure is not copied; @caps
	// becomes the owner of @structure.
	@(link_name = "gst_caps_append_structure")
	caps_append_structure :: proc(caps: ^Caps, structure: ^Structure) ---
	// Appends @structure with @features to @caps.  The structure is not copied; @caps
	// becomes the owner of @structure.
	@(link_name = "gst_caps_append_structure_full")
	caps_append_structure_full :: proc(caps: ^Caps, structure: ^Structure, features: ^CapsFeatures) ---
	// Tries intersecting @caps1 and @caps2 and reports whether the result would not
	// be empty
	@(link_name = "gst_caps_can_intersect")
	caps_can_intersect :: proc(caps1: ^Caps, caps2: ^Caps) -> b32 ---
	// Creates a new #GstCaps as a copy of the old @caps. The new caps will have a
	// refcount of 1, owned by the caller. The structures are copied as well.
	//
	// Note that this function is the semantic equivalent of a gst_caps_ref()
	// followed by a gst_caps_make_writable(). If you only want to hold on to a
	// reference to the data, you should use gst_caps_ref().
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_copy")
	caps_copy :: proc(caps: ^Caps) -> ^Caps ---
	// Creates a new #GstCaps and appends a copy of the nth structure
	// contained in @caps.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_copy_nth")
	caps_copy_nth :: proc(caps: ^Caps, nth: c.uint) -> ^Caps ---
	// Calls the provided function once for each structure and caps feature in the
	// #GstCaps. In contrast to gst_caps_foreach(), the function may modify the
	// structure and features. In contrast to gst_caps_map_in_place(), the structure
	// and features are removed from the caps if %FALSE is returned from the
	// function. The caps must be mutable.
	@(link_name = "gst_caps_filter_and_map_in_place")
	caps_filter_and_map_in_place :: proc(caps: ^Caps, func: CapsFilterMapFunc, user_data: rawptr) ---
	// Modifies the given @caps into a representation with only fixed
	// values. First the caps will be truncated and then the first structure will be
	// fixated with gst_structure_fixate().
	//
	// This function takes ownership of @caps and will call gst_caps_make_writable()
	// on it so you must not use @caps afterwards unless you keep an additional
	// reference to it with gst_caps_ref().
	//
	// Note that it is not guaranteed that the returned caps have exactly one
	// structure. If @caps are empty caps then the returned caps will be
	// the empty too and contain no structure at all.
	//
	// Calling this function with ANY caps is not allowed.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_fixate")
	caps_fixate :: proc(caps: ^Caps) -> ^Caps ---
	// Calls the provided function once for each structure and caps feature in the
	// #GstCaps. The function must not modify the fields.
	// Also see gst_caps_map_in_place() and gst_caps_filter_and_map_in_place().
	@(link_name = "gst_caps_foreach")
	caps_foreach :: proc(caps: ^Caps, func: CapsForeachFunc, user_data: rawptr) -> b32 ---
	// Finds the features in @caps at @index, and returns it.
	//
	// WARNING: This function takes a `const GstCaps *`, but returns a
	// non-const `GstCapsFeatures *`.  This is for programming convenience --
	// the caller should be aware that features inside a constant
	// #GstCaps should not be modified. However, if you know the caps
	// are writable, either because you have just copied them or made
	// them writable with gst_caps_make_writable(), you may modify the
	// features returned in the usual way, e.g. with functions like
	// gst_caps_features_add().
	// return transfer: none, nullable: true
	@(link_name = "gst_caps_get_features")
	caps_get_features :: proc(caps: ^Caps, index: c.uint) -> ^CapsFeatures ---
	// Gets the number of structures contained in @caps.
	@(link_name = "gst_caps_get_size")
	caps_get_size :: proc(caps: ^Caps) -> c.uint ---
	// Finds the structure in @caps at @index, and returns it.
	//
	// WARNING: This function takes a `const GstCaps *`, but returns a
	// non-const `GstStructure *`.  This is for programming convenience --
	// the caller should be aware that structures inside a constant
	// #GstCaps should not be modified. However, if you know the caps
	// are writable, either because you have just copied them or made
	// them writable with gst_caps_make_writable(), you may modify the
	// structure returned in the usual way, e.g. with functions like
	// gst_structure_set().
	@(link_name = "gst_caps_get_structure")
	caps_get_structure :: proc(caps: ^Caps, index: c.uint) -> ^Structure ---
	// Sets the given @field on all structures of @caps to the given @value.
	// This is a convenience function for calling gst_structure_set_value() on
	// all structures of @caps.
	@(link_name = "gst_caps_id_str_set_value")
	caps_id_str_set_value :: proc(caps: ^Caps, field: ^IdStr, value: ^gobject.Value) ---
	// Creates a new #GstCaps that contains all the formats that are common
	// to both @caps1 and @caps2. Defaults to %GST_CAPS_INTERSECT_ZIG_ZAG mode.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_intersect")
	caps_intersect :: proc(caps1: ^Caps, caps2: ^Caps) -> ^Caps ---
	// Creates a new #GstCaps that contains all the formats that are common
	// to both @caps1 and @caps2, the order is defined by the #GstCapsIntersectMode
	// used.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_intersect_full")
	caps_intersect_full :: proc(caps1: ^Caps, caps2: ^Caps, mode: CapsIntersectMode) -> ^Caps ---
	// A given #GstCaps structure is always compatible with another if
	// every media format that is in the first is also contained in the
	// second.  That is, @caps1 is a subset of @caps2.
	@(link_name = "gst_caps_is_always_compatible")
	caps_is_always_compatible :: proc(caps1: ^Caps, caps2: ^Caps) -> b32 ---
	// Determines if @caps represents any media format.
	@(link_name = "gst_caps_is_any")
	caps_is_any :: proc(caps: ^Caps) -> b32 ---
	// Determines if @caps represents no media formats.
	@(link_name = "gst_caps_is_empty")
	caps_is_empty :: proc(caps: ^Caps) -> b32 ---
	// Checks if the given caps represent the same set of caps.
	@(link_name = "gst_caps_is_equal")
	caps_is_equal :: proc(caps1: ^Caps, caps2: ^Caps) -> b32 ---
	// Tests if two #GstCaps are equal.  This function only works on fixed
	// #GstCaps.
	@(link_name = "gst_caps_is_equal_fixed")
	caps_is_equal_fixed :: proc(caps1: ^Caps, caps2: ^Caps) -> b32 ---
	// Fixed #GstCaps describe exactly one format, that is, they have exactly
	// one structure, and each field in the structure describes a fixed type.
	// Examples of non-fixed types are GST_TYPE_INT_RANGE and GST_TYPE_LIST.
	@(link_name = "gst_caps_is_fixed")
	caps_is_fixed :: proc(caps: ^Caps) -> b32 ---
	// Checks if the given caps are exactly the same set of caps.
	@(link_name = "gst_caps_is_strictly_equal")
	caps_is_strictly_equal :: proc(caps1: ^Caps, caps2: ^Caps) -> b32 ---
	// Checks if all caps represented by @subset are also represented by @superset.
	@(link_name = "gst_caps_is_subset")
	caps_is_subset :: proc(subset: ^Caps, superset: ^Caps) -> b32 ---
	// Checks if @structure is a subset of @caps. See gst_caps_is_subset()
	// for more information.
	@(link_name = "gst_caps_is_subset_structure")
	caps_is_subset_structure :: proc(caps: ^Caps, structure: ^Structure) -> b32 ---
	// Checks if @structure is a subset of @caps. See gst_caps_is_subset()
	// for more information.
	@(link_name = "gst_caps_is_subset_structure_full")
	caps_is_subset_structure_full :: proc(caps: ^Caps, structure: ^Structure, features: ^CapsFeatures) -> b32 ---
	// Tests if you can safely modify @caps. It is only safe to modify caps when
	// there is only one owner of the caps - ie, the object is writable.
	@(link_name = "gst_caps_is_writable")
	caps_is_writable :: proc(caps: ^Caps) -> b32 ---
	// Returns a writable copy of @caps.
	//
	// If there is only one reference count on @caps, the caller must be the owner,
	// and so this function will return the caps object unchanged. If on the other
	// hand there is more than one reference on the object, a new caps object will
	// be returned. The caller's reference on @caps will be removed, and instead the
	// caller will own a reference to the returned object.
	//
	// In short, this function unrefs the caps in the argument and refs the caps
	// that it returns. Don't access the argument after calling this function. See
	// also: gst_caps_ref().
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_make_writable")
	caps_make_writable :: proc(caps: ^Caps) -> ^Caps ---
	// Calls the provided function once for each structure and caps feature in the
	// #GstCaps. In contrast to gst_caps_foreach(), the function may modify but not
	// delete the structures and features. The caps must be mutable.
	@(link_name = "gst_caps_map_in_place")
	caps_map_in_place :: proc(caps: ^Caps, func: CapsMapFunc, user_data: rawptr) -> b32 ---
	// Appends the structures contained in @caps2 to @caps1 if they are not yet
	// expressed by @caps1. The structures in @caps2 are not copied -- they are
	// transferred to a writable copy of @caps1, and then @caps2 is freed.
	// If either caps is ANY, the resulting caps will be ANY.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_merge")
	caps_merge :: proc(caps1: ^Caps, caps2: ^Caps) -> ^Caps ---
	// Appends @structure to @caps if it is not already expressed by @caps.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_merge_structure")
	caps_merge_structure :: proc(caps: ^Caps, structure: ^Structure) -> ^Caps ---
	// Appends @structure with @features to @caps if its not already expressed by @caps.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_merge_structure_full")
	caps_merge_structure_full :: proc(caps: ^Caps, structure: ^Structure, features: ^CapsFeatures) -> ^Caps ---
	// Returns a #GstCaps that represents the same set of formats as
	// @caps, but contains no lists.  Each list is expanded into separate
	// #GstStructure.
	//
	// This function takes ownership of @caps and will call gst_caps_make_writable()
	// on it so you must not use @caps afterwards unless you keep an additional
	// reference to it with gst_caps_ref().
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_normalize")
	caps_normalize :: proc(caps: ^Caps) -> ^Caps ---
	// Removes the structure with the given index from the list of structures
	// contained in @caps.
	@(link_name = "gst_caps_remove_structure")
	caps_remove_structure :: proc(caps: ^Caps, idx: c.uint) ---
	// Converts @caps to a string representation.  This string representation can be
	// converted back to a #GstCaps by gst_caps_from_string().
	//
	// This prints the caps in human readable form.
	//
	// This version of the caps serialization function introduces support for nested
	// structures and caps but the resulting strings won't be parsable with
	// GStreamer prior to 1.20 unless #GST_SERIALIZE_FLAG_BACKWARD_COMPAT is passed
	// as @flag.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_serialize")
	caps_serialize :: proc(caps: ^Caps, flags: SerializeFlags) -> cstring ---
	// Sets the @features for the structure at @index.
	@(link_name = "gst_caps_set_features")
	caps_set_features :: proc(caps: ^Caps, index: c.uint, features: ^CapsFeatures) ---
	// Sets the @features for all the structures of @caps.
	@(link_name = "gst_caps_set_features_simple")
	caps_set_features_simple :: proc(caps: ^Caps, features: ^CapsFeatures) ---
	// Sets the given @field on all structures of @caps to the given @value.
	// This is a convenience function for calling gst_structure_set_value() on
	// all structures of @caps.
	@(link_name = "gst_caps_set_value")
	caps_set_value :: proc(caps: ^Caps, field: cstring, value: ^gobject.Value) ---
	// Sets the given @field on all structures of @caps to the given @value.
	// This is a convenience function for calling gst_structure_set_value() on
	// all structures of @caps.
	//
	// @field needs to be valid for the remaining lifetime of the process, e.g.
	// has to be a static string.
	@(link_name = "gst_caps_set_value_static_str")
	caps_set_value_static_str :: proc(caps: ^Caps, field: cstring, value: ^gobject.Value) ---
	// Converts the given @caps into a representation that represents the
	// same set of formats, but in a simpler form.  Component structures that are
	// identical are merged.  Component structures that have values that can be
	// merged are also merged.
	//
	// This function takes ownership of @caps and will call gst_caps_make_writable()
	// on it if necessary, so you must not use @caps afterwards unless you keep an
	// additional reference to it with gst_caps_ref().
	//
	// This method does not preserve the original order of @caps.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_simplify")
	caps_simplify :: proc(caps: ^Caps) -> ^Caps ---
	// Retrieves the structure with the given index from the list of structures
	// contained in @caps. The caller becomes the owner of the returned structure.
	// return transfer: full, nullable: true
	@(link_name = "gst_caps_steal_structure")
	caps_steal_structure :: proc(caps: ^Caps, index: c.uint) -> ^Structure ---
	// Subtracts the @subtrahend from the @minuend.
	// > This function does not work reliably if optional properties for caps
	// > are included on one caps and omitted on the other.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_subtract")
	caps_subtract :: proc(minuend: ^Caps, subtrahend: ^Caps) -> ^Caps ---
	// Converts @caps to a string representation.  This string representation
	// can be converted back to a #GstCaps by gst_caps_from_string().
	//
	// For debugging purposes its easier to do something like this:
	//
	// ``` C
	// GST_LOG ("caps are %" GST_PTR_FORMAT, caps);
	// ```
	//
	// This prints the caps in human readable form.
	//
	// The implementation of serialization up to 1.20 would lead to unexpected results
	// when there were nested #GstCaps / #GstStructure deeper than one level.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_to_string")
	caps_to_string :: proc(caps: ^Caps) -> cstring ---
	// Discards all but the first structure from @caps. Useful when
	// fixating.
	//
	// This function takes ownership of @caps and will call gst_caps_make_writable()
	// on it if necessary, so you must not use @caps afterwards unless you keep an
	// additional reference to it with gst_caps_ref().
	//
	// Note that it is not guaranteed that the returned caps have exactly one
	// structure. If @caps is any or empty caps then the returned caps will be
	// the same and contain no structure at all.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_truncate")
	caps_truncate :: proc(caps: ^Caps) -> ^Caps ---
	@(link_name = "gst_caps_features_get_type")
	caps_features_get_type :: proc() -> c.size_t ---
	// Creates a new, ANY #GstCapsFeatures. This will be equal
	// to any other #GstCapsFeatures but caps with these are
	// unfixed.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_features_new_any")
	caps_features_new_any :: proc() -> ^CapsFeatures ---
	// Creates a new, empty #GstCapsFeatures.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_features_new_empty")
	caps_features_new_empty :: proc() -> ^CapsFeatures ---
	// Creates a new #GstCapsFeatures with a single feature.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_features_new_single")
	caps_features_new_single :: proc(feature: cstring) -> ^CapsFeatures ---
	// Creates a new #GstCapsFeatures with a single feature.
	//
	// @feature needs to be valid for the remaining lifetime of the process, e.g. has
	// to be a static string.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_features_new_single_static_str")
	caps_features_new_single_static_str :: proc(feature: cstring) -> ^CapsFeatures ---
	// Adds @feature to @features.
	@(link_name = "gst_caps_features_add")
	caps_features_add :: proc(features: ^CapsFeatures, feature: cstring) ---
	// Adds @feature to @features.
	@(link_name = "gst_caps_features_add_id")
	caps_features_add_id :: proc(features: ^CapsFeatures, feature: glib.Quark) ---
	// Adds @feature to @features.
	@(link_name = "gst_caps_features_add_id_str")
	caps_features_add_id_str :: proc(features: ^CapsFeatures, feature: ^IdStr) ---
	// Adds @feature to @features.
	//
	// @feature needs to be valid for the remaining lifetime of the process, e.g. has
	// to be a static string.
	@(link_name = "gst_caps_features_add_static_str")
	caps_features_add_static_str :: proc(features: ^CapsFeatures, feature: cstring) ---
	// Checks if @features contains @feature.
	@(link_name = "gst_caps_features_contains")
	caps_features_contains :: proc(features: ^CapsFeatures, feature: cstring) -> b32 ---
	// Checks if @features contains @feature.
	@(link_name = "gst_caps_features_contains_id")
	caps_features_contains_id :: proc(features: ^CapsFeatures, feature: glib.Quark) -> b32 ---
	// Checks if @features contains @feature.
	@(link_name = "gst_caps_features_contains_id_str")
	caps_features_contains_id_str :: proc(features: ^CapsFeatures, feature: ^IdStr) -> b32 ---
	// Duplicates a #GstCapsFeatures and all its values.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_features_copy")
	caps_features_copy :: proc(features: ^CapsFeatures) -> ^CapsFeatures ---
	// Frees a #GstCapsFeatures and all its values. The caps features must not
	// have a parent when this function is called.
	@(link_name = "gst_caps_features_free")
	caps_features_free :: proc(features: ^CapsFeatures) ---
	// Returns the @i-th feature of @features.
	// return transfer: none, nullable: true
	@(link_name = "gst_caps_features_get_nth")
	caps_features_get_nth :: proc(features: ^CapsFeatures, i: c.uint) -> cstring ---
	// Returns the @i-th feature of @features.
	@(link_name = "gst_caps_features_get_nth_id")
	caps_features_get_nth_id :: proc(features: ^CapsFeatures, i: c.uint) -> glib.Quark ---
	// Returns the @i-th feature of @features.
	@(link_name = "gst_caps_features_get_nth_id_str")
	caps_features_get_nth_id_str :: proc(features: ^CapsFeatures, i: c.uint) -> ^IdStr ---
	// Returns the number of features in @features.
	@(link_name = "gst_caps_features_get_size")
	caps_features_get_size :: proc(features: ^CapsFeatures) -> c.uint ---
	// Checks if @features is %GST_CAPS_FEATURES_ANY.
	@(link_name = "gst_caps_features_is_any")
	caps_features_is_any :: proc(features: ^CapsFeatures) -> b32 ---
	// Checks if @features1 and @features2 are equal.
	@(link_name = "gst_caps_features_is_equal")
	caps_features_is_equal :: proc(features1: ^CapsFeatures, features2: ^CapsFeatures) -> b32 ---
	// Removes @feature from @features.
	@(link_name = "gst_caps_features_remove")
	caps_features_remove :: proc(features: ^CapsFeatures, feature: cstring) ---
	// Removes @feature from @features.
	@(link_name = "gst_caps_features_remove_id")
	caps_features_remove_id :: proc(features: ^CapsFeatures, feature: glib.Quark) ---
	// Removes @feature from @features.
	@(link_name = "gst_caps_features_remove_id_str")
	caps_features_remove_id_str :: proc(features: ^CapsFeatures, feature: ^IdStr) ---
	// Converts @features to a human-readable string representation.
	//
	// For debugging purposes its easier to do something like this:
	//
	// ``` C
	// GST_LOG ("features is %" GST_PTR_FORMAT, features);
	// ```
	//
	// This prints the features in human readable form.
	// return transfer: full, nullable: false
	@(link_name = "gst_caps_features_to_string")
	caps_features_to_string :: proc(features: ^CapsFeatures) -> cstring ---
	@(link_name = "gst_context_get_type")
	context_get_type :: proc() -> c.size_t ---
	// Creates a new context.
	// return transfer: full, nullable: false
	@(link_name = "gst_context_new")
	context_new :: proc(context_type: cstring, persistent: b32) -> ^Context ---
	// Creates a copy of the context. Returns a copy of the context.
	// return transfer: full, nullable: false
	@(link_name = "gst_context_copy")
	context_copy :: proc(context_: ^Context) -> ^Context ---
	// Gets the type of @context.
	@(link_name = "gst_context_get_context_type")
	context_get_context_type :: proc(context_: ^Context) -> cstring ---
	// Accesses the structure of the context.
	@(link_name = "gst_context_get_structure")
	context_get_structure :: proc(context_: ^Context) -> ^Structure ---
	// Gets the task pool from @context.
	@(link_name = "gst_context_get_task_pool")
	context_get_task_pool_c :: proc(context_: ^Context, pool: ^^TaskPool) -> b32 ---
	// Checks if @context has @context_type.
	@(link_name = "gst_context_has_context_type")
	context_has_context_type :: proc(context_: ^Context, context_type: cstring) -> b32 ---
	// Checks if @context is persistent.
	@(link_name = "gst_context_is_persistent")
	context_is_persistent :: proc(context_: ^Context) -> b32 ---
	// Tests if you can safely modify @context. It is only safe to modify context when
	// there is only one owner of the context - ie, the object is writable.
	@(link_name = "gst_context_is_writable")
	context_is_writable :: proc(context_: ^Context) -> b32 ---
	// Returns a writable copy of @context.
	//
	// If there is only one reference count on @context, the caller must be the owner,
	// and so this function will return the context object unchanged. If on the other
	// hand there is more than one reference on the object, a new context object will
	// be returned. The caller's reference on @context will be removed, and instead the
	// caller will own a reference to the returned object.
	//
	// In short, this function unrefs the context in the argument and refs the context
	// that it returns. Don't access the argument after calling this function. See
	// also: gst_context_ref().
	// return transfer: full, nullable: false
	@(link_name = "gst_context_make_writable")
	context_make_writable :: proc(context_: ^Context) -> ^Context ---
	// Convenience macro to increase the reference count of the context.
	// return transfer: full, nullable: false
	@(link_name = "gst_context_ref")
	context_ref :: proc(context_: ^Context) -> ^Context ---
	// Sets @pool on @context as the task pool to be shared between elements.
	// If @pool is %NULL, any previously set task pool will be removed from
	// the context.
	@(link_name = "gst_context_set_task_pool")
	context_set_task_pool :: proc(context_: ^Context, pool: ^TaskPool) ---
	// Convenience macro to decrease the reference count of the context, possibly
	// freeing it.
	@(link_name = "gst_context_unref")
	context_unref :: proc(context_: ^Context) ---
	// Gets a writable version of the structure.
	@(link_name = "gst_context_writable_structure")
	context_writable_structure :: proc(context_: ^Context) -> ^Structure ---
	// Retrieve the #GstStructure backing a custom meta, the structure's mutability
	// is conditioned to the writability of the #GstBuffer @meta is attached to.
	@(link_name = "gst_custom_meta_get_structure")
	custom_meta_get_structure :: proc(meta: ^CustomMeta) -> ^Structure ---
	// Checks whether the name of the custom meta is @name
	@(link_name = "gst_custom_meta_has_name")
	custom_meta_has_name :: proc(meta: ^CustomMeta, name: cstring) -> b32 ---
	@(link_name = "gst_date_time_get_type")
	date_time_get_type :: proc() -> c.size_t ---
	// Creates a new #GstDateTime using the date and times in the gregorian calendar
	// in the supplied timezone.
	//
	// @year should be from 1 to 9999, @month should be from 1 to 12, @day from
	// 1 to 31, @hour from 0 to 23, @minutes and @seconds from 0 to 59.
	//
	// Note that @tzoffset is a float and was chosen so for being able to handle
	// some fractional timezones, while it still keeps the readability of
	// representing it in hours for most timezones.
	//
	// If value is -1 then all over value will be ignored. For example
	// if @month == -1, then #GstDateTime will be created only for @year. If
	// @day == -1, then #GstDateTime will be created for @year and @month and
	// so on.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new")
	date_time_new :: proc(tzoffset: c.float, year: c.int, month: c.int, day: c.int, hour: c.int, minute: c.int, seconds: c.double) -> ^DateTime ---
	// Creates a new #GstDateTime from a #GDateTime object.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new_from_g_date_time")
	date_time_new_from_g_date_time :: proc(dt: ^glib.DateTime) -> ^DateTime ---
	// Tries to parse common variants of ISO-8601 datetime strings into a
	// #GstDateTime. Possible input formats are (for example):
	// `2012-06-30T22:46:43Z`, `2012`, `2012-06`, `2012-06-30`, `2012-06-30T22:46:43-0430`,
	// `2012-06-30T22:46Z`, `2012-06-30T22:46-0430`, `2012-06-30 22:46`,
	// `2012-06-30 22:46:43`, `2012-06-00`, `2012-00-00`, `2012-00-30`, `22:46:43Z`, `22:46Z`,
	// `22:46:43-0430`, `22:46-0430`, `22:46:30`, `22:46`
	// If no date is provided, it is assumed to be "today" in the timezone
	// provided (if any), otherwise UTC.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new_from_iso8601_string")
	date_time_new_from_iso8601_string :: proc(string_: cstring) -> ^DateTime ---
	// Creates a new #GstDateTime using the time since Jan 1, 1970 specified by
	// @secs. The #GstDateTime is in the local timezone.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new_from_unix_epoch_local_time")
	date_time_new_from_unix_epoch_local_time :: proc(secs: i64) -> ^DateTime ---
	// Creates a new #GstDateTime using the time since Jan 1, 1970 specified by
	// @usecs. The #GstDateTime is in the local timezone.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new_from_unix_epoch_local_time_usecs")
	date_time_new_from_unix_epoch_local_time_usecs :: proc(usecs: i64) -> ^DateTime ---
	// Creates a new #GstDateTime using the time since Jan 1, 1970 specified by
	// @secs. The #GstDateTime is in the UTC timezone.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new_from_unix_epoch_utc")
	date_time_new_from_unix_epoch_utc :: proc(secs: i64) -> ^DateTime ---
	// Creates a new #GstDateTime using the time since Jan 1, 1970 specified by
	// @usecs. The #GstDateTime is in UTC.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new_from_unix_epoch_utc_usecs")
	date_time_new_from_unix_epoch_utc_usecs :: proc(usecs: i64) -> ^DateTime ---
	// Creates a new #GstDateTime using the date and times in the gregorian calendar
	// in the local timezone.
	//
	// @year should be from 1 to 9999, @month should be from 1 to 12, @day from
	// 1 to 31, @hour from 0 to 23, @minutes and @seconds from 0 to 59.
	//
	// If @month is -1, then the #GstDateTime created will only contain @year,
	// and all other fields will be considered not set.
	//
	// If @day is -1, then the #GstDateTime created will only contain @year and
	// @month and all other fields will be considered not set.
	//
	// If @hour is -1, then the #GstDateTime created will only contain @year and
	// @month and @day, and the time fields will be considered not set. In this
	// case @minute and @seconds should also be -1.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new_local_time")
	date_time_new_local_time :: proc(year: c.int, month: c.int, day: c.int, hour: c.int, minute: c.int, seconds: c.double) -> ^DateTime ---
	// Creates a new #GstDateTime representing the current date and time.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new_now_local_time")
	date_time_new_now_local_time :: proc() -> ^DateTime ---
	// Creates a new #GstDateTime that represents the current instant at Universal
	// coordinated time.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new_now_utc")
	date_time_new_now_utc :: proc() -> ^DateTime ---
	// Creates a new #GstDateTime using the date and times in the gregorian calendar
	// in the local timezone.
	//
	// @year should be from 1 to 9999.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new_y")
	date_time_new_y :: proc(year: c.int) -> ^DateTime ---
	// Creates a new #GstDateTime using the date and times in the gregorian calendar
	// in the local timezone.
	//
	// @year should be from 1 to 9999, @month should be from 1 to 12.
	//
	// If value is -1 then all over value will be ignored. For example
	// if @month == -1, then #GstDateTime will created only for @year.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new_ym")
	date_time_new_ym :: proc(year: c.int, month: c.int) -> ^DateTime ---
	// Creates a new #GstDateTime using the date and times in the gregorian calendar
	// in the local timezone.
	//
	// @year should be from 1 to 9999, @month should be from 1 to 12, @day from
	// 1 to 31.
	//
	// If value is -1 then all over value will be ignored. For example
	// if @month == -1, then #GstDateTime will created only for @year. If
	// @day == -1, then #GstDateTime will created for @year and @month and
	// so on.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_new_ymd")
	date_time_new_ymd :: proc(year: c.int, month: c.int, day: c.int) -> ^DateTime ---
	// Returns the day of the month of this #GstDateTime.
	@(link_name = "gst_date_time_get_day")
	date_time_get_day :: proc(datetime: ^DateTime) -> c.int ---
	// Retrieves the hour of the day represented by @datetime in the gregorian
	// calendar. The return is in the range of 0 to 23.
	@(link_name = "gst_date_time_get_hour")
	date_time_get_hour :: proc(datetime: ^DateTime) -> c.int ---
	// Retrieves the fractional part of the seconds in microseconds represented by
	// @datetime in the gregorian calendar.
	@(link_name = "gst_date_time_get_microsecond")
	date_time_get_microsecond :: proc(datetime: ^DateTime) -> c.int ---
	// Retrieves the minute of the hour represented by @datetime in the gregorian
	// calendar.
	@(link_name = "gst_date_time_get_minute")
	date_time_get_minute :: proc(datetime: ^DateTime) -> c.int ---
	// Returns the month of this #GstDateTime. January is 1, February is 2, etc..
	@(link_name = "gst_date_time_get_month")
	date_time_get_month :: proc(datetime: ^DateTime) -> c.int ---
	// Retrieves the second of the minute represented by @datetime in the gregorian
	// calendar.
	@(link_name = "gst_date_time_get_second")
	date_time_get_second :: proc(datetime: ^DateTime) -> c.int ---
	// Retrieves the offset from UTC in hours that the timezone specified
	// by @datetime represents. Timezones ahead (to the east) of UTC have positive
	// values, timezones before (to the west) of UTC have negative values.
	// If @datetime represents UTC time, then the offset is zero.
	@(link_name = "gst_date_time_get_time_zone_offset")
	date_time_get_time_zone_offset :: proc(datetime: ^DateTime) -> c.float ---
	// Returns the year of this #GstDateTime.
	// Call gst_date_time_has_year() before, to avoid warnings.
	@(link_name = "gst_date_time_get_year")
	date_time_get_year :: proc(datetime: ^DateTime) -> c.int ---
	@(link_name = "gst_date_time_has_day")
	date_time_has_day :: proc(datetime: ^DateTime) -> b32 ---
	@(link_name = "gst_date_time_has_month")
	date_time_has_month :: proc(datetime: ^DateTime) -> b32 ---
	@(link_name = "gst_date_time_has_second")
	date_time_has_second :: proc(datetime: ^DateTime) -> b32 ---
	@(link_name = "gst_date_time_has_time")
	date_time_has_time :: proc(datetime: ^DateTime) -> b32 ---
	@(link_name = "gst_date_time_has_year")
	date_time_has_year :: proc(datetime: ^DateTime) -> b32 ---
	// Atomically increments the reference count of @datetime by one.
	// return transfer: full, nullable: false
	@(link_name = "gst_date_time_ref")
	date_time_ref :: proc(datetime: ^DateTime) -> ^DateTime ---
	// Creates a new #GDateTime from a fully defined #GstDateTime object.
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_to_g_date_time")
	date_time_to_g_date_time :: proc(datetime: ^DateTime) -> ^glib.DateTime ---
	// Create a minimal string compatible with ISO-8601. Possible output formats
	// are (for example): `2012`, `2012-06`, `2012-06-23`, `2012-06-23T23:30Z`,
	// `2012-06-23T23:30+0100`, `2012-06-23T23:30:59Z`, `2012-06-23T23:30:59+0100`
	// return transfer: full, nullable: true
	@(link_name = "gst_date_time_to_iso8601_string")
	date_time_to_iso8601_string :: proc(datetime: ^DateTime) -> cstring ---
	// Atomically decrements the reference count of @datetime by one.  When the
	// reference count reaches zero, the structure is freed.
	@(link_name = "gst_date_time_unref")
	date_time_unref :: proc(datetime: ^DateTime) ---
	// Removes and frees the category and all associated resources.
	@(link_name = "gst_debug_category_free")
	debug_category_free :: proc(category: ^DebugCategory) ---
	// Returns the color of a debug category used when printing output in this
	// category.
	@(link_name = "gst_debug_category_get_color")
	debug_category_get_color :: proc(category: ^DebugCategory) -> c.uint ---
	// Returns the description of a debug category.
	@(link_name = "gst_debug_category_get_description")
	debug_category_get_description :: proc(category: ^DebugCategory) -> cstring ---
	// Returns the name of a debug category.
	@(link_name = "gst_debug_category_get_name")
	debug_category_get_name :: proc(category: ^DebugCategory) -> cstring ---
	// Returns the threshold of a #GstDebugCategory.
	@(link_name = "gst_debug_category_get_threshold")
	debug_category_get_threshold :: proc(category: ^DebugCategory) -> DebugLevel ---
	// Resets the threshold of the category to the default level. Debug information
	// will only be output if the threshold is lower or equal to the level of the
	// debugging message.
	// Use this function to set the threshold back to where it was after using
	// gst_debug_category_set_threshold().
	@(link_name = "gst_debug_category_reset_threshold")
	debug_category_reset_threshold :: proc(category: ^DebugCategory) ---
	// Sets the threshold of the category to the given level. Debug information will
	// only be output if the threshold is lower or equal to the level of the
	// debugging message.
	// > Do not use this function in production code, because other functions may
	// > change the threshold of categories as side effect. It is however a nice
	// > function to use when debugging (even from gdb).
	@(link_name = "gst_debug_category_set_threshold")
	debug_category_set_threshold :: proc(category: ^DebugCategory, level: DebugLevel) ---
	// Gets the string representation of a #GstDebugMessage. This function is used
	// in debug handlers to extract the message.
	// return transfer: none, nullable: true
	@(link_name = "gst_debug_message_get")
	debug_message_get :: proc(message: ^DebugMessage) -> cstring ---
	// Get the id of the object that emitted this message. This function is used in
	// debug handlers. Can be empty.
	// return transfer: none, nullable: true
	@(link_name = "gst_debug_message_get_id")
	debug_message_get_id :: proc(message: ^DebugMessage) -> cstring ---
	// Set @key with @value as metadata in @klass.
	@(link_name = "gst_device_provider_class_add_metadata")
	device_provider_class_add_metadata :: proc(klass: ^DeviceProviderClass, key: cstring, value: cstring) ---
	// Set @key with @value as metadata in @klass.
	//
	// Same as gst_device_provider_class_add_metadata(), but @value must be a static string
	// or an inlined string, as it will not be copied. (GStreamer plugins will
	// be made resident once loaded, so this function can be used even from
	// dynamically loaded plugins.)
	@(link_name = "gst_device_provider_class_add_static_metadata")
	device_provider_class_add_static_metadata :: proc(klass: ^DeviceProviderClass, key: cstring, value: cstring) ---
	// Get metadata with @key in @klass.
	// return transfer: none, nullable: true
	@(link_name = "gst_device_provider_class_get_metadata")
	device_provider_class_get_metadata :: proc(klass: ^DeviceProviderClass, key: cstring) -> cstring ---
	// Sets the detailed information for a #GstDeviceProviderClass.
	//
	// > This function is for use in _class_init functions only.
	@(link_name = "gst_device_provider_class_set_metadata")
	device_provider_class_set_metadata :: proc(klass: ^DeviceProviderClass, longname: cstring, classification: cstring, description: cstring, author: cstring) ---
	// Sets the detailed information for a #GstDeviceProviderClass.
	//
	// > This function is for use in _class_init functions only.
	//
	// Same as gst_device_provider_class_set_metadata(), but @longname, @classification,
	// @description, and @author must be static strings or inlined strings, as
	// they will not be copied. (GStreamer plugins will be made resident once
	// loaded, so this function can be used even from dynamically loaded plugins.)
	@(link_name = "gst_device_provider_class_set_static_metadata")
	device_provider_class_set_static_metadata :: proc(klass: ^DeviceProviderClass, longname: cstring, classification: cstring, description: cstring, author: cstring) ---
	// Set @key with @value as metadata in @klass.
	@(link_name = "gst_element_class_add_metadata")
	element_class_add_metadata :: proc(klass: ^ElementClass, key: cstring, value: cstring) ---
	// Adds a padtemplate to an element class. This is mainly used in the _class_init
	// functions of classes. If a pad template with the same name as an already
	// existing one is added the old one is replaced by the new one.
	//
	// @templ's reference count will be incremented, and any floating
	// reference will be removed (see gst_object_ref_sink())
	@(link_name = "gst_element_class_add_pad_template")
	element_class_add_pad_template :: proc(klass: ^ElementClass, templ: ^PadTemplate) ---
	// Set @key with @value as metadata in @klass.
	//
	// Same as gst_element_class_add_metadata(), but @value must be a static string
	// or an inlined string, as it will not be copied. (GStreamer plugins will
	// be made resident once loaded, so this function can be used even from
	// dynamically loaded plugins.)
	@(link_name = "gst_element_class_add_static_metadata")
	element_class_add_static_metadata :: proc(klass: ^ElementClass, key: cstring, value: cstring) ---
	// Adds a pad template to an element class based on the static pad template
	// @templ. This is mainly used in the _class_init functions of element
	// implementations. If a pad template with the same name already exists,
	// the old one is replaced by the new one.
	@(link_name = "gst_element_class_add_static_pad_template")
	element_class_add_static_pad_template :: proc(klass: ^ElementClass, static_templ: ^StaticPadTemplate) ---
	// Adds a pad template to an element class based on the static pad template
	// @templ. This is mainly used in the _class_init functions of element
	// implementations. If a pad template with the same name already exists,
	// the old one is replaced by the new one.
	@(link_name = "gst_element_class_add_static_pad_template_with_gtype")
	element_class_add_static_pad_template_with_gtype :: proc(klass: ^ElementClass, static_templ: ^StaticPadTemplate, pad_type: c.size_t) ---
	// Get metadata with @key in @klass.
	@(link_name = "gst_element_class_get_metadata")
	element_class_get_metadata :: proc(klass: ^ElementClass, key: cstring) -> cstring ---
	// Retrieves a padtemplate from @element_class with the given name.
	// > If you use this function in the GInstanceInitFunc of an object class
	// > that has subclasses, make sure to pass the g_class parameter of the
	// > GInstanceInitFunc here.
	// return transfer: none, nullable: true
	@(link_name = "gst_element_class_get_pad_template")
	element_class_get_pad_template :: proc(element_class: ^ElementClass, name: cstring) -> ^PadTemplate ---
	// Retrieves a list of the pad templates associated with @element_class. The
	// list must not be modified by the calling code.
	// > If you use this function in the GInstanceInitFunc of an object class
	// > that has subclasses, make sure to pass the g_class parameter of the
	// > GInstanceInitFunc here.
	@(link_name = "gst_element_class_get_pad_template_list")
	element_class_get_pad_template_list :: proc(element_class: ^ElementClass) -> ^glib.List ---
	// Sets the detailed information for a #GstElementClass.
	// > This function is for use in _class_init functions only.
	@(link_name = "gst_element_class_set_metadata")
	element_class_set_metadata :: proc(klass: ^ElementClass, longname: cstring, classification: cstring, description: cstring, author: cstring) ---
	// Sets the detailed information for a #GstElementClass.
	//
	// > This function is for use in _class_init functions only.
	//
	// Same as gst_element_class_set_metadata(), but @longname, @classification,
	// @description, and @author must be static strings or inlined strings, as
	// they will not be copied. (GStreamer plugins will be made resident once
	// loaded, so this function can be used even from dynamically loaded plugins.)
	@(link_name = "gst_element_class_set_static_metadata")
	element_class_set_static_metadata :: proc(klass: ^ElementClass, longname: cstring, classification: cstring, description: cstring, author: cstring) ---
	@(link_name = "gst_event_get_type")
	event_get_type :: proc() -> c.size_t ---
	// Create a new buffersize event. The event is sent downstream and notifies
	// elements that they should provide a buffer of the specified dimensions.
	//
	// When the @async flag is set, a thread boundary is preferred.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_buffer_size")
	event_new_buffer_size :: proc(format: Format, minsize: i64, maxsize: i64, async: b32) -> ^Event ---
	// Create a new CAPS event for @caps. The caps event can only travel downstream
	// synchronized with the buffer flow and contains the format of the buffers
	// that will follow after the event.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_caps")
	event_new_caps :: proc(caps: ^Caps) -> ^Event ---
	// Create a new custom-typed event. This can be used for anything not
	// handled by other event-specific functions to pass an event to another
	// element.
	//
	// Make sure to allocate an event type with the #GST_EVENT_MAKE_TYPE macro,
	// assigning a free number and filling in the correct direction and
	// serialization flags.
	//
	// New custom events can also be created by subclassing the event type if
	// needed.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_custom")
	event_new_custom :: proc(type_: EventType, structure: ^Structure) -> ^Event ---
	// Create a new EOS event. The eos event can only travel downstream
	// synchronized with the buffer flow. Elements that receive the EOS
	// event on a pad can return #GST_FLOW_EOS as a #GstFlowReturn
	// when data after the EOS event arrives.
	//
	// The EOS event will travel down to the sink elements in the pipeline
	// which will then post the #GST_MESSAGE_EOS on the bus after they have
	// finished playing any buffered data.
	//
	// When all sinks have posted an EOS message, an EOS message is
	// forwarded to the application.
	//
	// The EOS event itself will not cause any state transitions of the pipeline.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_eos")
	event_new_eos :: proc() -> ^Event ---
	// Allocate a new flush start event. The flush start event can be sent
	// upstream and downstream and travels out-of-bounds with the dataflow.
	//
	// It marks pads as being flushing and will make them return
	// #GST_FLOW_FLUSHING when used for data flow with gst_pad_push(),
	// gst_pad_chain(), gst_pad_get_range() and gst_pad_pull_range().
	// Any event (except a #GST_EVENT_FLUSH_STOP) received
	// on a flushing pad will return %FALSE immediately.
	//
	// Elements should unlock any blocking functions and exit their streaming
	// functions as fast as possible when this event is received.
	//
	// This event is typically generated after a seek to flush out all queued data
	// in the pipeline so that the new media is played as soon as possible.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_flush_start")
	event_new_flush_start :: proc() -> ^Event ---
	// Allocate a new flush stop event. The flush stop event can be sent
	// upstream and downstream and travels serialized with the dataflow.
	// It is typically sent after sending a FLUSH_START event to make the
	// pads accept data again.
	//
	// Elements can process this event synchronized with the dataflow since
	// the preceding FLUSH_START event stopped the dataflow.
	//
	// This event is typically generated to complete a seek and to resume
	// dataflow.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_flush_stop")
	event_new_flush_stop :: proc(reset_time: b32) -> ^Event ---
	// Create a new GAP event. A gap event can be thought of as conceptually
	// equivalent to a buffer to signal that there is no data for a certain
	// amount of time. This is useful to signal a gap to downstream elements
	// which may wait for data, such as muxers or mixers or overlays, especially
	// for sparse streams such as subtitle streams.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_gap")
	event_new_gap :: proc(timestamp: ClockTime, duration: ClockTime) -> ^Event ---
	// Create a new instant-rate-change event. This event is sent by seek
	// handlers (e.g. demuxers) when receiving a seek with the
	// %GST_SEEK_FLAG_INSTANT_RATE_CHANGE and signals to downstream elements that
	// the playback rate in the existing segment should be immediately multiplied
	// by the @rate_multiplier factor.
	//
	// The flags provided replace any flags in the existing segment, for the
	// flags within the %GST_SEGMENT_INSTANT_FLAGS set. Other GstSegmentFlags
	// are ignored and not transferred in the event.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_instant_rate_change")
	event_new_instant_rate_change :: proc(rate_multiplier: c.double, new_flags: SegmentFlags) -> ^Event ---
	// Create a new instant-rate-sync-time event. This event is sent by the
	// pipeline to notify elements handling the instant-rate-change event about
	// the running-time when the new rate should be applied. The running time
	// may be in the past when elements handle this event, which can lead to
	// switching artifacts. The magnitude of those depends on the exact timing
	// of event delivery to each element and the magnitude of the change in
	// playback rate being applied.
	//
	// The @running_time and @upstream_running_time are the same if this
	// is the first instant-rate adjustment, but will differ for later ones
	// to compensate for the accumulated offset due to playing at a rate
	// different to the one indicated in the playback segments.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_instant_rate_sync_time")
	event_new_instant_rate_sync_time :: proc(rate_multiplier: c.double, running_time: ClockTime, upstream_running_time: ClockTime) -> ^Event ---
	// Create a new latency event. The event is sent upstream from the sinks and
	// notifies elements that they should add an additional @latency to the
	// running time before synchronising against the clock.
	//
	// The latency is mostly used in live sinks and is always expressed in
	// the time format.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_latency")
	event_new_latency :: proc(latency: ClockTime) -> ^Event ---
	// Create a new navigation event from the given description.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_navigation")
	event_new_navigation :: proc(structure: ^Structure) -> ^Event ---
	// Creates a new event containing information specific to a particular
	// protection system (uniquely identified by @system_id), by which that
	// protection system can acquire key(s) to decrypt a protected stream.
	//
	// In order for a decryption element to decrypt media
	// protected using a specific system, it first needs all the
	// protection system specific information necessary to acquire the decryption
	// key(s) for that stream. The functions defined here enable this information
	// to be passed in events from elements that extract it
	// (e.g., ISOBMFF demuxers, MPEG DASH demuxers) to protection decrypter
	// elements that use it.
	//
	// Events containing protection system specific information are created using
	// #gst_event_new_protection, and they can be parsed by downstream elements
	// using #gst_event_parse_protection.
	//
	// In Common Encryption, protection system specific information may be located
	// within ISOBMFF files, both in movie (moov) boxes and movie fragment (moof)
	// boxes; it may also be contained in ContentProtection elements within MPEG
	// DASH MPDs. The events created by #gst_event_new_protection contain data
	// identifying from which of these locations the encapsulated protection system
	// specific information originated. This origin information is required as
	// some protection systems use different encodings depending upon where the
	// information originates.
	//
	// The events returned by gst_event_new_protection() are implemented
	// in such a way as to ensure that the most recently-pushed protection info
	// event of a particular @origin and @system_id will
	// be stuck to the output pad of the sending element.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_protection")
	event_new_protection :: proc(system_id: cstring, data: ^Buffer, origin: cstring) -> ^Event ---
	// Allocate a new qos event with the given values.
	// The QOS event is generated in an element that wants an upstream
	// element to either reduce or increase its rate because of
	// high/low CPU load or other resource usage such as network performance or
	// throttling. Typically sinks generate these events for each buffer
	// they receive.
	//
	// @type indicates the reason for the QoS event. #GST_QOS_TYPE_OVERFLOW is
	// used when a buffer arrived in time or when the sink cannot keep up with
	// the upstream datarate. #GST_QOS_TYPE_UNDERFLOW is when the sink is not
	// receiving buffers fast enough and thus has to drop late buffers.
	// #GST_QOS_TYPE_THROTTLE is used when the datarate is artificially limited
	// by the application, for example to reduce power consumption.
	//
	// @proportion indicates the real-time performance of the streaming in the
	// element that generated the QoS event (usually the sink). The value is
	// generally computed based on more long term statistics about the streams
	// timestamps compared to the clock.
	// A value < 1.0 indicates that the upstream element is producing data faster
	// than real-time. A value > 1.0 indicates that the upstream element is not
	// producing data fast enough. 1.0 is the ideal @proportion value. The
	// proportion value can safely be used to lower or increase the quality of
	// the element.
	//
	// @diff is the difference against the clock in running time of the last
	// buffer that caused the element to generate the QOS event. A negative value
	// means that the buffer with @timestamp arrived in time. A positive value
	// indicates how late the buffer with @timestamp was. When throttling is
	// enabled, @diff will be set to the requested throttling interval.
	//
	// @timestamp is the timestamp of the last buffer that cause the element
	// to generate the QOS event. It is expressed in running time and thus an ever
	// increasing value.
	//
	// The upstream element can use the @diff and @timestamp values to decide
	// whether to process more buffers. For positive @diff, all buffers with
	// timestamp <= @timestamp + @diff will certainly arrive late in the sink
	// as well. A (negative) @diff value so that @timestamp + @diff would yield a
	// result smaller than 0 is not allowed.
	//
	// The application can use general event probes to intercept the QoS
	// event and implement custom application specific QoS handling.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_qos")
	event_new_qos :: proc(type_: QOSType, proportion: c.double, diff: ClockTimeDiff, timestamp: ClockTime) -> ^Event ---
	// Create a new reconfigure event. The purpose of the reconfigure event is
	// to travel upstream and make elements renegotiate their caps or reconfigure
	// their buffer pools. This is useful when changing properties on elements
	// or changing the topology of the pipeline.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_reconfigure")
	event_new_reconfigure :: proc() -> ^Event ---
	// Allocate a new seek event with the given parameters.
	//
	// The seek event configures playback of the pipeline between @start to @stop
	// at the speed given in @rate, also called a playback segment.
	// The @start and @stop values are expressed in @format.
	//
	// A @rate of 1.0 means normal playback rate, 2.0 means double speed.
	// Negatives values means backwards playback. A value of 0.0 for the
	// rate is not allowed and should be accomplished instead by PAUSING the
	// pipeline.
	//
	// A pipeline has a default playback segment configured with a start
	// position of 0, a stop position of -1 and a rate of 1.0. The currently
	// configured playback segment can be queried with #GST_QUERY_SEGMENT.
	//
	// @start_type and @stop_type specify how to adjust the currently configured
	// start and stop fields in playback segment. Adjustments can be made relative
	// or absolute to the last configured values. A type of #GST_SEEK_TYPE_NONE
	// means that the position should not be updated.
	//
	// When the rate is positive and @start has been updated, playback will start
	// from the newly configured start position.
	//
	// For negative rates, playback will start from the newly configured stop
	// position (if any). If the stop position is updated, it must be different from
	// -1 (#GST_CLOCK_TIME_NONE) for negative rates.
	//
	// It is not possible to seek relative to the current playback position, to do
	// this, PAUSE the pipeline, query the current playback position with
	// #GST_QUERY_POSITION and update the playback segment current position with a
	// #GST_SEEK_TYPE_SET to the desired position.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_seek")
	event_new_seek :: proc(rate: c.double, format: Format, flags: SeekFlags, start_type: SeekType, start: i64, stop_type: SeekType, stop: i64) -> ^Event ---
	// Create a new SEGMENT event for @segment. The segment event can only travel
	// downstream synchronized with the buffer flow and contains timing information
	// and playback properties for the buffers that will follow.
	//
	// The segment event marks the range of buffers to be processed. All
	// data not within the segment range is not to be processed. This can be
	// used intelligently by plugins to apply more efficient methods of skipping
	// unneeded data. The valid range is expressed with the @start and @stop
	// values.
	//
	// The time value of the segment is used in conjunction with the start
	// value to convert the buffer timestamps into the stream time. This is
	// usually done in sinks to report the current stream_time.
	// @time represents the stream_time of a buffer carrying a timestamp of
	// @start. @time cannot be -1.
	//
	// @start cannot be -1, @stop can be -1. If there
	// is a valid @stop given, it must be greater or equal the @start, including
	// when the indicated playback @rate is < 0.
	//
	// The @applied_rate value provides information about any rate adjustment that
	// has already been made to the timestamps and content on the buffers of the
	// stream. (@rate * @applied_rate) should always equal the rate that has been
	// requested for playback. For example, if an element has an input segment
	// with intended playback @rate of 2.0 and applied_rate of 1.0, it can adjust
	// incoming timestamps and buffer content by half and output a segment event
	// with @rate of 1.0 and @applied_rate of 2.0
	//
	// After a segment event, the buffer stream time is calculated with:
	//
	//   time + (TIMESTAMP(buf) - start) * ABS (rate * applied_rate)
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_segment")
	event_new_segment :: proc(segment: ^Segment) -> ^Event ---
	// Create a new segment-done event. This event is sent by elements that
	// finish playback of a segment as a result of a segment seek.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_segment_done")
	event_new_segment_done :: proc(format: Format, position: i64) -> ^Event ---
	// Allocate a new select-streams event.
	//
	// The select-streams event requests the specified @streams to be activated.
	//
	// The list of @streams corresponds to the "Stream ID" of each stream to be
	// activated. Those ID can be obtained via the #GstStream objects present
	// in #GST_EVENT_STREAM_START, #GST_EVENT_STREAM_COLLECTION or
	// #GST_MESSAGE_STREAM_COLLECTION.
	//
	// Note: The list of @streams can not be empty.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_select_streams")
	event_new_select_streams :: proc(streams: ^glib.List) -> ^Event ---
	// Create a new sink-message event. The purpose of the sink-message event is
	// to instruct a sink to post the message contained in the event synchronized
	// with the stream.
	//
	// @name is used to store multiple sticky events on one pad.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_sink_message")
	event_new_sink_message :: proc(name: cstring, msg: ^Message) -> ^Event ---
	// Create a new step event. The purpose of the step event is to instruct a sink
	// to skip @amount (expressed in @format) of media. It can be used to implement
	// stepping through the video frame by frame or for doing fast trick modes.
	//
	// A rate of <= 0.0 is not allowed. Pause the pipeline, for the effect of rate
	// = 0.0 or first reverse the direction of playback using a seek event to get
	// the same effect as rate < 0.0.
	//
	// The @flush flag will clear any pending data in the pipeline before starting
	// the step operation.
	//
	// The @intermediate flag instructs the pipeline that this step operation is
	// part of a larger step operation.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_step")
	event_new_step :: proc(format: Format, amount: u64, rate: c.double, flush: b32, intermediate: b32) -> ^Event ---
	// Create a new STREAM_COLLECTION event. The stream collection event can only
	// travel downstream synchronized with the buffer flow.
	//
	// Source elements, demuxers and other elements that manage collections
	// of streams and post #GstStreamCollection messages on the bus also send
	// this event downstream on each pad involved in the collection, so that
	// activation of a new collection can be tracked through the downstream
	// data flow.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_stream_collection")
	event_new_stream_collection :: proc(collection: ^StreamCollection) -> ^Event ---
	// Create a new Stream Group Done event. The stream-group-done event can
	// only travel downstream synchronized with the buffer flow. Elements
	// that receive the event on a pad should handle it mostly like EOS,
	// and emit any data or pending buffers that would depend on more data
	// arriving and unblock, since there won't be any more data.
	//
	// This event is followed by EOS at some point in the future, and is
	// generally used when switching pads - to unblock downstream so that
	// new pads can be exposed before sending EOS on the existing pads.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_stream_group_done")
	event_new_stream_group_done :: proc(group_id: c.uint) -> ^Event ---
	// Create a new STREAM_START event. The stream start event can only
	// travel downstream synchronized with the buffer flow. It is expected
	// to be the first event that is sent for a new stream.
	//
	// Source elements, demuxers and other elements that create new streams
	// are supposed to send this event as the first event of a new stream. It
	// should not be sent after a flushing seek or in similar situations
	// and is used to mark the beginning of a new logical stream. Elements
	// combining multiple streams must ensure that this event is only forwarded
	// downstream once and not for every single input stream.
	//
	// The @stream_id should be a unique string that consists of the upstream
	// stream-id, / as separator and a unique stream-id for this specific
	// stream. A new stream-id should only be created for a stream if the upstream
	// stream is split into (potentially) multiple new streams, e.g. in a demuxer,
	// but not for every single element in the pipeline.
	// gst_pad_create_stream_id() or gst_pad_create_stream_id_printf() can be
	// used to create a stream-id.  There are no particular semantics for the
	// stream-id, though it should be deterministic (to support stream matching)
	// and it might be used to order streams (besides any information conveyed by
	// stream flags).
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_stream_start")
	event_new_stream_start :: proc(stream_id: cstring) -> ^Event ---
	// Generates a metadata tag event from the given @taglist.
	//
	// The scope of the taglist specifies if the taglist applies to the
	// complete medium or only to this specific stream. As the tag event
	// is a sticky event, elements should merge tags received from
	// upstream with a given scope with their own tags with the same
	// scope and create a new tag event from it.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_tag")
	event_new_tag :: proc(taglist: ^TagList) -> ^Event ---
	// Generate a TOC event from the given @toc. The purpose of the TOC event is to
	// inform elements that some kind of the TOC was found.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_toc")
	event_new_toc :: proc(toc: ^Toc, updated: b32) -> ^Event ---
	// Generate a TOC select event with the given @uid. The purpose of the
	// TOC select event is to start playback based on the TOC's entry with the
	// given @uid.
	// return transfer: full, nullable: false
	@(link_name = "gst_event_new_toc_select")
	event_new_toc_select :: proc(uid: cstring) -> ^Event ---
	// Parses a segment @event and copies the #GstSegment into the location
	// given by @segment.
	@(link_name = "gst_event_copy_segment")
	event_copy_segment :: proc(event: ^Event, segment: ^Segment) ---
	// Retrieve the accumulated running time offset of the event.
	//
	// Events passing through #GstPads that have a running time
	// offset set via gst_pad_set_offset() will get their offset
	// adjusted according to the pad's offset.
	//
	// If the event contains any information that related to the
	// running time, this information will need to be updated
	// before usage with this offset.
	@(link_name = "gst_event_get_running_time_offset")
	event_get_running_time_offset :: proc(event: ^Event) -> i64 ---
	// Retrieve the sequence number of a event.
	//
	// Events have ever-incrementing sequence numbers, which may also be set
	// explicitly via gst_event_set_seqnum(). Sequence numbers are typically used to
	// indicate that a event corresponds to some other set of events or messages,
	// for example an EOS event corresponding to a SEEK event. It is considered good
	// practice to make this correspondence when possible, though it is not
	// required.
	//
	// Note that events and messages share the same sequence number incrementor;
	// two events or messages will never have the same sequence number unless
	// that correspondence was made explicitly.
	@(link_name = "gst_event_get_seqnum")
	event_get_seqnum :: proc(event: ^Event) -> u32 ---
	// Access the structure of the event.
	// return transfer: none, nullable: true
	@(link_name = "gst_event_get_structure")
	event_get_structure :: proc(event: ^Event) -> ^Structure ---
	// Checks if @event has the given @name. This function is usually used to
	// check the name of a custom event.
	@(link_name = "gst_event_has_name")
	event_has_name :: proc(event: ^Event, name: cstring) -> b32 ---
	// Checks if @event has the given @name. This function is usually used to
	// check the name of a custom event.
	@(link_name = "gst_event_has_name_id")
	event_has_name_id :: proc(event: ^Event, name: glib.Quark) -> b32 ---
	// Tests if you can safely modify @event. It is only safe to modify event when
	// there is only one owner of the event - ie, the object is writable.
	@(link_name = "gst_event_is_writable")
	event_is_writable :: proc(event: ^Event) -> b32 ---
	// Returns a writable copy of @event.
	//
	// If there is only one reference count on @event, the caller must be the owner,
	// and so this function will return the event object unchanged. If on the other
	// hand there is more than one reference on the object, a new event object will
	// be returned. The caller's reference on @event will be removed, and instead the
	// caller will own a reference to the returned object.
	//
	// In short, this function unrefs the event in the argument and refs the event
	// that it returns. Don't access the argument after calling this function. See
	// also: gst_event_ref().
	// return transfer: full, nullable: false
	@(link_name = "gst_event_make_writable")
	event_make_writable :: proc(event: ^Event) -> ^Event ---
	// Get the format, minsize, maxsize and async-flag in the buffersize event.
	@(link_name = "gst_event_parse_buffer_size")
	event_parse_buffer_size_c :: proc(event: ^Event, format: ^Format, minsize: ^i64, maxsize: ^i64, async: ^b32) ---
	// Get the caps from @event. The caps remains valid as long as @event remains
	// valid.
	@(link_name = "gst_event_parse_caps")
	event_parse_caps_c :: proc(event: ^Event, caps: ^^Caps) ---
	// Parse the FLUSH_STOP event and retrieve the @reset_time member.
	@(link_name = "gst_event_parse_flush_stop")
	event_parse_flush_stop_c :: proc(event: ^Event, reset_time: ^b32) ---
	// Extract timestamp and duration from a new GAP event.
	@(link_name = "gst_event_parse_gap")
	event_parse_gap_c :: proc(event: ^Event, timestamp: ^ClockTime, duration: ^ClockTime) ---
	// Retrieve the gap flags that may have been set on a gap event with
	// gst_event_set_gap_flags().
	@(link_name = "gst_event_parse_gap_flags")
	event_parse_gap_flags_c :: proc(event: ^Event, flags: ^GapFlags) ---
	@(link_name = "gst_event_parse_group_id")
	event_parse_group_id_c :: proc(event: ^Event, group_id: ^c.uint) -> b32 ---
	// Extract rate and flags from an instant-rate-change event.
	@(link_name = "gst_event_parse_instant_rate_change")
	event_parse_instant_rate_change_c :: proc(event: ^Event, rate_multiplier: ^c.double, new_flags: ^SegmentFlags) ---
	// Extract the rate multiplier and running times from an instant-rate-sync-time event.
	@(link_name = "gst_event_parse_instant_rate_sync_time")
	event_parse_instant_rate_sync_time_c :: proc(event: ^Event, rate_multiplier: ^c.double, running_time: ^ClockTime, upstream_running_time: ^ClockTime) ---
	// Get the latency in the latency event.
	@(link_name = "gst_event_parse_latency")
	event_parse_latency_c :: proc(event: ^Event, latency: ^ClockTime) ---
	// Parses an event containing protection system specific information and stores
	// the results in @system_id, @data and @origin. The data stored in @system_id,
	// @origin and @data are valid until @event is released.
	@(link_name = "gst_event_parse_protection")
	event_parse_protection_c :: proc(event: ^Event, system_id: ^cstring, data: ^^Buffer, origin: ^cstring) ---
	// Get the type, proportion, diff and timestamp in the qos event. See
	// gst_event_new_qos() for more information about the different QoS values.
	//
	// @timestamp will be adjusted for any pad offsets of pads it was passing through.
	@(link_name = "gst_event_parse_qos")
	event_parse_qos_c :: proc(event: ^Event, type_: ^QOSType, proportion: ^c.double, diff: ^ClockTimeDiff, timestamp: ^ClockTime) ---
	// Parses a seek @event and stores the results in the given result locations.
	@(link_name = "gst_event_parse_seek")
	event_parse_seek_c :: proc(event: ^Event, rate: ^c.double, format: ^Format, flags: ^SeekFlags, start_type: ^SeekType, start: ^i64, stop_type: ^SeekType, stop: ^i64) ---
	// Retrieve the trickmode interval that may have been set on a
	// seek event with gst_event_set_seek_trickmode_interval().
	@(link_name = "gst_event_parse_seek_trickmode_interval")
	event_parse_seek_trickmode_interval_c :: proc(event: ^Event, interval: ^ClockTime) ---
	// Parses a segment @event and stores the result in the given @segment location.
	// @segment remains valid only until the @event is freed. Don't modify the segment
	// and make a copy if you want to modify it or store it for later use.
	@(link_name = "gst_event_parse_segment")
	event_parse_segment_c :: proc(event: ^Event, segment: ^^Segment) ---
	// Extracts the position and format from the segment done message.
	@(link_name = "gst_event_parse_segment_done")
	event_parse_segment_done_c :: proc(event: ^Event, format: ^Format, position: ^i64) ---
	// Parse the SELECT_STREAMS event and retrieve the contained streams.
	@(link_name = "gst_event_parse_select_streams")
	event_parse_select_streams_c :: proc(event: ^Event, streams: ^^glib.List) ---
	// Parse the sink-message event. Unref @msg after usage.
	@(link_name = "gst_event_parse_sink_message")
	event_parse_sink_message_c :: proc(event: ^Event, msg: ^^Message) ---
	// Parse the step event.
	@(link_name = "gst_event_parse_step")
	event_parse_step_c :: proc(event: ^Event, format: ^Format, amount: ^u64, rate: ^c.double, flush: ^b32, intermediate: ^b32) ---
	// Parse a stream-start @event and extract the #GstStream from it.
	@(link_name = "gst_event_parse_stream")
	event_parse_stream_c :: proc(event: ^Event, stream: ^^Stream) ---
	// Retrieve new #GstStreamCollection from STREAM_COLLECTION event @event.
	@(link_name = "gst_event_parse_stream_collection")
	event_parse_stream_collection_c :: proc(event: ^Event, collection: ^^StreamCollection) ---
	@(link_name = "gst_event_parse_stream_flags")
	event_parse_stream_flags_c :: proc(event: ^Event, flags: ^StreamFlags) ---
	// Parse a stream-group-done @event and store the result in the given
	// @group_id location.
	@(link_name = "gst_event_parse_stream_group_done")
	event_parse_stream_group_done_c :: proc(event: ^Event, group_id: ^c.uint) ---
	// Parse a stream-id @event and store the result in the given @stream_id
	// location. The string stored in @stream_id must not be modified and will
	// remain valid only until @event gets freed. Make a copy if you want to
	// modify it or store it for later use.
	@(link_name = "gst_event_parse_stream_start")
	event_parse_stream_start_c :: proc(event: ^Event, stream_id: ^cstring) ---
	// Parses a tag @event and stores the results in the given @taglist location.
	// No reference to the taglist will be returned, it remains valid only until
	// the @event is freed. Don't modify or free the taglist, make a copy if you
	// want to modify it or store it for later use.
	@(link_name = "gst_event_parse_tag")
	event_parse_tag_c :: proc(event: ^Event, taglist: ^^TagList) ---
	// Parse a TOC @event and store the results in the given @toc and @updated locations.
	@(link_name = "gst_event_parse_toc")
	event_parse_toc_c :: proc(event: ^Event, toc: ^^Toc, updated: ^b32) ---
	// Parse a TOC select @event and store the results in the given @uid location.
	@(link_name = "gst_event_parse_toc_select")
	event_parse_toc_select_c :: proc(event: ^Event, uid: ^cstring) ---
	// Sets @flags on @event to give additional information about the reason for
	// the #GST_EVENT_GAP.
	@(link_name = "gst_event_set_gap_flags")
	event_set_gap_flags :: proc(event: ^Event, flags: GapFlags) ---
	// All streams that have the same group id are supposed to be played
	// together, i.e. all streams inside a container file should have the
	// same group id but different stream ids. The group id should change
	// each time the stream is started, resulting in different group ids
	// each time a file is played for example.
	//
	// Use gst_util_group_id_next() to get a new group id.
	@(link_name = "gst_event_set_group_id")
	event_set_group_id :: proc(event: ^Event, group_id: c.uint) ---
	// Set the running time offset of a event. See
	// gst_event_get_running_time_offset() for more information.
	//
	// MT safe.
	@(link_name = "gst_event_set_running_time_offset")
	event_set_running_time_offset :: proc(event: ^Event, offset: i64) ---
	// Sets a trickmode interval on a (writable) seek event. Elements
	// that support TRICKMODE_KEY_UNITS seeks SHOULD use this as the minimal
	// interval between each frame they may output.
	@(link_name = "gst_event_set_seek_trickmode_interval")
	event_set_seek_trickmode_interval :: proc(event: ^Event, interval: ClockTime) ---
	// Set the sequence number of a event.
	//
	// This function might be called by the creator of a event to indicate that the
	// event relates to other events or messages. See gst_event_get_seqnum() for
	// more information.
	//
	// MT safe.
	@(link_name = "gst_event_set_seqnum")
	event_set_seqnum :: proc(event: ^Event, seqnum: u32) ---
	// Set the @stream on the stream-start @event
	@(link_name = "gst_event_set_stream")
	event_set_stream :: proc(event: ^Event, stream: ^Stream) ---
	@(link_name = "gst_event_set_stream_flags")
	event_set_stream_flags :: proc(event: ^Event, flags: StreamFlags) ---
	// Get a writable version of the structure.
	@(link_name = "gst_event_writable_structure")
	event_writable_structure :: proc(event: ^Event) -> ^Structure ---
	@(link_name = "gst_id_str_get_type")
	id_str_get_type :: proc() -> c.size_t ---
	// Returns a newly heap allocated empty string.
	// return transfer: full, nullable: false
	@(link_name = "gst_id_str_new")
	id_str_new :: proc() -> ^IdStr ---
	@(link_name = "gst_id_str_as_str")
	id_str_as_str :: proc(s: ^IdStr) -> cstring ---
	// Clears @s and sets it to the empty string.
	@(link_name = "gst_id_str_clear")
	id_str_clear :: proc(s: ^IdStr) ---
	// Copies @s into newly allocated heap memory.
	// return transfer: full, nullable: false
	@(link_name = "gst_id_str_copy")
	id_str_copy :: proc(s: ^IdStr) -> ^IdStr ---
	// Copies @s into @d.
	@(link_name = "gst_id_str_copy_into")
	id_str_copy_into :: proc(d: ^IdStr, s: ^IdStr) ---
	// Frees @s. This should only be called for heap-allocated #GstIdStr.
	@(link_name = "gst_id_str_free")
	id_str_free :: proc(s: ^IdStr) ---
	// Returns the length of @s, exluding the NUL-terminator. This is equivalent to
	// calling `strcmp()` but potentially faster.
	@(link_name = "gst_id_str_get_len")
	id_str_get_len :: proc(s: ^IdStr) -> c.size_t ---
	// Initializes a (usually stack-allocated) id string @s. The newly-initialized
	// id string will contain an empty string by default as value.
	@(link_name = "gst_id_str_init")
	id_str_init :: proc(s: ^IdStr) ---
	// Compares @s1 and @s2 for equality.
	@(link_name = "gst_id_str_is_equal")
	id_str_is_equal :: proc(s1: ^IdStr, s2: ^IdStr) -> b32 ---
	// Compares @s1 and @s2 for equality.
	@(link_name = "gst_id_str_is_equal_to_str")
	id_str_is_equal_to_str :: proc(s1: ^IdStr, s2: cstring) -> b32 ---
	// Compares @s1 and @s2 with length @len for equality. @s2 does not have to be
	// NUL-terminated and @len should not include the NUL-terminator.
	//
	// This is generally faster than gst_id_str_is_equal_to_str() if the length is
	// already known.
	@(link_name = "gst_id_str_is_equal_to_str_with_len")
	id_str_is_equal_to_str_with_len :: proc(s1: ^IdStr, s2: cstring, len_: c.size_t) -> b32 ---
	// Moves @s into @d and resets @s.
	@(link_name = "gst_id_str_move")
	id_str_move :: proc(d: ^IdStr, s: ^IdStr) ---
	// Sets @s to the string @value.
	@(link_name = "gst_id_str_set")
	id_str_set :: proc(s: ^IdStr, value: cstring) ---
	// Sets @s to the string @value. @value needs to be valid for the remaining
	// lifetime of the process, e.g. has to be a static string.
	@(link_name = "gst_id_str_set_static_str")
	id_str_set_static_str :: proc(s: ^IdStr, value: cstring) ---
	// Sets @s to the string @value of length @len. @value needs to be valid for the
	// remaining lifetime of the process, e.g. has to be a static string.
	//
	// @value must be NUL-terminated and @len should not include the
	// NUL-terminator.
	@(link_name = "gst_id_str_set_static_str_with_len")
	id_str_set_static_str_with_len :: proc(s: ^IdStr, value: cstring, len_: c.size_t) ---
	// Sets @s to the string @value of length @len. @value does not have to be
	// NUL-terminated and @len should not include the NUL-terminator.
	@(link_name = "gst_id_str_set_with_len")
	id_str_set_with_len :: proc(s: ^IdStr, value: cstring, len_: c.size_t) ---
	@(link_name = "gst_iterator_get_type")
	iterator_get_type :: proc() -> c.size_t ---
	// This #GstIterator is a convenient iterator for the common
	// case where a #GstIterator needs to be returned but only
	// a single object has to be considered. This happens often
	// for the #GstPadIterIntLinkFunction.
	// return transfer: full, nullable: false
	@(link_name = "gst_iterator_new_single")
	iterator_new_single :: proc(type_: c.size_t, object: ^gobject.Value) -> ^Iterator ---
	// Copy the iterator and its state.
	// return transfer: full, nullable: false
	@(link_name = "gst_iterator_copy")
	iterator_copy :: proc(it: ^Iterator) -> ^Iterator ---
	// Create a new iterator from an existing iterator. The new iterator
	// will only return those elements that match the given compare function @func.
	// The first parameter that is passed to @func is the #GValue of the current
	// iterator element and the second parameter is @user_data. @func should
	// return 0 for elements that should be included in the filtered iterator.
	//
	// When this iterator is freed, @it will also be freed.
	// return transfer: full, nullable: false
	@(link_name = "gst_iterator_filter")
	iterator_filter :: proc(it: ^Iterator, func: glib.CompareFunc, user_data: ^gobject.Value) -> ^Iterator ---
	// Find the first element in @it that matches the compare function @func.
	// @func should return 0 when the element is found. The first parameter
	// to @func will be the current element of the iterator and the
	// second parameter will be @user_data.
	// The result will be stored in @elem if a result is found.
	//
	// The iterator will not be freed.
	//
	// This function will return %FALSE if an error happened to the iterator
	// or if the element wasn't found.
	@(link_name = "gst_iterator_find_custom")
	iterator_find_custom_c :: proc(it: ^Iterator, func: glib.CompareFunc, elem: ^gobject.Value, user_data: rawptr) -> b32 ---
	// Folds @func over the elements of @iter. That is to say, @func will be called
	// as @func (object, @ret, @user_data) for each object in @it. The normal use
	// of this procedure is to accumulate the results of operating on the objects in
	// @ret.
	//
	// This procedure can be used (and is used internally) to implement the
	// gst_iterator_foreach() and gst_iterator_find_custom() operations.
	//
	// The fold will proceed as long as @func returns %TRUE. When the iterator has no
	// more arguments, %GST_ITERATOR_DONE will be returned. If @func returns %FALSE,
	// the fold will stop, and %GST_ITERATOR_OK will be returned. Errors or resyncs
	// will cause fold to return %GST_ITERATOR_ERROR or %GST_ITERATOR_RESYNC as
	// appropriate.
	//
	// The iterator will not be freed.
	@(link_name = "gst_iterator_fold")
	iterator_fold :: proc(it: ^Iterator, func: IteratorFoldFunction, ret: ^gobject.Value, user_data: rawptr) -> IteratorResult ---
	// Iterate over all element of @it and call the given function @func for
	// each element.
	@(link_name = "gst_iterator_foreach")
	iterator_foreach :: proc(it: ^Iterator, func: IteratorForeachFunction, user_data: rawptr) -> IteratorResult ---
	// Free the iterator.
	//
	// MT safe.
	@(link_name = "gst_iterator_free")
	iterator_free :: proc(it: ^Iterator) ---
	// Get the next item from the iterator in @elem.
	//
	// Only when this function returns %GST_ITERATOR_OK, @elem will contain a valid
	// value. @elem must have been initialized to the type of the iterator or
	// initialized to zeroes with g_value_unset(). The caller is responsible for
	// unsetting or resetting @elem with g_value_unset() or g_value_reset()
	// after usage.
	//
	// When this function returns %GST_ITERATOR_DONE, no more elements can be
	// retrieved from @it.
	//
	// A return value of %GST_ITERATOR_RESYNC indicates that the element list was
	// concurrently updated. The user of @it should call gst_iterator_resync() to
	// get the newly updated list.
	//
	// A return value of %GST_ITERATOR_ERROR indicates an unrecoverable fatal error.
	@(link_name = "gst_iterator_next")
	iterator_next_c :: proc(it: ^Iterator, elem: ^gobject.Value) -> IteratorResult ---
	// Pushes @other iterator onto @it. All calls performed on @it are
	// forwarded to @other. If @other returns %GST_ITERATOR_DONE, it is
	// popped again and calls are handled by @it again.
	//
	// This function is mainly used by objects implementing the iterator
	// next function to recurse into substructures.
	//
	// When gst_iterator_resync() is called on @it, @other will automatically be
	// popped.
	//
	// MT safe.
	@(link_name = "gst_iterator_push")
	iterator_push :: proc(it: ^Iterator, other: ^Iterator) ---
	// Resync the iterator. this function is mostly called
	// after gst_iterator_next() returned %GST_ITERATOR_RESYNC.
	//
	// When an iterator was pushed on @it, it will automatically be popped again
	// with this function.
	//
	// MT safe.
	@(link_name = "gst_iterator_resync")
	iterator_resync :: proc(it: ^Iterator) ---
	// Free the logging context, clearing all tracked messages.
	@(link_name = "gst_log_context_free")
	log_context_free :: proc(ctx: ^LogContext) ---
	// Resets the logging context, clearing all tracked messages.
	@(link_name = "gst_log_context_reset")
	log_context_reset :: proc(ctx: ^LogContext) ---
	// Release the memory obtained with gst_memory_map()
	@(link_name = "gst_map_info_clear")
	map_info_clear :: proc(info: ^MapInfo) ---
	// return transfer: none, nullable: true
	@(link_name = "gst_map_info_get_data")
	map_info_get_data_c :: proc(info: ^MapInfo, size: ^c.size_t) -> [^]u8 ---
	// Initializes @info.
	@(link_name = "gst_map_info_init")
	map_info_init :: proc(info: ^MapInfo) ---
	@(link_name = "gst_memory_get_type")
	memory_get_type :: proc() -> c.size_t ---
	// Allocate a new memory block that wraps the given @data.
	//
	// The prefix/padding must be filled with 0 if @flags contains
	// #GST_MEMORY_FLAG_ZERO_PREFIXED and #GST_MEMORY_FLAG_ZERO_PADDED respectively.
	// return transfer: full, nullable: true
	@(link_name = "gst_memory_new_wrapped")
	memory_new_wrapped_c :: proc(flags: MemoryFlags, data: [^]u8, maxsize: c.size_t, offset: c.size_t, size: c.size_t, user_data: rawptr, notify: glib.DestroyNotify) -> ^Memory ---
	// Return a copy of @size bytes from @mem starting from @offset. This copy is
	// guaranteed to be writable. @size can be set to -1 to return a copy
	// from @offset to the end of the memory region.
	// return transfer: full, nullable: true
	@(link_name = "gst_memory_copy")
	memory_copy :: proc(mem: ^Memory, offset: c.ssize_t, size: c.ssize_t) -> ^Memory ---
	// Get the current @size, @offset and @maxsize of @mem.
	@(link_name = "gst_memory_get_sizes")
	memory_get_sizes_c :: proc(mem: ^Memory, offset: ^c.size_t, maxsize: ^c.size_t) -> c.size_t ---
	// Check if @mem1 and mem2 share the memory with a common parent memory object
	// and that the memory is contiguous.
	//
	// If this is the case, the memory of @mem1 and @mem2 can be merged
	// efficiently by performing gst_memory_share() on the parent object from
	// the returned @offset.
	@(link_name = "gst_memory_is_span")
	memory_is_span_c :: proc(mem1: ^Memory, mem2: ^Memory, offset: ^c.size_t) -> b32 ---
	// Check if @mem if allocated with an allocator for @mem_type.
	@(link_name = "gst_memory_is_type")
	memory_is_type :: proc(mem: ^Memory, mem_type: cstring) -> b32 ---
	// Tests if you can safely modify @memory. It is only safe to modify memory when
	// there is only one owner of the memory - ie, the object is writable.
	@(link_name = "gst_memory_is_writable")
	memory_is_writable :: proc(memory: ^Memory) -> b32 ---
	// Create a #GstMemory object that is mapped with @flags. If @mem is mappable
	// with @flags, this function returns the mapped @mem directly. Otherwise a
	// mapped copy of @mem is returned.
	//
	// This function takes ownership of old @mem and returns a reference to a new
	// #GstMemory.
	// return transfer: full, nullable: true
	@(link_name = "gst_memory_make_mapped")
	memory_make_mapped_c :: proc(mem: ^Memory, info: ^MapInfo, flags: MapFlags) -> ^Memory ---
	// Returns a writable copy of @memory.
	//
	// If there is only one reference count on @memory, the caller must be the owner,
	// and so this function will return the memory object unchanged. If on the other
	// hand there is more than one reference on the object, a new memory object will
	// be returned. The caller's reference on @memory will be removed, and instead the
	// caller will own a reference to the returned object.
	//
	// In short, this function unrefs the memory in the argument and refs the memory
	// that it returns. Don't access the argument after calling this function. See
	// also: gst_memory_ref().
	// return transfer: full, nullable: false
	@(link_name = "gst_memory_make_writable")
	memory_make_writable :: proc(memory: ^Memory) -> ^Memory ---
	// Fill @info with the pointer and sizes of the memory in @mem that can be
	// accessed according to @flags.
	//
	// This function can return %FALSE for various reasons:
	// - the memory backed by @mem is not accessible with the given @flags.
	// - the memory was already mapped with a different mapping.
	//
	// @info and its contents remain valid for as long as @mem is valid and
	// until gst_memory_unmap() is called.
	//
	// For each gst_memory_map() call, a corresponding gst_memory_unmap() call
	// should be done.
	@(link_name = "gst_memory_map")
	memory_map_c :: proc(mem: ^Memory, info: ^MapInfo, flags: MapFlags) -> b32 ---
	// Resize the memory region. @mem should be writable and offset + size should be
	// less than the maxsize of @mem.
	//
	// #GST_MEMORY_FLAG_ZERO_PREFIXED and #GST_MEMORY_FLAG_ZERO_PADDED will be
	// cleared when offset or padding is increased respectively.
	@(link_name = "gst_memory_resize")
	memory_resize :: proc(mem: ^Memory, offset: c.ssize_t, size: c.size_t) ---
	// Return a shared copy of @size bytes from @mem starting from @offset. No
	// memory copy is performed and the memory region is simply shared. The result
	// is guaranteed to be non-writable. @size can be set to -1 to return a shared
	// copy from @offset to the end of the memory region.
	// return transfer: full, nullable: false
	@(link_name = "gst_memory_share")
	memory_share :: proc(mem: ^Memory, offset: c.ssize_t, size: c.ssize_t) -> ^Memory ---
	// Release the memory obtained with gst_memory_map()
	@(link_name = "gst_memory_unmap")
	memory_unmap :: proc(mem: ^Memory, info: ^MapInfo) ---
	@(link_name = "gst_message_get_type")
	message_get_type :: proc() -> c.size_t ---
	// Create a new application-typed message. GStreamer will never create these
	// messages; they are a gift from us to you. Enjoy.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_application")
	message_new_application :: proc(src: ^Object, structure: ^Structure) -> ^Message ---
	// The message is posted when elements completed an ASYNC state change.
	// @running_time contains the time of the desired running_time when this
	// elements goes to PLAYING. A value of #GST_CLOCK_TIME_NONE for @running_time
	// means that the element has no clock interaction and thus doesn't care about
	// the running_time of the pipeline.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_async_done")
	message_new_async_done :: proc(src: ^Object, running_time: ClockTime) -> ^Message ---
	// This message is posted by elements when they start an ASYNC state change.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_async_start")
	message_new_async_start :: proc(src: ^Object) -> ^Message ---
	// Create a new buffering message. This message can be posted by an element that
	// needs to buffer data before it can continue processing. @percent should be a
	// value between 0 and 100. A value of 100 means that the buffering completed.
	//
	// When @percent is < 100 the application should PAUSE a PLAYING pipeline. When
	// @percent is 100, the application can set the pipeline (back) to PLAYING.
	// The application must be prepared to receive BUFFERING messages in the
	// PREROLLING state and may only set the pipeline to PLAYING after receiving a
	// message with @percent set to 100, which can happen after the pipeline
	// completed prerolling.
	//
	// MT safe.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_buffering")
	message_new_buffering :: proc(src: ^Object, percent: c.int) -> ^Message ---
	// Create a clock lost message. This message is posted whenever the
	// clock is not valid anymore.
	//
	// If this message is posted by the pipeline, the pipeline will
	// select a new clock again when it goes to PLAYING. It might therefore
	// be needed to set the pipeline to PAUSED and PLAYING again.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_clock_lost")
	message_new_clock_lost :: proc(src: ^Object, clock: ^Clock) -> ^Message ---
	// Create a clock provide message. This message is posted whenever an
	// element is ready to provide a clock or lost its ability to provide
	// a clock (maybe because it paused or became EOS).
	//
	// This message is mainly used internally to manage the clock
	// selection.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_clock_provide")
	message_new_clock_provide :: proc(src: ^Object, clock: ^Clock, ready: b32) -> ^Message ---
	// Create a new custom-typed message. This can be used for anything not
	// handled by other message-specific functions to pass a message to the
	// app. The structure field can be %NULL.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_custom")
	message_new_custom :: proc(type_: MessageType, src: ^Object, structure: ^Structure) -> ^Message ---
	// Creates a new device-added message. The device-added message is produced by
	// #GstDeviceProvider or a #GstDeviceMonitor. They announce the appearance
	// of monitored devices.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_device_added")
	message_new_device_added :: proc(src: ^Object, device: ^Device) -> ^Message ---
	// Creates a new device-changed message. The device-changed message is produced
	// by #GstDeviceProvider or a #GstDeviceMonitor. They announce that a device
	// properties has changed and @device represent the new modified version of @changed_device.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_device_changed")
	message_new_device_changed :: proc(src: ^Object, device: ^Device, changed_device: ^Device) -> ^Message ---
	// Creates a new device-monitor-started message. The device-monitor-started
	// message is produced by a #GstDeviceMonitor once it has started probing
	// devices. It does not indicate whether any #GstDeviceProvider instances
	// support monitoring at all, only whether at least one was able to start
	// probing.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_device_monitor_started")
	message_new_device_monitor_started :: proc(src: ^Object, success: b32) -> ^Message ---
	// Creates a new device-removed message. The device-removed message is produced
	// by #GstDeviceProvider or a #GstDeviceMonitor. They announce the
	// disappearance of monitored devices.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_device_removed")
	message_new_device_removed :: proc(src: ^Object, device: ^Device) -> ^Message ---
	// Create a new duration changed message. This message is posted by elements
	// that know the duration of a stream when the duration changes. This message
	// is received by bins and is used to calculate the total duration of a
	// pipeline.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_duration_changed")
	message_new_duration_changed :: proc(src: ^Object) -> ^Message ---
	// Create a new element-specific message. This is meant as a generic way of
	// allowing one-way communication from an element to an application, for example
	// "the firewire cable was unplugged". The format of the message should be
	// documented in the element's documentation. The structure field can be %NULL.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_element")
	message_new_element :: proc(src: ^Object, structure: ^Structure) -> ^Message ---
	// Create a new eos message. This message is generated and posted in
	// the sink elements of a GstBin. The bin will only forward the EOS
	// message to the application if all sinks have posted an EOS message.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_eos")
	message_new_eos :: proc(src: ^Object) -> ^Message ---
	// Create a new error message. The message will copy @error and
	// @debug. This message is posted by element when a fatal event
	// occurred. The pipeline will probably (partially) stop. The application
	// receiving this message should stop the pipeline.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_error")
	message_new_error :: proc(src: ^Object, error_: ^glib.Error, debug: cstring) -> ^Message ---
	// Create a new error message. The message will copy @error and
	// @debug. This message is posted by element when a fatal event
	// occurred. The pipeline will probably (partially) stop. The application
	// receiving this message should stop the pipeline.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_error_with_details")
	message_new_error_with_details :: proc(src: ^Object, error_: ^glib.Error, debug: cstring, details: ^Structure) -> ^Message ---
	// This message is posted when an element has a new local #GstContext.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_have_context")
	message_new_have_context :: proc(src: ^Object, context_: ^Context) -> ^Message ---
	// Create a new info message. The message will make copies of @error and
	// @debug.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_info")
	message_new_info :: proc(src: ^Object, error_: ^glib.Error, debug: cstring) -> ^Message ---
	// Create a new info message. The message will make copies of @error and
	// @debug.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_info_with_details")
	message_new_info_with_details :: proc(src: ^Object, error_: ^glib.Error, debug: cstring, details: ^Structure) -> ^Message ---
	// Creates a new instant-rate-request message. Elements handling the
	// instant-rate-change event must post this message. The message is
	// handled at the pipeline, and allows the pipeline to select the
	// running time when the rate change should happen and to send an
	// @GST_EVENT_INSTANT_RATE_SYNC_TIME event to notify the elements
	// in the pipeline.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_instant_rate_request")
	message_new_instant_rate_request :: proc(src: ^Object, rate_multiplier: c.double) -> ^Message ---
	// This message can be posted by elements when their latency requirements have
	// changed.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_latency")
	message_new_latency :: proc(src: ^Object) -> ^Message ---
	// This message is posted when an element needs a specific #GstContext.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_need_context")
	message_new_need_context :: proc(src: ^Object, context_type: cstring) -> ^Message ---
	// Create a new clock message. This message is posted whenever the
	// pipeline selects a new clock for the pipeline.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_new_clock")
	message_new_new_clock :: proc(src: ^Object, clock: ^Clock) -> ^Message ---
	// Progress messages are posted by elements when they use an asynchronous task
	// to perform actions triggered by a state change.
	//
	// @code contains a well defined string describing the action.
	// @text should contain a user visible string detailing the current action.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_progress")
	message_new_progress :: proc(src: ^Object, type_: ProgressType, code: cstring, text: cstring) -> ^Message ---
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_property_notify")
	message_new_property_notify :: proc(src: ^Object, property_name: cstring, val: ^gobject.Value) -> ^Message ---
	// A QOS message is posted on the bus whenever an element decides to drop a
	// buffer because of QoS reasons or whenever it changes its processing strategy
	// because of QoS reasons (quality adjustments such as processing at lower
	// accuracy).
	//
	// This message can be posted by an element that performs synchronisation against the
	// clock (live) or it could be dropped by an element that performs QoS because of QOS
	// events received from a downstream element (!live).
	//
	// @running_time, @stream_time, @timestamp, @duration should be set to the
	// respective running-time, stream-time, timestamp and duration of the (dropped)
	// buffer that generated the QoS event. Values can be left to
	// GST_CLOCK_TIME_NONE when unknown.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_qos")
	message_new_qos :: proc(src: ^Object, live: b32, running_time: u64, stream_time: u64, timestamp: u64, duration: u64) -> ^Message ---
	// Creates a new redirect message and adds a new entry to it. Redirect messages
	// are posted when an element detects that the actual data has to be retrieved
	// from a different location. This is useful if such a redirection cannot be
	// handled inside a source element, for example when HTTP 302/303 redirects
	// return a non-HTTP URL.
	//
	// The redirect message can hold multiple entries. The first one is added
	// when the redirect message is created, with the given location, tag_list,
	// entry_struct arguments. Use gst_message_add_redirect_entry() to add more
	// entries.
	//
	// Each entry has a location, a tag list, and a structure. All of these are
	// optional. The tag list and structure are useful for additional metadata,
	// such as bitrate statistics for the given location.
	//
	// By default, message recipients should treat entries in the order they are
	// stored. The recipient should therefore try entry \#0 first, and if this
	// entry is not acceptable or working, try entry \#1 etc. Senders must make
	// sure that they add entries in this order. However, recipients are free to
	// ignore the order and pick an entry that is "best" for them. One example
	// would be a recipient that scans the entries for the one with the highest
	// bitrate tag.
	//
	// The specified location string is copied. However, ownership over the tag
	// list and structure are transferred to the message.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_redirect")
	message_new_redirect :: proc(src: ^Object, location: cstring, tag_list: ^TagList, entry_struct: ^Structure) -> ^Message ---
	// This message can be posted by elements when they want to have their state
	// changed. A typical use case would be an audio server that wants to pause the
	// pipeline because a higher priority stream is being played.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_request_state")
	message_new_request_state :: proc(src: ^Object, state: State) -> ^Message ---
	// This message is posted when the pipeline running-time should be reset to
	// @running_time, like after a flushing seek.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_reset_time")
	message_new_reset_time :: proc(src: ^Object, running_time: ClockTime) -> ^Message ---
	// Create a new segment done message. This message is posted by elements that
	// finish playback of a segment as a result of a segment seek. This message
	// is received by the application after all elements that posted a segment_start
	// have posted the segment_done.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_segment_done")
	message_new_segment_done :: proc(src: ^Object, format: Format, position: i64) -> ^Message ---
	// Create a new segment message. This message is posted by elements that
	// start playback of a segment as a result of a segment seek. This message
	// is not received by the application but is used for maintenance reasons in
	// container elements.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_segment_start")
	message_new_segment_start :: proc(src: ^Object, format: Format, position: i64) -> ^Message ---
	// Create a state change message. This message is posted whenever an element
	// changed its state.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_state_changed")
	message_new_state_changed :: proc(src: ^Object, oldstate: State, newstate: State, pending: State) -> ^Message ---
	// Create a state dirty message. This message is posted whenever an element
	// changed its state asynchronously and is used internally to update the
	// states of container objects.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_state_dirty")
	message_new_state_dirty :: proc(src: ^Object) -> ^Message ---
	// This message is posted by elements when they complete a part, when @intermediate set
	// to %TRUE, or a complete step operation.
	//
	// @duration will contain the amount of time (in GST_FORMAT_TIME) of the stepped
	// @amount of media in format @format.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_step_done")
	message_new_step_done :: proc(src: ^Object, format: Format, amount: u64, rate: c.double, flush: b32, intermediate: b32, duration: u64, eos: b32) -> ^Message ---
	// This message is posted by elements when they accept or activate a new step
	// event for @amount in @format.
	//
	// @active is set to %FALSE when the element accepted the new step event and has
	// queued it for execution in the streaming threads.
	//
	// @active is set to %TRUE when the element has activated the step operation and
	// is now ready to start executing the step in the streaming thread. After this
	// message is emitted, the application can queue a new step operation in the
	// element.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_step_start")
	message_new_step_start :: proc(src: ^Object, active: b32, format: Format, amount: u64, rate: c.double, flush: b32, intermediate: b32) -> ^Message ---
	// Creates a new stream-collection message. The message is used to announce new
	// #GstStreamCollection
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_stream_collection")
	message_new_stream_collection :: proc(src: ^Object, collection: ^StreamCollection) -> ^Message ---
	// Create a new stream_start message. This message is generated and posted in
	// the sink elements of a GstBin. The bin will only forward the STREAM_START
	// message to the application if all sinks have posted an STREAM_START message.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_stream_start")
	message_new_stream_start :: proc(src: ^Object) -> ^Message ---
	// Create a new stream status message. This message is posted when a streaming
	// thread is created/destroyed or when the state changed.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_stream_status")
	message_new_stream_status :: proc(src: ^Object, type_: StreamStatusType, owner: ^Element) -> ^Message ---
	// Creates a new steams-selected message. The message is used to announce
	// that an array of streams has been selected. This is generally in response
	// to a #GST_EVENT_SELECT_STREAMS event, or when an element (such as decodebin3)
	// makes an initial selection of streams.
	//
	// The message also contains the #GstStreamCollection to which the various streams
	// belong to.
	//
	// Users of gst_message_new_streams_selected() can add the selected streams with
	// gst_message_streams_selected_add().
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_streams_selected")
	message_new_streams_selected :: proc(src: ^Object, collection: ^StreamCollection) -> ^Message ---
	// Create a new structure change message. This message is posted when the
	// structure of a pipeline is in the process of being changed, for example
	// when pads are linked or unlinked.
	//
	// @src should be the sinkpad that unlinked or linked.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_structure_change")
	message_new_structure_change :: proc(src: ^Object, type_: StructureChangeType, owner: ^Element, busy: b32) -> ^Message ---
	// Create a new tag message. The message will take ownership of the tag list.
	// The message is posted by elements that discovered a new taglist.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_tag")
	message_new_tag :: proc(src: ^Object, tag_list: ^TagList) -> ^Message ---
	// Create a new TOC message. The message is posted by elements
	// that discovered or updated a TOC.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_toc")
	message_new_toc :: proc(src: ^Object, toc: ^Toc, updated: b32) -> ^Message ---
	// Create a new warning message. The message will make copies of @error and
	// @debug.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_warning")
	message_new_warning :: proc(src: ^Object, error_: ^glib.Error, debug: cstring) -> ^Message ---
	// Create a new warning message. The message will make copies of @error and
	// @debug.
	// return transfer: full, nullable: false
	@(link_name = "gst_message_new_warning_with_details")
	message_new_warning_with_details :: proc(src: ^Object, error_: ^glib.Error, debug: cstring, details: ^Structure) -> ^Message ---
	// Creates and appends a new entry.
	//
	// The specified location string is copied. However, ownership over the tag
	// list and structure are transferred to the message.
	@(link_name = "gst_message_add_redirect_entry")
	message_add_redirect_entry :: proc(message: ^Message, location: cstring, tag_list: ^TagList, entry_struct: ^Structure) ---
	// Returns the optional details structure of the message. May be NULL if none.
	//
	// The returned structure must not be freed.
	// return transfer: none, nullable: true
	@(link_name = "gst_message_get_details")
	message_get_details :: proc(message: ^Message) -> ^Structure ---
	@(link_name = "gst_message_get_num_redirect_entries")
	message_get_num_redirect_entries :: proc(message: ^Message) -> c.size_t ---
	// Retrieve the sequence number of a message.
	//
	// Messages have ever-incrementing sequence numbers, which may also be set
	// explicitly via gst_message_set_seqnum(). Sequence numbers are typically used
	// to indicate that a message corresponds to some other set of messages or
	// events, for example a SEGMENT_DONE message corresponding to a SEEK event. It
	// is considered good practice to make this correspondence when possible, though
	// it is not required.
	//
	// Note that events and messages share the same sequence number incrementor;
	// two events or messages will never have the same sequence number unless
	// that correspondence was made explicitly.
	@(link_name = "gst_message_get_seqnum")
	message_get_seqnum :: proc(message: ^Message) -> u32 ---
	// Extracts the object managing the streaming thread from @message.
	// return transfer: none, nullable: true
	@(link_name = "gst_message_get_stream_status_object")
	message_get_stream_status_object :: proc(message: ^Message) -> ^gobject.Value ---
	// Access the structure of the message.
	// return transfer: none, nullable: true
	@(link_name = "gst_message_get_structure")
	message_get_structure :: proc(message: ^Message) -> ^Structure ---
	// Checks if @message has the given @name. This function is usually used to
	// check the name of a custom message.
	@(link_name = "gst_message_has_name")
	message_has_name :: proc(message: ^Message, name: cstring) -> b32 ---
	// Tests if you can safely modify @message. It is only safe to modify message when
	// there is only one owner of the message - ie, the object is writable.
	@(link_name = "gst_message_is_writable")
	message_is_writable :: proc(message: ^Message) -> b32 ---
	// Returns a writable copy of @message.
	//
	// If there is only one reference count on @message, the caller must be the owner,
	// and so this function will return the message object unchanged. If on the other
	// hand there is more than one reference on the object, a new message object will
	// be returned. The caller's reference on @message will be removed, and instead the
	// caller will own a reference to the returned object.
	//
	// In short, this function unrefs the message in the argument and refs the message
	// that it returns. Don't access the argument after calling this function. See
	// also: gst_message_ref().
	// return transfer: full, nullable: false
	@(link_name = "gst_message_make_writable")
	message_make_writable :: proc(message: ^Message) -> ^Message ---
	// Extract the running_time from the async_done message.
	//
	// MT safe.
	@(link_name = "gst_message_parse_async_done")
	message_parse_async_done_c :: proc(message: ^Message, running_time: ^ClockTime) ---
	// Extracts the buffering percent from the GstMessage. see also
	// gst_message_new_buffering().
	//
	// MT safe.
	@(link_name = "gst_message_parse_buffering")
	message_parse_buffering_c :: proc(message: ^Message, percent: ^c.int) ---
	// Extracts the buffering stats values from @message.
	@(link_name = "gst_message_parse_buffering_stats")
	message_parse_buffering_stats_c :: proc(message: ^Message, mode: ^BufferingMode, avg_in: ^c.int, avg_out: ^c.int, buffering_left: ^i64) ---
	// Extracts the lost clock from the GstMessage.
	// The clock object returned remains valid until the message is freed.
	//
	// MT safe.
	@(link_name = "gst_message_parse_clock_lost")
	message_parse_clock_lost_c :: proc(message: ^Message, clock: ^^Clock) ---
	// Extracts the clock and ready flag from the GstMessage.
	// The clock object returned remains valid until the message is freed.
	//
	// MT safe.
	@(link_name = "gst_message_parse_clock_provide")
	message_parse_clock_provide_c :: proc(message: ^Message, clock: ^^Clock, ready: ^b32) ---
	// Parse a context type from an existing GST_MESSAGE_NEED_CONTEXT message.
	@(link_name = "gst_message_parse_context_type")
	message_parse_context_type_c :: proc(message: ^Message, context_type: ^cstring) -> b32 ---
	// Parses a device-added message. The device-added message is produced by
	// #GstDeviceProvider or a #GstDeviceMonitor. It announces the appearance
	// of monitored devices.
	@(link_name = "gst_message_parse_device_added")
	message_parse_device_added_c :: proc(message: ^Message, device: ^^Device) ---
	// Parses a device-changed message. The device-changed message is produced by
	// #GstDeviceProvider or a #GstDeviceMonitor. It announces the
	// disappearance of monitored devices. * It announce that a device properties has
	// changed and @device represents the new modified version of @changed_device.
	@(link_name = "gst_message_parse_device_changed")
	message_parse_device_changed_c :: proc(message: ^Message, device: ^^Device, changed_device: ^^Device) ---
	// Parses a device-monitor-started message. The device-monitor-started message
	// is produced by a #GstDeviceMonitor once at least one #GstDeviceProvider
	// successfully starts probing.
	@(link_name = "gst_message_parse_device_monitor_started")
	message_parse_device_monitor_started_c :: proc(message: ^Message, success: ^b32) ---
	// Parses a device-removed message. The device-removed message is produced by
	// #GstDeviceProvider or a #GstDeviceMonitor. It announces the
	// disappearance of monitored devices.
	@(link_name = "gst_message_parse_device_removed")
	message_parse_device_removed_c :: proc(message: ^Message, device: ^^Device) ---
	// Extracts the GError and debug string from the GstMessage. The values returned
	// in the output arguments are copies; the caller must free them when done.
	//
	// Typical usage of this function might be:
	// |[<!-- language="C" -->
	//   ...
	//   switch (GST_MESSAGE_TYPE (msg)) {
	//     case GST_MESSAGE_ERROR: {
	//       GError *err = NULL;
	//       gchar *dbg_info = NULL;
	//
	//       gst_message_parse_error (msg, &err, &dbg_info);
	//       g_printerr ("ERROR from element %s: %s\n",
	//           GST_OBJECT_NAME (msg->src), err->message);
	//       g_printerr ("Debugging info: %s\n", (dbg_info) ? dbg_info : "none");
	//       g_error_free (err);
	//       g_free (dbg_info);
	//       break;
	//     }
	//     ...
	//   }
	//   ...
	// ]|
	//
	// MT safe.
	@(link_name = "gst_message_parse_error")
	message_parse_error_c :: proc(message: ^Message, gerror: ^^glib.Error, debug: ^cstring) ---
	// Returns the optional details structure, may be NULL if none.
	// The returned structure must not be freed.
	@(link_name = "gst_message_parse_error_details")
	message_parse_error_details_c :: proc(message: ^Message, structure: ^^Structure) ---
	// Returns the details structure if present or will create one if not present.
	// The returned structure must not be freed.
	@(link_name = "gst_message_parse_error_writable_details")
	message_parse_error_writable_details_c :: proc(message: ^Message, structure: ^^Structure) ---
	// Extract the group from the STREAM_START message.
	@(link_name = "gst_message_parse_group_id")
	message_parse_group_id_c :: proc(message: ^Message, group_id: ^c.uint) -> b32 ---
	// Extract the context from the HAVE_CONTEXT message.
	//
	// MT safe.
	@(link_name = "gst_message_parse_have_context")
	message_parse_have_context_c :: proc(message: ^Message, context_: ^^Context) ---
	// Extracts the GError and debug string from the GstMessage. The values returned
	// in the output arguments are copies; the caller must free them when done.
	//
	// MT safe.
	@(link_name = "gst_message_parse_info")
	message_parse_info_c :: proc(message: ^Message, gerror: ^^glib.Error, debug: ^cstring) ---
	// Returns the optional details structure, may be NULL if none
	// The returned structure must not be freed.
	@(link_name = "gst_message_parse_info_details")
	message_parse_info_details_c :: proc(message: ^Message, structure: ^^Structure) ---
	// Returns the details structure if present or will create one if not present.
	// The returned structure must not be freed.
	@(link_name = "gst_message_parse_info_writable_details")
	message_parse_info_writable_details_c :: proc(message: ^Message, structure: ^^Structure) ---
	// Parses the rate_multiplier from the instant-rate-request message.
	@(link_name = "gst_message_parse_instant_rate_request")
	message_parse_instant_rate_request_c :: proc(message: ^Message, rate_multiplier: ^c.double) ---
	// Extracts the new clock from the GstMessage.
	// The clock object returned remains valid until the message is freed.
	//
	// MT safe.
	@(link_name = "gst_message_parse_new_clock")
	message_parse_new_clock_c :: proc(message: ^Message, clock: ^^Clock) ---
	// Parses the progress @type, @code and @text.
	@(link_name = "gst_message_parse_progress")
	message_parse_progress_c :: proc(message: ^Message, type_: ^ProgressType, code: ^cstring, text: ^cstring) ---
	// Parses a property-notify message. These will be posted on the bus only
	// when set up with gst_element_add_property_notify_watch() or
	// gst_element_add_property_deep_notify_watch().
	@(link_name = "gst_message_parse_property_notify")
	message_parse_property_notify_c :: proc(message: ^Message, object: ^^Object, property_name: ^cstring, property_value: ^^gobject.Value) ---
	// Extract the timestamps and live status from the QoS message.
	//
	// The returned values give the running_time, stream_time, timestamp and
	// duration of the dropped buffer. Values of GST_CLOCK_TIME_NONE mean unknown
	// values.
	//
	// MT safe.
	@(link_name = "gst_message_parse_qos")
	message_parse_qos_c :: proc(message: ^Message, live: ^b32, running_time: ^u64, stream_time: ^u64, timestamp: ^u64, duration: ^u64) ---
	// Extract the QoS stats representing the history of the current continuous
	// pipeline playback period.
	//
	// When @format is @GST_FORMAT_UNDEFINED both @dropped and @processed are
	// invalid. Values of -1 for either @processed or @dropped mean unknown values.
	//
	// MT safe.
	@(link_name = "gst_message_parse_qos_stats")
	message_parse_qos_stats_c :: proc(message: ^Message, format: ^Format, processed: ^u64, dropped: ^u64) ---
	// Extract the QoS values that have been calculated/analysed from the QoS data
	//
	// MT safe.
	@(link_name = "gst_message_parse_qos_values")
	message_parse_qos_values_c :: proc(message: ^Message, jitter: ^i64, proportion: ^c.double, quality: ^c.int) ---
	// Parses the location and/or structure from the entry with the given index.
	// The index must be between 0 and gst_message_get_num_redirect_entries() - 1.
	// Returned pointers are valid for as long as this message exists.
	@(link_name = "gst_message_parse_redirect_entry")
	message_parse_redirect_entry_c :: proc(message: ^Message, entry_index: c.size_t, location: ^cstring, tag_list: ^^TagList, entry_struct: ^^Structure) ---
	// Extract the requested state from the request_state message.
	//
	// MT safe.
	@(link_name = "gst_message_parse_request_state")
	message_parse_request_state_c :: proc(message: ^Message, state: ^State) ---
	// Extract the running-time from the RESET_TIME message.
	//
	// MT safe.
	@(link_name = "gst_message_parse_reset_time")
	message_parse_reset_time_c :: proc(message: ^Message, running_time: ^ClockTime) ---
	// Extracts the position and format from the segment done message.
	//
	// MT safe.
	@(link_name = "gst_message_parse_segment_done")
	message_parse_segment_done_c :: proc(message: ^Message, format: ^Format, position: ^i64) ---
	// Extracts the position and format from the segment start message.
	//
	// MT safe.
	@(link_name = "gst_message_parse_segment_start")
	message_parse_segment_start_c :: proc(message: ^Message, format: ^Format, position: ^i64) ---
	// Extracts the old and new states from the GstMessage.
	//
	// Typical usage of this function might be:
	// |[<!-- language="C" -->
	//   ...
	//   switch (GST_MESSAGE_TYPE (msg)) {
	//     case GST_MESSAGE_STATE_CHANGED: {
	//       GstState old_state, new_state;
	//
	//       gst_message_parse_state_changed (msg, &old_state, &new_state, NULL);
	//       g_print ("Element %s changed state from %s to %s.\n",
	//           GST_OBJECT_NAME (msg->src),
	//           gst_state_get_name (old_state),
	//           gst_state_get_name (new_state));
	//       break;
	//     }
	//     ...
	//   }
	//   ...
	// ]|
	//
	// MT safe.
	@(link_name = "gst_message_parse_state_changed")
	message_parse_state_changed_c :: proc(message: ^Message, oldstate: ^State, newstate: ^State, pending: ^State) ---
	// Extract the values the step_done message.
	//
	// MT safe.
	@(link_name = "gst_message_parse_step_done")
	message_parse_step_done_c :: proc(message: ^Message, format: ^Format, amount: ^u64, rate: ^c.double, flush: ^b32, intermediate: ^b32, duration: ^u64, eos: ^b32) ---
	// Extract the values from step_start message.
	//
	// MT safe.
	@(link_name = "gst_message_parse_step_start")
	message_parse_step_start_c :: proc(message: ^Message, active: ^b32, format: ^Format, amount: ^u64, rate: ^c.double, flush: ^b32, intermediate: ^b32) ---
	// Parses a stream-collection message.
	@(link_name = "gst_message_parse_stream_collection")
	message_parse_stream_collection_c :: proc(message: ^Message, collection: ^^StreamCollection) ---
	// Extracts the stream status type and owner the GstMessage. The returned
	// owner remains valid for as long as the reference to @message is valid and
	// should thus not be unreffed.
	//
	// MT safe.
	@(link_name = "gst_message_parse_stream_status")
	message_parse_stream_status_c :: proc(message: ^Message, type_: ^StreamStatusType, owner: ^^Element) ---
	// Parses a streams-selected message.
	@(link_name = "gst_message_parse_streams_selected")
	message_parse_streams_selected_c :: proc(message: ^Message, collection: ^^StreamCollection) ---
	// Extracts the change type and completion status from the GstMessage.
	//
	// MT safe.
	@(link_name = "gst_message_parse_structure_change")
	message_parse_structure_change_c :: proc(message: ^Message, type_: ^StructureChangeType, owner: ^^Element, busy: ^b32) ---
	// Extracts the tag list from the GstMessage. The tag list returned in the
	// output argument is a copy; the caller must free it when done.
	//
	// Typical usage of this function might be:
	// |[<!-- language="C" -->
	//   ...
	//   switch (GST_MESSAGE_TYPE (msg)) {
	//     case GST_MESSAGE_TAG: {
	//       GstTagList *tags = NULL;
	//
	//       gst_message_parse_tag (msg, &tags);
	//       g_print ("Got tags from element %s\n", GST_OBJECT_NAME (msg->src));
	//       handle_tags (tags);
	//       gst_tag_list_unref (tags);
	//       break;
	//     }
	//     ...
	//   }
	//   ...
	// ]|
	//
	// MT safe.
	@(link_name = "gst_message_parse_tag")
	message_parse_tag_c :: proc(message: ^Message, tag_list: ^^TagList) ---
	// Extract the TOC from the #GstMessage. The TOC returned in the
	// output argument is a copy; the caller must free it with
	// gst_toc_unref() when done.
	//
	// MT safe.
	@(link_name = "gst_message_parse_toc")
	message_parse_toc_c :: proc(message: ^Message, toc: ^^Toc, updated: ^b32) ---
	// Extracts the GError and debug string from the GstMessage. The values returned
	// in the output arguments are copies; the caller must free them when done.
	//
	// MT safe.
	@(link_name = "gst_message_parse_warning")
	message_parse_warning_c :: proc(message: ^Message, gerror: ^^glib.Error, debug: ^cstring) ---
	// Returns the optional details structure, may be NULL if none
	// The returned structure must not be freed.
	@(link_name = "gst_message_parse_warning_details")
	message_parse_warning_details_c :: proc(message: ^Message, structure: ^^Structure) ---
	// Returns the details structure if present or will create one if not present.
	// The returned structure must not be freed.
	@(link_name = "gst_message_parse_warning_writable_details")
	message_parse_warning_writable_details_c :: proc(message: ^Message, structure: ^^Structure) ---
	// Configures the buffering stats values in @message.
	@(link_name = "gst_message_set_buffering_stats")
	message_set_buffering_stats :: proc(message: ^Message, mode: BufferingMode, avg_in: c.int, avg_out: c.int, buffering_left: i64) ---
	// Add @details to @message. Will fail if the message already has details set on
	// it or if it is not writable.
	@(link_name = "gst_message_set_details")
	message_set_details :: proc(message: ^Message, details: ^Structure) ---
	// Sets the group id on the stream-start message.
	//
	// All streams that have the same group id are supposed to be played
	// together, i.e. all streams inside a container file should have the
	// same group id but different stream ids. The group id should change
	// each time the stream is started, resulting in different group ids
	// each time a file is played for example.
	//
	// MT safe.
	@(link_name = "gst_message_set_group_id")
	message_set_group_id :: proc(message: ^Message, group_id: c.uint) ---
	// Set the QoS stats representing the history of the current continuous pipeline
	// playback period.
	//
	// When @format is @GST_FORMAT_UNDEFINED both @dropped and @processed are
	// invalid. Values of -1 for either @processed or @dropped mean unknown values.
	//
	// MT safe.
	@(link_name = "gst_message_set_qos_stats")
	message_set_qos_stats :: proc(message: ^Message, format: Format, processed: u64, dropped: u64) ---
	// Set the QoS values that have been calculated/analysed from the QoS data
	//
	// MT safe.
	@(link_name = "gst_message_set_qos_values")
	message_set_qos_values :: proc(message: ^Message, jitter: i64, proportion: c.double, quality: c.int) ---
	// Set the sequence number of a message.
	//
	// This function might be called by the creator of a message to indicate that
	// the message relates to other messages or events. See gst_message_get_seqnum()
	// for more information.
	//
	// MT safe.
	@(link_name = "gst_message_set_seqnum")
	message_set_seqnum :: proc(message: ^Message, seqnum: u32) ---
	// Configures the object handling the streaming thread. This is usually a
	// GstTask object but other objects might be added in the future.
	@(link_name = "gst_message_set_stream_status_object")
	message_set_stream_status_object :: proc(message: ^Message, object: ^gobject.Value) ---
	// Adds the @stream to the @message.
	@(link_name = "gst_message_streams_selected_add")
	message_streams_selected_add :: proc(message: ^Message, stream: ^Stream) ---
	// Returns the number of streams contained in the @message.
	@(link_name = "gst_message_streams_selected_get_size")
	message_streams_selected_get_size :: proc(message: ^Message) -> c.uint ---
	// Retrieves the #GstStream with index @index from the @message.
	// return transfer: full, nullable: true
	@(link_name = "gst_message_streams_selected_get_stream")
	message_streams_selected_get_stream :: proc(message: ^Message, idx: c.uint) -> ^Stream ---
	// Returns the details structure of the @message. If not present it will be
	// created. Use this function (instead of gst_message_get_details()) if you
	// want to write to the @details structure.
	//
	// The returned structure must not be freed.
	@(link_name = "gst_message_writable_details")
	message_writable_details :: proc(message: ^Message) -> ^Structure ---
	// Get a writable version of the structure.
	@(link_name = "gst_message_writable_structure")
	message_writable_structure :: proc(message: ^Message) -> ^Structure ---
	// Meta sequence number compare function. Can be used as #GCompareFunc
	// or a #GCompareDataFunc.
	@(link_name = "gst_meta_compare_seqnum")
	meta_compare_seqnum :: proc(meta1: ^Meta, meta2: ^Meta) -> c.int ---
	// Gets seqnum for this meta.
	@(link_name = "gst_meta_get_seqnum")
	meta_get_seqnum :: proc(meta: ^Meta) -> u64 ---
	// Serialize @meta into a format that can be stored or transmitted and later
	// deserialized by gst_meta_deserialize().
	//
	// This is only supported for meta that implements #GstMetaInfo.serialize_func,
	// %FALSE is returned otherwise.
	//
	// Upon failure, @data->data pointer could have been reallocated, but @data->len
	// won't be modified. This is intended to be able to append multiple metas
	// into the same #GByteArray.
	//
	// Since serialization size is often the same for every buffer, caller may want
	// to remember the size of previous data to preallocate the next.
	@(link_name = "gst_meta_serialize")
	meta_serialize :: proc(meta: ^Meta, data: ^ByteArrayInterface) -> b32 ---
	// Same as gst_meta_serialize() but with a #GByteArray instead of
	// #GstByteArrayInterface.
	@(link_name = "gst_meta_serialize_simple")
	meta_serialize_simple :: proc(meta: ^Meta, data: [^]u8) -> b32 ---
	@(link_name = "gst_meta_info_is_custom")
	meta_info_is_custom :: proc(info: ^MetaInfo) -> b32 ---
	// Registers a new meta.
	//
	// Use the structure returned by gst_meta_info_new(), it consumes it and the
	// structure shouldnt be used after. The one returned by the function can be
	// kept.
	@(link_name = "gst_meta_info_register")
	meta_info_register :: proc(info: ^MetaInfo) -> ^MetaInfo ---
	@(link_name = "gst_mini_object_get_type")
	mini_object_get_type :: proc() -> c.size_t ---
	// This adds @parent as a parent for @object. Having one ore more parents affects the
	// writability of @object: if a @parent is not writable, @object is also not
	// writable, regardless of its refcount. @object is only writable if all
	// the parents are writable and its own refcount is exactly 1.
	//
	// Note: This function does not take ownership of @parent and also does not
	// take an additional reference. It is the responsibility of the caller to
	// remove the parent again at a later time.
	@(link_name = "gst_mini_object_add_parent")
	mini_object_add_parent :: proc(object: ^MiniObject, parent: ^MiniObject) ---
	// This function gets back user data pointers stored via
	// gst_mini_object_set_qdata().
	// return transfer: none, nullable: true
	@(link_name = "gst_mini_object_get_qdata")
	mini_object_get_qdata :: proc(object: ^MiniObject, quark: glib.Quark) -> rawptr ---
	// If @mini_object has the LOCKABLE flag set, check if the current EXCLUSIVE
	// lock on @object is the only one, this means that changes to the object will
	// not be visible to any other object.
	//
	// If the LOCKABLE flag is not set, check if the refcount of @mini_object is
	// exactly 1, meaning that no other reference exists to the object and that the
	// object is therefore writable.
	//
	// Modification of a mini-object should only be done after verifying that it
	// is writable.
	@(link_name = "gst_mini_object_is_writable")
	mini_object_is_writable :: proc(mini_object: ^MiniObject) -> b32 ---
	// Lock the mini-object with the specified access mode in @flags.
	@(link_name = "gst_mini_object_lock")
	mini_object_lock :: proc(object: ^MiniObject, flags: LockFlags) -> b32 ---
	// This removes @parent as a parent for @object. See
	// gst_mini_object_add_parent().
	@(link_name = "gst_mini_object_remove_parent")
	mini_object_remove_parent :: proc(object: ^MiniObject, parent: ^MiniObject) ---
	// This sets an opaque, named pointer on a miniobject.
	// The name is specified through a #GQuark (retrieved e.g. via
	// g_quark_from_static_string()), and the pointer
	// can be gotten back from the @object with gst_mini_object_get_qdata()
	// until the @object is disposed.
	// Setting a previously set user data pointer, overrides (frees)
	// the old pointer set, using %NULL as pointer essentially
	// removes the data stored.
	//
	// @destroy may be specified which is called with @data as argument
	// when the @object is disposed, or the data is being overwritten by
	// a call to gst_mini_object_set_qdata() with the same @quark.
	@(link_name = "gst_mini_object_set_qdata")
	mini_object_set_qdata :: proc(object: ^MiniObject, quark: glib.Quark, data: rawptr, destroy: glib.DestroyNotify) ---
	// This function gets back user data pointers stored via gst_mini_object_set_qdata()
	// and removes the data from @object without invoking its `destroy()` function (if
	// any was set).
	// return transfer: full, nullable: true
	@(link_name = "gst_mini_object_steal_qdata")
	mini_object_steal_qdata :: proc(object: ^MiniObject, quark: glib.Quark) -> rawptr ---
	// Unlock the mini-object with the specified access mode in @flags.
	@(link_name = "gst_mini_object_unlock")
	mini_object_unlock :: proc(object: ^MiniObject, flags: LockFlags) ---
	// return transfer: none, nullable: true
	@(link_name = "gst_pad_probe_info_get_buffer")
	pad_probe_info_get_buffer :: proc(info: ^PadProbeInfo) -> ^Buffer ---
	// return transfer: none, nullable: true
	@(link_name = "gst_pad_probe_info_get_buffer_list")
	pad_probe_info_get_buffer_list :: proc(info: ^PadProbeInfo) -> ^BufferList ---
	// return transfer: none, nullable: true
	@(link_name = "gst_pad_probe_info_get_event")
	pad_probe_info_get_event :: proc(info: ^PadProbeInfo) -> ^Event ---
	@(link_name = "gst_pad_probe_info_get_flow_return")
	pad_probe_info_get_flow_return :: proc(info: ^PadProbeInfo) -> FlowReturn ---
	@(link_name = "gst_pad_probe_info_get_id")
	pad_probe_info_get_id :: proc(info: ^PadProbeInfo) -> c.ulong ---
	@(link_name = "gst_pad_probe_info_get_offset")
	pad_probe_info_get_offset :: proc(info: ^PadProbeInfo) -> u64 ---
	// return transfer: none, nullable: true
	@(link_name = "gst_pad_probe_info_get_query")
	pad_probe_info_get_query :: proc(info: ^PadProbeInfo) -> ^Query ---
	@(link_name = "gst_pad_probe_info_get_size")
	pad_probe_info_get_size :: proc(info: ^PadProbeInfo) -> c.size_t ---
	@(link_name = "gst_pad_probe_info_get_type")
	pad_probe_info_get_type :: proc(info: ^PadProbeInfo) -> PadProbeType ---
	// Updates @info with @buffer or %NULL.
	@(link_name = "gst_pad_probe_info_set_buffer")
	pad_probe_info_set_buffer :: proc(info: ^PadProbeInfo, buffer: ^Buffer) ---
	// Updates @info with @list or %NULL.
	@(link_name = "gst_pad_probe_info_set_buffer_list")
	pad_probe_info_set_buffer_list :: proc(info: ^PadProbeInfo, list: ^BufferList) ---
	// Updates @info with @event or %NULL.
	@(link_name = "gst_pad_probe_info_set_event")
	pad_probe_info_set_event :: proc(info: ^PadProbeInfo, event: ^Event) ---
	// Updates @info with @flow_ret.
	@(link_name = "gst_pad_probe_info_set_flow_return")
	pad_probe_info_set_flow_return :: proc(info: ^PadProbeInfo, flow_ret: FlowReturn) ---
	@(link_name = "gst_parse_context_get_type")
	parse_context_get_type :: proc() -> c.size_t ---
	// Allocates a parse context for use with gst_parse_launch_full() or
	// gst_parse_launchv_full().
	//
	// Free-function: gst_parse_context_free
	// return transfer: full, nullable: true
	@(link_name = "gst_parse_context_new")
	parse_context_new :: proc() -> ^ParseContext ---
	// Copies the @context.
	// return transfer: full, nullable: true
	@(link_name = "gst_parse_context_copy")
	parse_context_copy :: proc(context_: ^ParseContext) -> ^ParseContext ---
	// Frees a parse context previously allocated with gst_parse_context_new().
	@(link_name = "gst_parse_context_free")
	parse_context_free :: proc(context_: ^ParseContext) ---
	// Retrieve missing elements from a previous run of gst_parse_launch_full()
	// or gst_parse_launchv_full(). Will only return results if an error code
	// of %GST_PARSE_ERROR_NO_SUCH_ELEMENT was returned.
	// return transfer: full, nullable: true
	@(link_name = "gst_parse_context_get_missing_elements")
	parse_context_get_missing_elements :: proc(context_: ^ParseContext) -> [^]cstring ---
	// Add a file descriptor to the file descriptor set.
	@(link_name = "gst_poll_add_fd")
	poll_add_fd :: proc(set: ^Poll, fd: ^PollFD) -> b32 ---
	// Check if @fd in @set has data to be read.
	@(link_name = "gst_poll_fd_can_read")
	poll_fd_can_read :: proc(set: ^Poll, fd: ^PollFD) -> b32 ---
	// Check if @fd in @set can be used for writing.
	@(link_name = "gst_poll_fd_can_write")
	poll_fd_can_write :: proc(set: ^Poll, fd: ^PollFD) -> b32 ---
	// Control whether the descriptor @fd in @set will be monitored for
	// exceptional conditions (POLLPRI).
	//
	// Not implemented on Windows (will just return %FALSE there).
	@(link_name = "gst_poll_fd_ctl_pri")
	poll_fd_ctl_pri :: proc(set: ^Poll, fd: ^PollFD, active: b32) -> b32 ---
	// Control whether the descriptor @fd in @set will be monitored for
	// readability.
	@(link_name = "gst_poll_fd_ctl_read")
	poll_fd_ctl_read :: proc(set: ^Poll, fd: ^PollFD, active: b32) -> b32 ---
	// Control whether the descriptor @fd in @set will be monitored for
	// writability.
	@(link_name = "gst_poll_fd_ctl_write")
	poll_fd_ctl_write :: proc(set: ^Poll, fd: ^PollFD, active: b32) -> b32 ---
	// Check if @fd in @set has closed the connection.
	@(link_name = "gst_poll_fd_has_closed")
	poll_fd_has_closed :: proc(set: ^Poll, fd: ^PollFD) -> b32 ---
	// Check if @fd in @set has an error.
	@(link_name = "gst_poll_fd_has_error")
	poll_fd_has_error :: proc(set: ^Poll, fd: ^PollFD) -> b32 ---
	// Check if @fd in @set has an exceptional condition (POLLPRI).
	//
	// Not implemented on Windows (will just return %FALSE there).
	@(link_name = "gst_poll_fd_has_pri")
	poll_fd_has_pri :: proc(set: ^Poll, fd: ^PollFD) -> b32 ---
	// Mark @fd as ignored so that the next call to gst_poll_wait() will yield
	// the same result for @fd as last time. This function must be called if no
	// operation (read/write/recv/send/etc.) will be performed on @fd before
	// the next call to gst_poll_wait().
	//
	// The reason why this is needed is because the underlying implementation
	// might not allow querying the fd more than once between calls to one of
	// the re-enabling operations.
	@(link_name = "gst_poll_fd_ignored")
	poll_fd_ignored :: proc(set: ^Poll, fd: ^PollFD) ---
	// Free a file descriptor set.
	@(link_name = "gst_poll_free")
	poll_free :: proc(set: ^Poll) ---
	// Get a GPollFD for the reading part of the control socket. This is useful when
	// integrating with a GSource and GMainLoop.
	@(link_name = "gst_poll_get_read_gpollfd")
	poll_get_read_gpollfd :: proc(set: ^Poll, fd: ^glib.PollFD) ---
	// Read a byte from the control socket of the controllable @set.
	//
	// This function only works for timer #GstPoll objects created with
	// gst_poll_new_timer().
	@(link_name = "gst_poll_read_control")
	poll_read_control :: proc(set: ^Poll) -> b32 ---
	// Remove a file descriptor from the file descriptor set.
	@(link_name = "gst_poll_remove_fd")
	poll_remove_fd :: proc(set: ^Poll, fd: ^PollFD) -> b32 ---
	// Restart any gst_poll_wait() that is in progress. This function is typically
	// used after adding or removing descriptors to @set.
	//
	// If @set is not controllable, then this call will have no effect.
	//
	// This function only works for non-timer #GstPoll objects created with
	// gst_poll_new().
	@(link_name = "gst_poll_restart")
	poll_restart :: proc(set: ^Poll) ---
	// When @controllable is %TRUE, this function ensures that future calls to
	// gst_poll_wait() will be affected by gst_poll_restart() and
	// gst_poll_set_flushing().
	//
	// This function only works for non-timer #GstPoll objects created with
	// gst_poll_new().
	@(link_name = "gst_poll_set_controllable")
	poll_set_controllable :: proc(set: ^Poll, controllable: b32) -> b32 ---
	// When @flushing is %TRUE, this function ensures that current and future calls
	// to gst_poll_wait() will return -1, with errno set to EBUSY.
	//
	// Unsetting the flushing state will restore normal operation of @set.
	//
	// This function only works for non-timer #GstPoll objects created with
	// gst_poll_new().
	@(link_name = "gst_poll_set_flushing")
	poll_set_flushing :: proc(set: ^Poll, flushing: b32) ---
	// Wait for activity on the file descriptors in @set. This function waits up to
	// the specified @timeout.  A timeout of #GST_CLOCK_TIME_NONE waits forever.
	//
	// For #GstPoll objects created with gst_poll_new(), this function can only be
	// called from a single thread at a time.  If called from multiple threads,
	// -1 will be returned with errno set to EPERM.
	//
	// This is not true for timer #GstPoll objects created with
	// gst_poll_new_timer(), where it is allowed to have multiple threads waiting
	// simultaneously.
	@(link_name = "gst_poll_wait")
	poll_wait :: proc(set: ^Poll, timeout: ClockTime) -> c.int ---
	// Write a byte to the control socket of the controllable @set.
	// This function is mostly useful for timer #GstPoll objects created with
	// gst_poll_new_timer().
	//
	// It will make any current and future gst_poll_wait() function return with
	// 1, meaning the control socket is set. After an equal amount of calls to
	// gst_poll_read_control() have been performed, calls to gst_poll_wait() will
	// block again until their timeout expired.
	//
	// This function only works for timer #GstPoll objects created with
	// gst_poll_new_timer().
	@(link_name = "gst_poll_write_control")
	poll_write_control :: proc(set: ^Poll) -> b32 ---
	// Initializes @fd. Alternatively you can initialize it with
	// #GST_POLL_FD_INIT.
	@(link_name = "gst_poll_fd_init")
	poll_fd_init :: proc(fd: ^PollFD) ---
	@(link_name = "gst_promise_get_type")
	promise_get_type :: proc() -> c.size_t ---
	// return transfer: full, nullable: false
	@(link_name = "gst_promise_new")
	promise_new :: proc() -> ^Promise ---
	// @func will be called exactly once when transitioning out of
	// %GST_PROMISE_RESULT_PENDING into any of the other #GstPromiseResult
	// states.
	// return transfer: full, nullable: false
	@(link_name = "gst_promise_new_with_change_func")
	promise_new_with_change_func :: proc(func: PromiseChangeFunc, user_data: rawptr, notify: glib.DestroyNotify) -> ^Promise ---
	// Expire a @promise.  This will wake up any waiters with
	// %GST_PROMISE_RESULT_EXPIRED.  Called by a message loop when the parent
	// message is handled and/or destroyed (possibly unanswered).
	@(link_name = "gst_promise_expire")
	promise_expire :: proc(promise: ^Promise) ---
	// Retrieve the reply set on @promise.  @promise must be in
	// %GST_PROMISE_RESULT_REPLIED and the returned structure is owned by @promise
	// return transfer: none, nullable: true
	@(link_name = "gst_promise_get_reply")
	promise_get_reply :: proc(promise: ^Promise) -> ^Structure ---
	// Interrupt waiting for a @promise.  This will wake up any waiters with
	// %GST_PROMISE_RESULT_INTERRUPTED.  Called when the consumer does not want
	// the value produced anymore.
	@(link_name = "gst_promise_interrupt")
	promise_interrupt :: proc(promise: ^Promise) ---
	// Increases the refcount of the given @promise by one.
	// return transfer: full, nullable: false
	@(link_name = "gst_promise_ref")
	promise_ref :: proc(promise: ^Promise) -> ^Promise ---
	// Set a reply on @promise.  This will wake up any waiters with
	// %GST_PROMISE_RESULT_REPLIED.  Called by the producer of the value to
	// indicate success (or failure).
	//
	// If @promise has already been interrupted by the consumer, then this reply
	// is not visible to the consumer.
	@(link_name = "gst_promise_reply")
	promise_reply :: proc(promise: ^Promise, s: ^Structure) ---
	// Decreases the refcount of the promise. If the refcount reaches 0, the
	// promise will be freed.
	@(link_name = "gst_promise_unref")
	promise_unref :: proc(promise: ^Promise) ---
	// Wait for @promise to move out of the %GST_PROMISE_RESULT_PENDING state.
	// If @promise is not in %GST_PROMISE_RESULT_PENDING then it will return
	// immediately with the current result.
	@(link_name = "gst_promise_wait")
	promise_wait :: proc(promise: ^Promise) -> PromiseResult ---
	@(link_name = "gst_query_get_type")
	query_get_type :: proc() -> c.size_t ---
	// Constructs a new query object for querying if @caps are accepted.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_accept_caps")
	query_new_accept_caps :: proc(caps: ^Caps) -> ^Query ---
	// Constructs a new query object for querying the allocation properties.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_allocation")
	query_new_allocation :: proc(caps: ^Caps, need_pool: b32) -> ^Query ---
	// Constructs a new query object for querying the bitrate.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_bitrate")
	query_new_bitrate :: proc() -> ^Query ---
	// Constructs a new query object for querying the buffering status of
	// a stream.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_buffering")
	query_new_buffering :: proc(format: Format) -> ^Query ---
	// Constructs a new query object for querying the caps.
	//
	// The CAPS query should return the allowable caps for a pad in the context
	// of the element's state, its link to other elements, and the devices or files
	// it has opened. These caps must be a subset of the pad template caps. In the
	// NULL state with no links, the CAPS query should ideally return the same caps
	// as the pad template. In rare circumstances, an object property can affect
	// the caps returned by the CAPS query, but this is discouraged.
	//
	// For most filters, the caps returned by CAPS query is directly affected by the
	// allowed caps on other pads. For demuxers and decoders, the caps returned by
	// the srcpad's getcaps function is directly related to the stream data. Again,
	// the CAPS query should return the most specific caps it reasonably can, since this
	// helps with autoplugging.
	//
	// The @filter is used to restrict the result caps, only the caps matching
	// @filter should be returned from the CAPS query. Specifying a filter might
	// greatly reduce the amount of processing an element needs to do.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_caps")
	query_new_caps :: proc(filter: ^Caps) -> ^Query ---
	// Constructs a new query object for querying the pipeline-local context.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_context")
	query_new_context :: proc(context_type: cstring) -> ^Query ---
	// Constructs a new convert query object. Use gst_query_unref()
	// when done with it. A convert query is used to ask for a conversion between
	// one format and another.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_convert")
	query_new_convert :: proc(src_format: Format, value: i64, dest_format: Format) -> ^Query ---
	// Constructs a new custom query object. Use gst_query_unref()
	// when done with it.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_custom")
	query_new_custom :: proc(type_: QueryType, structure: ^Structure) -> ^Query ---
	// Constructs a new query object for querying the drain state.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_drain")
	query_new_drain :: proc() -> ^Query ---
	// Constructs a new stream duration query object to query in the given format.
	// Use gst_query_unref() when done with it. A duration query will give the
	// total length of the stream.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_duration")
	query_new_duration :: proc(format: Format) -> ^Query ---
	// Constructs a new query object for querying formats of
	// the stream.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_formats")
	query_new_formats :: proc() -> ^Query ---
	// Constructs a new latency query object.
	// Use gst_query_unref() when done with it. A latency query is usually performed
	// by sinks to compensate for additional latency introduced by elements in the
	// pipeline.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_latency")
	query_new_latency :: proc() -> ^Query ---
	// Constructs a new query stream position query object. Use gst_query_unref()
	// when done with it. A position query is used to query the current position
	// of playback in the streams, in some format.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_position")
	query_new_position :: proc(format: Format) -> ^Query ---
	// Constructs a new query object for querying the scheduling properties.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_scheduling")
	query_new_scheduling :: proc() -> ^Query ---
	// Constructs a new query object for querying seeking properties of
	// the stream.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_seeking")
	query_new_seeking :: proc(format: Format) -> ^Query ---
	// Constructs a new segment query object. Use gst_query_unref()
	// when done with it. A segment query is used to discover information about the
	// currently configured segment for playback.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_segment")
	query_new_segment :: proc(format: Format) -> ^Query ---
	// Constructs a new query object for querying the stream selection capability.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_selectable")
	query_new_selectable :: proc() -> ^Query ---
	// Constructs a new query URI query object. Use gst_query_unref()
	// when done with it. An URI query is used to query the current URI
	// that is used by the source or sink.
	//
	// Free-function: gst_query_unref()
	// return transfer: full, nullable: false
	@(link_name = "gst_query_new_uri")
	query_new_uri :: proc() -> ^Query ---
	// Add @api with @params as one of the supported metadata API to @query.
	@(link_name = "gst_query_add_allocation_meta")
	query_add_allocation_meta :: proc(query: ^Query, api: c.size_t, params: ^Structure) ---
	// Add @allocator and its @params as a supported memory allocator.
	@(link_name = "gst_query_add_allocation_param")
	query_add_allocation_param :: proc(query: ^Query, allocator: ^Allocator, params: ^AllocationParams) ---
	// Set the pool parameters in @query.
	@(link_name = "gst_query_add_allocation_pool")
	query_add_allocation_pool :: proc(query: ^Query, pool: ^BufferPool, size: c.uint, min_buffers: c.uint, max_buffers: c.uint) ---
	// Set the buffering-ranges array field in @query. The current last
	// start position of the array should be inferior to @start.
	@(link_name = "gst_query_add_buffering_range")
	query_add_buffering_range :: proc(query: ^Query, start: i64, stop: i64) -> b32 ---
	// Add @mode as one of the supported scheduling modes to @query.
	@(link_name = "gst_query_add_scheduling_mode")
	query_add_scheduling_mode :: proc(query: ^Query, mode: PadMode) ---
	// Check if @query has metadata @api set. When this function returns %TRUE,
	// @index will contain the index where the requested API and the parameters
	// can be found.
	@(link_name = "gst_query_find_allocation_meta")
	query_find_allocation_meta_c :: proc(query: ^Query, api: c.size_t, index: ^c.uint) -> b32 ---
	// Retrieve the number of values currently stored in the
	// meta API array of the query's structure.
	@(link_name = "gst_query_get_n_allocation_metas")
	query_get_n_allocation_metas :: proc(query: ^Query) -> c.uint ---
	// Retrieve the number of values currently stored in the
	// allocator params array of the query's structure.
	//
	// If no memory allocator is specified, the downstream element can handle
	// the default memory allocator. The first memory allocator in the query
	// should be generic and allow mapping to system memory, all following
	// allocators should be ordered by preference with the preferred one first.
	@(link_name = "gst_query_get_n_allocation_params")
	query_get_n_allocation_params :: proc(query: ^Query) -> c.uint ---
	// Retrieve the number of values currently stored in the
	// pool array of the query's structure.
	@(link_name = "gst_query_get_n_allocation_pools")
	query_get_n_allocation_pools :: proc(query: ^Query) -> c.uint ---
	// Retrieve the number of values currently stored in the
	// buffered-ranges array of the query's structure.
	@(link_name = "gst_query_get_n_buffering_ranges")
	query_get_n_buffering_ranges :: proc(query: ^Query) -> c.uint ---
	// Retrieve the number of values currently stored in the
	// scheduling mode array of the query's structure.
	@(link_name = "gst_query_get_n_scheduling_modes")
	query_get_n_scheduling_modes :: proc(query: ^Query) -> c.uint ---
	// Get the structure of a query.
	// return transfer: none, nullable: true
	@(link_name = "gst_query_get_structure")
	query_get_structure :: proc(query: ^Query) -> ^Structure ---
	// Check if @query has scheduling mode set.
	//
	// > When checking if upstream supports pull mode, it is usually not
	// > enough to just check for GST_PAD_MODE_PULL with this function, you
	// > also want to check whether the scheduling flags returned by
	// > gst_query_parse_scheduling() have the seeking flag set (meaning
	// > random access is supported, not only sequential pulls).
	@(link_name = "gst_query_has_scheduling_mode")
	query_has_scheduling_mode :: proc(query: ^Query, mode: PadMode) -> b32 ---
	// Check if @query has scheduling mode set and @flags is set in
	// query scheduling flags.
	@(link_name = "gst_query_has_scheduling_mode_with_flags")
	query_has_scheduling_mode_with_flags :: proc(query: ^Query, mode: PadMode, flags: SchedulingFlags) -> b32 ---
	// Tests if you can safely modify @query. It is only safe to modify query when
	// there is only one owner of the query - ie, the object is writable.
	@(link_name = "gst_query_is_writable")
	query_is_writable :: proc(query: ^Query) -> b32 ---
	// Returns a writable copy of @query.
	//
	// If there is only one reference count on @query, the caller must be the owner,
	// and so this function will return the query object unchanged. If on the other
	// hand there is more than one reference on the object, a new query object will
	// be returned. The caller's reference on @query will be removed, and instead the
	// caller will own a reference to the returned object.
	//
	// In short, this function unrefs the query in the argument and refs the query
	// that it returns. Don't access the argument after calling this function. See
	// also: gst_query_ref().
	// return transfer: full, nullable: false
	@(link_name = "gst_query_make_writable")
	query_make_writable :: proc(query: ^Query) -> ^Query ---
	// Get the caps from @query. The caps remains valid as long as @query remains
	// valid.
	@(link_name = "gst_query_parse_accept_caps")
	query_parse_accept_caps_c :: proc(query: ^Query, caps: ^^Caps) ---
	// Parse the result from @query and store in @result.
	@(link_name = "gst_query_parse_accept_caps_result")
	query_parse_accept_caps_result_c :: proc(query: ^Query, result: ^b32) ---
	// Parse an allocation query, writing the requested caps in @caps and
	// whether a pool is needed in @need_pool, if the respective parameters
	// are non-%NULL.
	//
	// Pool details can be retrieved using gst_query_get_n_allocation_pools() and
	// gst_query_parse_nth_allocation_pool().
	@(link_name = "gst_query_parse_allocation")
	query_parse_allocation_c :: proc(query: ^Query, caps: ^^Caps, need_pool: ^b32) ---
	// Get the results of a bitrate query. See also gst_query_set_bitrate().
	@(link_name = "gst_query_parse_bitrate")
	query_parse_bitrate_c :: proc(query: ^Query, nominal_bitrate: ^c.uint) ---
	// Get the percentage of buffered data. This is a value between 0 and 100.
	// The @busy indicator is %TRUE when the buffering is in progress.
	@(link_name = "gst_query_parse_buffering_percent")
	query_parse_buffering_percent_c :: proc(query: ^Query, busy: ^b32, percent: ^c.int) ---
	// Parse an available query, writing the format into @format, and
	// other results into the passed parameters, if the respective parameters
	// are non-%NULL
	@(link_name = "gst_query_parse_buffering_range")
	query_parse_buffering_range_c :: proc(query: ^Query, format: ^Format, start: ^i64, stop: ^i64, estimated_total: ^i64) ---
	// Extracts the buffering stats values from @query.
	@(link_name = "gst_query_parse_buffering_stats")
	query_parse_buffering_stats_c :: proc(query: ^Query, mode: ^BufferingMode, avg_in: ^c.int, avg_out: ^c.int, buffering_left: ^i64) ---
	// Get the filter from the caps @query. The caps remains valid as long as
	// @query remains valid.
	@(link_name = "gst_query_parse_caps")
	query_parse_caps_c :: proc(query: ^Query, filter: ^^Caps) ---
	// Get the caps result from @query. The caps remains valid as long as
	// @query remains valid.
	@(link_name = "gst_query_parse_caps_result")
	query_parse_caps_result_c :: proc(query: ^Query, caps: ^^Caps) ---
	// Get the context from the context @query. The context remains valid as long as
	// @query remains valid.
	@(link_name = "gst_query_parse_context")
	query_parse_context_c :: proc(query: ^Query, context_: ^^Context) ---
	// Parse a context type from an existing GST_QUERY_CONTEXT query.
	@(link_name = "gst_query_parse_context_type")
	query_parse_context_type_c :: proc(query: ^Query, context_type: ^cstring) -> b32 ---
	// Parse a convert query answer. Any of @src_format, @src_value, @dest_format,
	// and @dest_value may be %NULL, in which case that value is omitted.
	@(link_name = "gst_query_parse_convert")
	query_parse_convert_c :: proc(query: ^Query, src_format: ^Format, src_value: ^i64, dest_format: ^Format, dest_value: ^i64) ---
	// Parse a duration query answer. Write the format of the duration into @format,
	// and the value into @duration, if the respective variables are non-%NULL.
	@(link_name = "gst_query_parse_duration")
	query_parse_duration_c :: proc(query: ^Query, format: ^Format, duration: ^i64) ---
	// Parse a latency query answer.
	@(link_name = "gst_query_parse_latency")
	query_parse_latency_c :: proc(query: ^Query, live: ^b32, min_latency: ^ClockTime, max_latency: ^ClockTime) ---
	// Parse the number of formats in the formats @query.
	@(link_name = "gst_query_parse_n_formats")
	query_parse_n_formats_c :: proc(query: ^Query, n_formats: ^c.uint) ---
	// Parse an available query and get the metadata API
	// at @index of the metadata API array.
	@(link_name = "gst_query_parse_nth_allocation_meta")
	query_parse_nth_allocation_meta_c :: proc(query: ^Query, index: c.uint, params: ^^Structure) -> c.size_t ---
	// Parse an available query and get the allocator and its params
	// at @index of the allocator array.
	@(link_name = "gst_query_parse_nth_allocation_param")
	query_parse_nth_allocation_param_c :: proc(query: ^Query, index: c.uint, allocator: ^^Allocator, params: ^AllocationParams) ---
	// Get the pool parameters in @query.
	//
	// Unref @pool with gst_object_unref() when it's not needed any more.
	@(link_name = "gst_query_parse_nth_allocation_pool")
	query_parse_nth_allocation_pool_c :: proc(query: ^Query, index: c.uint, pool: ^^BufferPool, size: ^c.uint, min_buffers: ^c.uint, max_buffers: ^c.uint) ---
	// Parse an available query and get the start and stop values stored
	// at the @index of the buffered ranges array.
	@(link_name = "gst_query_parse_nth_buffering_range")
	query_parse_nth_buffering_range_c :: proc(query: ^Query, index: c.uint, start: ^i64, stop: ^i64) -> b32 ---
	// Parse the format query and retrieve the @nth format from it into
	// @format. If the list contains less elements than @nth, @format will be
	// set to GST_FORMAT_UNDEFINED.
	@(link_name = "gst_query_parse_nth_format")
	query_parse_nth_format_c :: proc(query: ^Query, nth: c.uint, format: ^Format) ---
	// Parse an available query and get the scheduling mode
	// at @index of the scheduling modes array.
	@(link_name = "gst_query_parse_nth_scheduling_mode")
	query_parse_nth_scheduling_mode :: proc(query: ^Query, index: c.uint) -> PadMode ---
	// Parse a position query, writing the format into @format, and the position
	// into @cur, if the respective parameters are non-%NULL.
	@(link_name = "gst_query_parse_position")
	query_parse_position_c :: proc(query: ^Query, format: ^Format, cur: ^i64) ---
	// Set the scheduling properties.
	@(link_name = "gst_query_parse_scheduling")
	query_parse_scheduling_c :: proc(query: ^Query, flags: ^SchedulingFlags, minsize: ^c.int, maxsize: ^c.int, align: ^c.int) ---
	// Parse a seeking query, writing the format into @format, and
	// other results into the passed parameters, if the respective parameters
	// are non-%NULL
	@(link_name = "gst_query_parse_seeking")
	query_parse_seeking_c :: proc(query: ^Query, format: ^Format, seekable: ^b32, segment_start: ^i64, segment_end: ^i64) ---
	// Parse a segment query answer. Any of @rate, @format, @start_value, and
	// @stop_value may be %NULL, which will cause this value to be omitted.
	//
	// See gst_query_set_segment() for an explanation of the function arguments.
	@(link_name = "gst_query_parse_segment")
	query_parse_segment_c :: proc(query: ^Query, rate: ^c.double, format: ^Format, start_value: ^i64, stop_value: ^i64) ---
	// Get the results of a selectable query. See also gst_query_set_selectable().
	@(link_name = "gst_query_parse_selectable")
	query_parse_selectable_c :: proc(query: ^Query, selectable: ^b32) ---
	// Parse an URI query, writing the URI into @uri as a newly
	// allocated string, if the respective parameters are non-%NULL.
	// Free the string with g_free() after usage.
	@(link_name = "gst_query_parse_uri")
	query_parse_uri_c :: proc(query: ^Query, uri: ^cstring) ---
	// Parse an URI query, writing the URI into @uri as a newly
	// allocated string, if the respective parameters are non-%NULL.
	// Free the string with g_free() after usage.
	@(link_name = "gst_query_parse_uri_redirection")
	query_parse_uri_redirection_c :: proc(query: ^Query, uri: ^cstring) ---
	// Parse an URI query, and set @permanent to %TRUE if there is a redirection
	// and it should be considered permanent. If a redirection is permanent,
	// applications should update their internal storage of the URI, otherwise
	// they should make all future requests to the original URI.
	@(link_name = "gst_query_parse_uri_redirection_permanent")
	query_parse_uri_redirection_permanent_c :: proc(query: ^Query, permanent: ^b32) ---
	// Increases the refcount of the given query by one.
	// return transfer: full, nullable: false
	@(link_name = "gst_query_ref")
	query_ref :: proc(q: ^Query) -> ^Query ---
	// Remove the metadata API at @index of the metadata API array.
	@(link_name = "gst_query_remove_nth_allocation_meta")
	query_remove_nth_allocation_meta :: proc(query: ^Query, index: c.uint) ---
	// Remove the allocation param at @index of the allocation param array.
	@(link_name = "gst_query_remove_nth_allocation_param")
	query_remove_nth_allocation_param :: proc(query: ^Query, index: c.uint) ---
	// Remove the allocation pool at @index of the allocation pool array.
	@(link_name = "gst_query_remove_nth_allocation_pool")
	query_remove_nth_allocation_pool :: proc(query: ^Query, index: c.uint) ---
	// Set @result as the result for the @query.
	@(link_name = "gst_query_set_accept_caps_result")
	query_set_accept_caps_result :: proc(query: ^Query, result: b32) ---
	// Set the results of a bitrate query.  The nominal bitrate is the average
	// bitrate expected over the length of the stream as advertised in file
	// headers (or similar).
	@(link_name = "gst_query_set_bitrate")
	query_set_bitrate :: proc(query: ^Query, nominal_bitrate: c.uint) ---
	// Set the percentage of buffered data. This is a value between 0 and 100.
	// The @busy indicator is %TRUE when the buffering is in progress.
	@(link_name = "gst_query_set_buffering_percent")
	query_set_buffering_percent :: proc(query: ^Query, busy: b32, percent: c.int) ---
	// Set the available query result fields in @query.
	@(link_name = "gst_query_set_buffering_range")
	query_set_buffering_range :: proc(query: ^Query, format: Format, start: i64, stop: i64, estimated_total: i64) ---
	// Configures the buffering stats values in @query.
	@(link_name = "gst_query_set_buffering_stats")
	query_set_buffering_stats :: proc(query: ^Query, mode: BufferingMode, avg_in: c.int, avg_out: c.int, buffering_left: i64) ---
	// Set the @caps result in @query.
	@(link_name = "gst_query_set_caps_result")
	query_set_caps_result :: proc(query: ^Query, caps: ^Caps) ---
	// Answer a context query by setting the requested context.
	@(link_name = "gst_query_set_context")
	query_set_context :: proc(query: ^Query, context_: ^Context) ---
	// Answer a convert query by setting the requested values.
	@(link_name = "gst_query_set_convert")
	query_set_convert :: proc(query: ^Query, src_format: Format, src_value: i64, dest_format: Format, dest_value: i64) ---
	// Answer a duration query by setting the requested value in the given format.
	@(link_name = "gst_query_set_duration")
	query_set_duration :: proc(query: ^Query, format: Format, duration: i64) ---
	// Set the formats query result fields in @query. The number of formats passed
	// in the @formats array must be equal to @n_formats.
	@(link_name = "gst_query_set_formatsv")
	query_set_formatsv_c :: proc(query: ^Query, n_formats: c.int, formats: [^]Format) ---
	// Answer a latency query by setting the requested values in the given format.
	@(link_name = "gst_query_set_latency")
	query_set_latency :: proc(query: ^Query, live: b32, min_latency: ClockTime, max_latency: ClockTime) ---
	// Parse an available query and get the allocator and its params
	// at @index of the allocator array.
	@(link_name = "gst_query_set_nth_allocation_param")
	query_set_nth_allocation_param :: proc(query: ^Query, index: c.uint, allocator: ^Allocator, params: ^AllocationParams) ---
	// Set the pool parameters in @query.
	@(link_name = "gst_query_set_nth_allocation_pool")
	query_set_nth_allocation_pool :: proc(query: ^Query, index: c.uint, pool: ^BufferPool, size: c.uint, min_buffers: c.uint, max_buffers: c.uint) ---
	// Answer a position query by setting the requested value in the given format.
	@(link_name = "gst_query_set_position")
	query_set_position :: proc(query: ^Query, format: Format, cur: i64) ---
	// Set the scheduling properties.
	@(link_name = "gst_query_set_scheduling")
	query_set_scheduling :: proc(query: ^Query, flags: SchedulingFlags, minsize: c.int, maxsize: c.int, align: c.int) ---
	// Set the seeking query result fields in @query.
	@(link_name = "gst_query_set_seeking")
	query_set_seeking :: proc(query: ^Query, format: Format, seekable: b32, segment_start: i64, segment_end: i64) ---
	// Answer a segment query by setting the requested values. The normal
	// playback segment of a pipeline is 0 to duration at the default rate of
	// 1.0. If a seek was performed on the pipeline to play a different
	// segment, this query will return the range specified in the last seek.
	//
	// @start_value and @stop_value will respectively contain the configured
	// playback range start and stop values expressed in @format.
	// The values are always between 0 and the duration of the media and
	// @start_value <= @stop_value. @rate will contain the playback rate. For
	// negative rates, playback will actually happen from @stop_value to
	// @start_value.
	@(link_name = "gst_query_set_segment")
	query_set_segment :: proc(query: ^Query, rate: c.double, format: Format, start_value: i64, stop_value: i64) ---
	// Set the results of a selectable query. If the element answering the query can
	// handle stream selection, @selectable should be set to %TRUE.
	@(link_name = "gst_query_set_selectable")
	query_set_selectable :: proc(query: ^Query, selectable: b32) ---
	// Answer a URI query by setting the requested URI.
	@(link_name = "gst_query_set_uri")
	query_set_uri :: proc(query: ^Query, uri: cstring) ---
	// Answer a URI query by setting the requested URI redirection.
	@(link_name = "gst_query_set_uri_redirection")
	query_set_uri_redirection :: proc(query: ^Query, uri: cstring) ---
	// Answer a URI query by setting the requested URI redirection
	// to permanent or not.
	@(link_name = "gst_query_set_uri_redirection_permanent")
	query_set_uri_redirection_permanent :: proc(query: ^Query, permanent: b32) ---
	// Get the structure of a query. This method should be called with a writable
	// @query so that the returned structure is guaranteed to be writable.
	@(link_name = "gst_query_writable_structure")
	query_writable_structure :: proc(query: ^Query) -> ^Structure ---
	@(link_name = "gst_sample_get_type")
	sample_get_type :: proc() -> c.size_t ---
	// Create a new #GstSample with the provided details.
	//
	// Free-function: gst_sample_unref
	// return transfer: full, nullable: false
	@(link_name = "gst_sample_new")
	sample_new :: proc(buffer: ^Buffer, caps: ^Caps, segment: ^Segment, info: ^Structure) -> ^Sample ---
	// Get the buffer associated with @sample
	// return transfer: none, nullable: true
	@(link_name = "gst_sample_get_buffer")
	sample_get_buffer :: proc(sample: ^Sample) -> ^Buffer ---
	// Get the buffer list associated with @sample
	// return transfer: none, nullable: true
	@(link_name = "gst_sample_get_buffer_list")
	sample_get_buffer_list :: proc(sample: ^Sample) -> ^BufferList ---
	// Get the caps associated with @sample
	// return transfer: none, nullable: true
	@(link_name = "gst_sample_get_caps")
	sample_get_caps :: proc(sample: ^Sample) -> ^Caps ---
	// Get extra information associated with @sample.
	// return transfer: none, nullable: true
	@(link_name = "gst_sample_get_info")
	sample_get_info :: proc(sample: ^Sample) -> ^Structure ---
	// Get the segment associated with @sample
	@(link_name = "gst_sample_get_segment")
	sample_get_segment :: proc(sample: ^Sample) -> ^Segment ---
	// Tests if you can safely set the buffer and / or buffer list of @sample.
	@(link_name = "gst_sample_is_writable")
	sample_is_writable :: proc(sample: ^Sample) -> b32 ---
	// Returns a writable copy of @sample. If the source sample is
	// already writable, this will simply return the same sample.
	//
	// Use this function to ensure that a sample can be safely modified before
	// making changes to it, for example before calling gst_sample_set_buffer()
	//
	// If the reference count of the source sample @sample is exactly one, the caller
	// is the sole owner and this function will return the sample object unchanged.
	//
	// If there is more than one reference on the object, a copy will be made using
	// gst_sample_copy(). The passed-in @sample will be unreffed in that case, and the
	// caller will now own a reference to the new returned sample object.
	//
	// In short, this function unrefs the sample in the argument and refs the sample
	// that it returns. Don't access the argument after calling this function unless
	// you have an additional reference to it.
	// return transfer: full, nullable: false
	@(link_name = "gst_sample_make_writable")
	sample_make_writable :: proc(sample: ^Sample) -> ^Sample ---
	// Set the buffer associated with @sample. @sample must be writable.
	@(link_name = "gst_sample_set_buffer")
	sample_set_buffer :: proc(sample: ^Sample, buffer: ^Buffer) ---
	// Set the buffer list associated with @sample. @sample must be writable.
	@(link_name = "gst_sample_set_buffer_list")
	sample_set_buffer_list :: proc(sample: ^Sample, buffer_list: ^BufferList) ---
	// Set the caps associated with @sample. @sample must be writable.
	@(link_name = "gst_sample_set_caps")
	sample_set_caps :: proc(sample: ^Sample, caps: ^Caps) ---
	// Set the info structure associated with @sample. @sample must be writable,
	// and @info must not have a parent set already.
	@(link_name = "gst_sample_set_info")
	sample_set_info :: proc(sample: ^Sample, info: ^Structure) -> b32 ---
	// Set the segment associated with @sample. @sample must be writable.
	@(link_name = "gst_sample_set_segment")
	sample_set_segment :: proc(sample: ^Sample, segment: ^Segment) ---
	@(link_name = "gst_segment_get_type")
	segment_get_type :: proc() -> c.size_t ---
	// Allocate a new #GstSegment structure and initialize it using
	// gst_segment_init().
	//
	// Free-function: gst_segment_free
	// return transfer: full, nullable: false
	@(link_name = "gst_segment_new")
	segment_new :: proc() -> ^Segment ---
	// Clip the given @start and @stop values to the segment boundaries given
	// in @segment. @start and @stop are compared and clipped to @segment
	// start and stop values.
	//
	// If the function returns %FALSE, @start and @stop are known to fall
	// outside of @segment and @clip_start and @clip_stop are not updated.
	//
	// When the function returns %TRUE, @clip_start and @clip_stop will be
	// updated. If @clip_start or @clip_stop are different from @start or @stop
	// respectively, the region fell partially in the segment.
	//
	// Note that when @stop is -1, @clip_stop will be set to the end of the
	// segment. Depending on the use case, this may or may not be what you want.
	@(link_name = "gst_segment_clip")
	segment_clip_c :: proc(segment: ^Segment, format: Format, start: u64, stop: u64, clip_start: ^u64, clip_stop: ^u64) -> b32 ---
	// Create a copy of given @segment.
	//
	// Free-function: gst_segment_free
	// return transfer: full, nullable: false
	@(link_name = "gst_segment_copy")
	segment_copy :: proc(segment: ^Segment) -> ^Segment ---
	// Copy the contents of @src into @dest.
	@(link_name = "gst_segment_copy_into")
	segment_copy_into :: proc(src: ^Segment, dest: ^Segment) ---
	// Update the segment structure with the field values of a seek event (see
	// gst_event_new_seek()).
	//
	// After calling this method, the segment field position and time will
	// contain the requested new position in the segment. The new requested
	// position in the segment depends on @rate and @start_type and @stop_type.
	//
	// For positive @rate, the new position in the segment is the new @segment
	// start field when it was updated with a @start_type different from
	// #GST_SEEK_TYPE_NONE. If no update was performed on @segment start position
	// (#GST_SEEK_TYPE_NONE), @start is ignored and @segment position is
	// unmodified.
	//
	// For negative @rate, the new position in the segment is the new @segment
	// stop field when it was updated with a @stop_type different from
	// #GST_SEEK_TYPE_NONE. If no stop was previously configured in the segment, the
	// duration of the segment will be used to update the stop position.
	// If no update was performed on @segment stop position (#GST_SEEK_TYPE_NONE),
	// @stop is ignored and @segment position is unmodified.
	//
	// The applied rate of the segment will be set to 1.0 by default.
	// If the caller can apply a rate change, it should update @segment
	// rate and applied_rate after calling this function.
	//
	// @update will be set to %TRUE if a seek should be performed to the segment
	// position field. This field can be %FALSE if, for example, only the @rate
	// has been changed but not the playback position.
	@(link_name = "gst_segment_do_seek")
	segment_do_seek_c :: proc(segment: ^Segment, rate: c.double, format: Format, flags: SeekFlags, start_type: SeekType, start: u64, stop_type: SeekType, stop: u64, update: ^b32) -> b32 ---
	// Free the allocated segment @segment.
	@(link_name = "gst_segment_free")
	segment_free :: proc(segment: ^Segment) ---
	// The start/position fields are set to 0 and the stop/duration
	// fields are set to -1 (unknown). The default rate of 1.0 and no
	// flags are set.
	//
	// Initialize @segment to its default values.
	@(link_name = "gst_segment_init")
	segment_init :: proc(segment: ^Segment, format: Format) ---
	// Checks for two segments being equal. Equality here is defined
	// as perfect equality, including floating point values.
	@(link_name = "gst_segment_is_equal")
	segment_is_equal :: proc(s0: ^Segment, s1: ^Segment) -> b32 ---
	// Adjust the values in @segment so that @offset is applied to all
	// future running-time calculations.
	@(link_name = "gst_segment_offset_running_time")
	segment_offset_running_time :: proc(segment: ^Segment, format: Format, offset: i64) -> b32 ---
	// Convert @running_time into a position in the segment so that
	// gst_segment_to_running_time() with that position returns @running_time.
	@(link_name = "gst_segment_position_from_running_time")
	segment_position_from_running_time :: proc(segment: ^Segment, format: Format, running_time: u64) -> u64 ---
	// Translate @running_time to the segment position using the currently configured
	// segment. Compared to gst_segment_position_from_running_time() this function can
	// return negative segment position.
	//
	// This function is typically used by elements that need to synchronize buffers
	// against the clock or each other.
	//
	// @running_time can be any value and the result of this function for values
	// outside of the segment is extrapolated.
	//
	// When 1 is returned, @running_time resulted in a positive position returned
	// in @position.
	//
	// When this function returns -1, the returned @position was < 0, and the value
	// in the position variable should be negated to get the real negative segment
	// position.
	@(link_name = "gst_segment_position_from_running_time_full")
	segment_position_from_running_time_full_c :: proc(segment: ^Segment, format: Format, running_time: u64, position: ^u64) -> c.int ---
	// Convert @stream_time into a position in the segment so that
	// gst_segment_to_stream_time() with that position returns @stream_time.
	@(link_name = "gst_segment_position_from_stream_time")
	segment_position_from_stream_time :: proc(segment: ^Segment, format: Format, stream_time: u64) -> u64 ---
	// Translate @stream_time to the segment position using the currently configured
	// segment. Compared to gst_segment_position_from_stream_time() this function can
	// return negative segment position.
	//
	// This function is typically used by elements that need to synchronize buffers
	// against the clock or each other.
	//
	// @stream_time can be any value and the result of this function for values outside
	// of the segment is extrapolated.
	//
	// When 1 is returned, @stream_time resulted in a positive position returned
	// in @position.
	//
	// When this function returns -1, the returned @position should be negated
	// to get the real negative segment position.
	@(link_name = "gst_segment_position_from_stream_time_full")
	segment_position_from_stream_time_full_c :: proc(segment: ^Segment, format: Format, stream_time: u64, position: ^u64) -> c.int ---
	// Adjust the start/stop and base values of @segment such that the next valid
	// buffer will be one with @running_time.
	@(link_name = "gst_segment_set_running_time")
	segment_set_running_time :: proc(segment: ^Segment, format: Format, running_time: u64) -> b32 ---
	// Convert @running_time into a position in the segment so that
	// gst_segment_to_running_time() with that position returns @running_time.
	@(link_name = "gst_segment_to_position")
	segment_to_position :: proc(segment: ^Segment, format: Format, running_time: u64) -> u64 ---
	// Translate @position to the total running time using the currently configured
	// segment. Position is a value between @segment start and stop time.
	//
	// This function is typically used by elements that need to synchronize to the
	// global clock in a pipeline. The running time is a constantly increasing value
	// starting from 0. When gst_segment_init() is called, this value will reset to
	// 0.
	//
	// This function returns -1 if the position is outside of @segment start and stop.
	@(link_name = "gst_segment_to_running_time")
	segment_to_running_time :: proc(segment: ^Segment, format: Format, position: u64) -> u64 ---
	// Translate @position to the total running time using the currently configured
	// segment. Compared to gst_segment_to_running_time() this function can return
	// negative running-time.
	//
	// This function is typically used by elements that need to synchronize buffers
	// against the clock or each other.
	//
	// @position can be any value and the result of this function for values outside
	// of the segment is extrapolated.
	//
	// When 1 is returned, @position resulted in a positive running-time returned
	// in @running_time.
	//
	// When this function returns -1, the returned @running_time should be negated
	// to get the real negative running time.
	@(link_name = "gst_segment_to_running_time_full")
	segment_to_running_time_full_c :: proc(segment: ^Segment, format: Format, position: u64, running_time: ^u64) -> c.int ---
	// Translate @position to stream time using the currently configured
	// segment. The @position value must be between @segment start and
	// stop value.
	//
	// This function is typically used by elements that need to operate on
	// the stream time of the buffers it receives, such as effect plugins.
	// In those use cases, @position is typically the buffer timestamp or
	// clock time that one wants to convert to the stream time.
	// The stream time is always between 0 and the total duration of the
	// media stream.
	@(link_name = "gst_segment_to_stream_time")
	segment_to_stream_time :: proc(segment: ^Segment, format: Format, position: u64) -> u64 ---
	// Translate @position to the total stream time using the currently configured
	// segment. Compared to gst_segment_to_stream_time() this function can return
	// negative stream-time.
	//
	// This function is typically used by elements that need to synchronize buffers
	// against the clock or each other.
	//
	// @position can be any value and the result of this function for values outside
	// of the segment is extrapolated.
	//
	// When 1 is returned, @position resulted in a positive stream-time returned
	// in @stream_time.
	//
	// When this function returns -1, the returned @stream_time should be negated
	// to get the real negative stream time.
	@(link_name = "gst_segment_to_stream_time_full")
	segment_to_stream_time_full_c :: proc(segment: ^Segment, format: Format, position: u64, stream_time: ^u64) -> c.int ---
	@(link_name = "gst_static_caps_get_type")
	static_caps_get_type :: proc() -> c.size_t ---
	// Cleans up the cached caps contained in @static_caps.
	@(link_name = "gst_static_caps_cleanup")
	static_caps_cleanup :: proc(static_caps: ^StaticCaps) ---
	// Converts a #GstStaticCaps to a #GstCaps.
	// return transfer: full, nullable: true
	@(link_name = "gst_static_caps_get")
	static_caps_get :: proc(static_caps: ^StaticCaps) -> ^Caps ---
	@(link_name = "gst_static_pad_template_get_type")
	static_pad_template_get_type :: proc() -> c.size_t ---
	// Converts a #GstStaticPadTemplate into a #GstPadTemplate.
	// return transfer: none, nullable: true
	@(link_name = "gst_static_pad_template_get")
	static_pad_template_get :: proc(pad_template: ^StaticPadTemplate) -> ^PadTemplate ---
	// Gets the capabilities of the static pad template.
	// return transfer: full, nullable: false
	@(link_name = "gst_static_pad_template_get_caps")
	static_pad_template_get_caps :: proc(templ: ^StaticPadTemplate) -> ^Caps ---
	@(link_name = "gst_structure_get_type")
	structure_get_type :: proc() -> c.size_t ---
	// Creates a #GstStructure from a string representation.
	// If end is not %NULL, a pointer to the place inside the given string
	// where parsing ended will be returned.
	//
	// Free-function: gst_structure_free
	// return transfer: full, nullable: true
	@(link_name = "gst_structure_from_string")
	structure_from_string_c :: proc(string_: cstring, end: ^cstring) -> ^Structure ---
	// Creates a new, empty #GstStructure with the given @name.
	//
	// See gst_structure_set_name() for constraints on the @name parameter.
	//
	// Free-function: gst_structure_free
	// return transfer: full, nullable: false
	@(link_name = "gst_structure_new_empty")
	structure_new_empty :: proc(name: cstring) -> ^Structure ---
	// Creates a #GstStructure from a string representation.
	// If end is not %NULL, a pointer to the place inside the given string
	// where parsing ended will be returned.
	//
	// The current implementation of serialization will lead to unexpected results
	// when there are nested #GstCaps / #GstStructure deeper than one level unless
	// the gst_structure_serialize() function is used (without
	// #GST_SERIALIZE_FLAG_BACKWARD_COMPAT)
	//
	// Free-function: gst_structure_free
	// return transfer: full, nullable: true
	@(link_name = "gst_structure_new_from_string")
	structure_new_from_string :: proc(string_: cstring) -> ^Structure ---
	// Creates a new, empty #GstStructure with the given name as a GQuark.
	//
	// Free-function: gst_structure_free
	// return transfer: full, nullable: false
	@(link_name = "gst_structure_new_id_empty")
	structure_new_id_empty :: proc(quark: glib.Quark) -> ^Structure ---
	// Creates a new, empty #GstStructure with the given name.
	//
	// Free-function: gst_structure_free
	// return transfer: full, nullable: false
	@(link_name = "gst_structure_new_id_str_empty")
	structure_new_id_str_empty :: proc(name: ^IdStr) -> ^Structure ---
	// Creates a new, empty #GstStructure with the given @name.
	//
	// See gst_structure_set_name() for constraints on the @name parameter.
	//
	// @name needs to be valid for the remaining lifetime of the process, e.g. has
	// to be a static string.
	//
	// Free-function: gst_structure_free
	// return transfer: full, nullable: false
	@(link_name = "gst_structure_new_static_str_empty")
	structure_new_static_str_empty :: proc(name: cstring) -> ^Structure ---
	// Tries intersecting @struct1 and @struct2 and reports whether the result
	// would not be empty.
	@(link_name = "gst_structure_can_intersect")
	structure_can_intersect :: proc(struct1: ^Structure, struct2: ^Structure) -> b32 ---
	// Duplicates a #GstStructure and all its fields and values.
	//
	// Free-function: gst_structure_free
	// return transfer: full, nullable: false
	@(link_name = "gst_structure_copy")
	structure_copy :: proc(structure: ^Structure) -> ^Structure ---
	// Calls the provided function once for each field in the #GstStructure. In
	// contrast to gst_structure_foreach(), the function may modify the fields.
	// In contrast to gst_structure_map_in_place(), the field is removed from
	// the structure if %FALSE is returned from the function.
	// The structure must be mutable.
	@(link_name = "gst_structure_filter_and_map_in_place")
	structure_filter_and_map_in_place :: proc(structure: ^Structure, func: StructureFilterMapFunc, user_data: rawptr) ---
	// Calls the provided function once for each field in the #GstStructure. In
	// contrast to gst_structure_foreach_id_str(), the function may modify the fields.
	// In contrast to gst_structure_map_in_place_id_str(), the field is removed from
	// the structure if %FALSE is returned from the function.
	// The structure must be mutable.
	@(link_name = "gst_structure_filter_and_map_in_place_id_str")
	structure_filter_and_map_in_place_id_str :: proc(structure: ^Structure, func: StructureFilterMapIdStrFunc, user_data: rawptr) ---
	// Fixate all values in @structure using gst_value_fixate().
	// @structure will be modified in-place and should be writable.
	@(link_name = "gst_structure_fixate")
	structure_fixate :: proc(structure: ^Structure) ---
	// Fixates a #GstStructure by changing the given field with its fixated value.
	@(link_name = "gst_structure_fixate_field")
	structure_fixate_field :: proc(structure: ^Structure, field_name: cstring) -> b32 ---
	// Fixates a #GstStructure by changing the given @field_name field to the given
	// @target boolean if that field is not fixed yet.
	@(link_name = "gst_structure_fixate_field_boolean")
	structure_fixate_field_boolean :: proc(structure: ^Structure, field_name: cstring, target: b32) -> b32 ---
	// Fixates a #GstStructure by changing the given field to the nearest
	// double to @target that is a subset of the existing field.
	@(link_name = "gst_structure_fixate_field_nearest_double")
	structure_fixate_field_nearest_double :: proc(structure: ^Structure, field_name: cstring, target: c.double) -> b32 ---
	// Fixates a #GstStructure by changing the given field to the nearest
	// fraction to @target_numerator/@target_denominator that is a subset
	// of the existing field.
	@(link_name = "gst_structure_fixate_field_nearest_fraction")
	structure_fixate_field_nearest_fraction :: proc(structure: ^Structure, field_name: cstring, target_numerator: c.int, target_denominator: c.int) -> b32 ---
	// Fixates a #GstStructure by changing the given field to the nearest
	// integer to @target that is a subset of the existing field.
	@(link_name = "gst_structure_fixate_field_nearest_int")
	structure_fixate_field_nearest_int :: proc(structure: ^Structure, field_name: cstring, target: c.int) -> b32 ---
	// Fixates a #GstStructure by changing the given @field_name field to the given
	// @target string if that field is not fixed yet.
	@(link_name = "gst_structure_fixate_field_string")
	structure_fixate_field_string :: proc(structure: ^Structure, field_name: cstring, target: cstring) -> b32 ---
	// Calls the provided function once for each field in the #GstStructure. The
	// function must not modify the fields. Also see gst_structure_map_in_place()
	// and gst_structure_filter_and_map_in_place().
	@(link_name = "gst_structure_foreach")
	structure_foreach :: proc(structure: ^Structure, func: StructureForeachFunc, user_data: rawptr) -> b32 ---
	// Calls the provided function once for each field in the #GstStructure. The
	// function must not modify the fields. Also see gst_structure_map_in_place_id_str()
	// and gst_structure_filter_and_map_in_place_id_str().
	@(link_name = "gst_structure_foreach_id_str")
	structure_foreach_id_str :: proc(structure: ^Structure, func: StructureForeachIdStrFunc, user_data: rawptr) -> b32 ---
	// Frees a #GstStructure and all its fields and values. The structure must not
	// have a parent when this function is called.
	@(link_name = "gst_structure_free")
	structure_free :: proc(structure: ^Structure) ---
	// This is useful in language bindings where unknown #GValue types are not
	// supported. This function will convert the %GST_TYPE_ARRAY into a newly
	// allocated #GValueArray and return it through @array. Be aware that this is
	// slower then getting the #GValue directly.
	@(link_name = "gst_structure_get_array")
	structure_get_array_c :: proc(structure: ^Structure, fieldname: cstring, array: ^^gobject.ValueArray) -> b32 ---
	// Sets the boolean pointed to by @value corresponding to the value of the
	// given field.  Caller is responsible for making sure the field exists
	// and has the correct type.
	@(link_name = "gst_structure_get_boolean")
	structure_get_boolean_c :: proc(structure: ^Structure, fieldname: cstring, value: ^b32) -> b32 ---
	// Set pointer pointed by @caps to the address of the value of type caps
	// correspondind to field with fieldname @fieldname. Caller is responsible
	// for making sure the field exists and has the correct type.
	@(link_name = "gst_structure_get_caps")
	structure_get_caps_c :: proc(structure: ^Structure, fieldname: cstring, caps: ^^Caps) -> b32 ---
	// Sets the clock time pointed to by @value corresponding to the clock time
	// of the given field.  Caller is responsible for making sure the field exists
	// and has the correct type.
	@(link_name = "gst_structure_get_clock_time")
	structure_get_clock_time_c :: proc(structure: ^Structure, fieldname: cstring, value: ^ClockTime) -> b32 ---
	// Sets the date pointed to by @value corresponding to the date of the
	// given field.  Caller is responsible for making sure the field exists
	// and has the correct type.
	//
	// On success @value will point to a newly-allocated copy of the date which
	// should be freed with g_date_free() when no longer needed (note: this is
	// inconsistent with e.g. gst_structure_get_string() which doesn't return a
	// copy of the string).
	@(link_name = "gst_structure_get_date")
	structure_get_date_c :: proc(structure: ^Structure, fieldname: cstring, value: ^^glib.Date) -> b32 ---
	// Sets the datetime pointed to by @value corresponding to the datetime of the
	// given field. Caller is responsible for making sure the field exists
	// and has the correct type.
	//
	// On success @value will point to a reference of the datetime which
	// should be unreffed with gst_date_time_unref() when no longer needed
	// (note: this is inconsistent with e.g. gst_structure_get_string()
	// which doesn't return a copy of the string).
	@(link_name = "gst_structure_get_date_time")
	structure_get_date_time_c :: proc(structure: ^Structure, fieldname: cstring, value: ^^DateTime) -> b32 ---
	// Sets the double pointed to by @value corresponding to the value of the
	// given field.  Caller is responsible for making sure the field exists
	// and has the correct type.
	@(link_name = "gst_structure_get_double")
	structure_get_double_c :: proc(structure: ^Structure, fieldname: cstring, value: ^c.double) -> b32 ---
	// Sets the int pointed to by @value corresponding to the value of the
	// given field.  Caller is responsible for making sure the field exists,
	// has the correct type and that the enumtype is correct.
	@(link_name = "gst_structure_get_enum")
	structure_get_enum_c :: proc(structure: ^Structure, fieldname: cstring, enumtype: c.size_t, value: ^c.int) -> b32 ---
	// Finds the field with the given name, and returns the type of the
	// value it contains.  If the field is not found, G_TYPE_INVALID is
	// returned.
	@(link_name = "gst_structure_get_field_type")
	structure_get_field_type :: proc(structure: ^Structure, fieldname: cstring) -> c.size_t ---
	// Sets the unsigned int pointed to by @value corresponding to the value of the
	// given field. Caller is responsible for making sure the field exists,
	// has the correct type and that the flagstype is correct.
	@(link_name = "gst_structure_get_flags")
	structure_get_flags_c :: proc(structure: ^Structure, fieldname: cstring, flags_type: c.size_t, value: ^c.uint) -> b32 ---
	// Read the GstFlagSet flags and mask out of the structure into the
	// provided pointers.
	@(link_name = "gst_structure_get_flagset")
	structure_get_flagset_c :: proc(structure: ^Structure, fieldname: cstring, value_flags: ^c.uint, value_mask: ^c.uint) -> b32 ---
	// Sets the integers pointed to by @value_numerator and @value_denominator
	// corresponding to the value of the given field.  Caller is responsible
	// for making sure the field exists and has the correct type.
	@(link_name = "gst_structure_get_fraction")
	structure_get_fraction_c :: proc(structure: ^Structure, fieldname: cstring, value_numerator: ^c.int, value_denominator: ^c.int) -> b32 ---
	// Sets the int pointed to by @value corresponding to the value of the
	// given field.  Caller is responsible for making sure the field exists
	// and has the correct type.
	@(link_name = "gst_structure_get_int")
	structure_get_int_c :: proc(structure: ^Structure, fieldname: cstring, value: ^c.int) -> b32 ---
	// Sets the #gint64 pointed to by @value corresponding to the value of the
	// given field. Caller is responsible for making sure the field exists
	// and has the correct type.
	@(link_name = "gst_structure_get_int64")
	structure_get_int64_c :: proc(structure: ^Structure, fieldname: cstring, value: ^i64) -> b32 ---
	// This is useful in language bindings where unknown #GValue types are not
	// supported. This function will convert the %GST_TYPE_LIST into a newly
	// allocated GValueArray and return it through @array. Be aware that this is
	// slower then getting the #GValue directly.
	@(link_name = "gst_structure_get_list")
	structure_get_list_c :: proc(structure: ^Structure, fieldname: cstring, array: ^^gobject.ValueArray) -> b32 ---
	// Get the name of @structure as a string.
	@(link_name = "gst_structure_get_name")
	structure_get_name :: proc(structure: ^Structure) -> cstring ---
	// Get the name of @structure as a GQuark.
	@(link_name = "gst_structure_get_name_id")
	structure_get_name_id :: proc(structure: ^Structure) -> glib.Quark ---
	// Get the name of @structure as a GstIdStr.
	@(link_name = "gst_structure_get_name_id_str")
	structure_get_name_id_str :: proc(structure: ^Structure) -> ^IdStr ---
	// Finds the field corresponding to @fieldname, and returns the string
	// contained in the field's value.  Caller is responsible for making
	// sure the field exists and has the correct type.
	//
	// The string should not be modified, and remains valid until the next
	// call to a gst_structure_*() function with the given structure.
	// return transfer: none, nullable: true
	@(link_name = "gst_structure_get_string")
	structure_get_string :: proc(structure: ^Structure, fieldname: cstring) -> cstring ---
	// Sets the uint pointed to by @value corresponding to the value of the
	// given field.  Caller is responsible for making sure the field exists
	// and has the correct type.
	@(link_name = "gst_structure_get_uint")
	structure_get_uint_c :: proc(structure: ^Structure, fieldname: cstring, value: ^c.uint) -> b32 ---
	// Sets the #guint64 pointed to by @value corresponding to the value of the
	// given field. Caller is responsible for making sure the field exists
	// and has the correct type.
	@(link_name = "gst_structure_get_uint64")
	structure_get_uint64_c :: proc(structure: ^Structure, fieldname: cstring, value: ^u64) -> b32 ---
	// Get the value of the field with name @fieldname.
	// return transfer: none, nullable: true
	@(link_name = "gst_structure_get_value")
	structure_get_value :: proc(structure: ^Structure, fieldname: cstring) -> ^gobject.Value ---
	// Check if @structure contains a field named @fieldname.
	@(link_name = "gst_structure_has_field")
	structure_has_field :: proc(structure: ^Structure, fieldname: cstring) -> b32 ---
	// Check if @structure contains a field named @fieldname and with GType @type.
	@(link_name = "gst_structure_has_field_typed")
	structure_has_field_typed :: proc(structure: ^Structure, fieldname: cstring, type_: c.size_t) -> b32 ---
	// Checks if the structure has the given name
	@(link_name = "gst_structure_has_name")
	structure_has_name :: proc(structure: ^Structure, name: cstring) -> b32 ---
	// Get the value of the field with GQuark @field.
	// return transfer: none, nullable: true
	@(link_name = "gst_structure_id_get_value")
	structure_id_get_value :: proc(structure: ^Structure, field: glib.Quark) -> ^gobject.Value ---
	// Check if @structure contains a field named @field.
	@(link_name = "gst_structure_id_has_field")
	structure_id_has_field :: proc(structure: ^Structure, field: glib.Quark) -> b32 ---
	// Check if @structure contains a field named @field and with GType @type.
	@(link_name = "gst_structure_id_has_field_typed")
	structure_id_has_field_typed :: proc(structure: ^Structure, field: glib.Quark, type_: c.size_t) -> b32 ---
	// Sets the field with the given GQuark @field to @value.  If the field
	// does not exist, it is created.  If the field exists, the previous
	// value is replaced and freed.
	@(link_name = "gst_structure_id_set_value")
	structure_id_set_value :: proc(structure: ^Structure, field: glib.Quark, value: ^gobject.Value) ---
	// Finds the field with the given name, and returns the type of the
	// value it contains.  If the field is not found, G_TYPE_INVALID is
	// returned.
	@(link_name = "gst_structure_id_str_get_field_type")
	structure_id_str_get_field_type :: proc(structure: ^Structure, fieldname: ^IdStr) -> c.size_t ---
	// Get the value of the field with name @fieldname.
	// return transfer: none, nullable: true
	@(link_name = "gst_structure_id_str_get_value")
	structure_id_str_get_value :: proc(structure: ^Structure, fieldname: ^IdStr) -> ^gobject.Value ---
	// Check if @structure contains a field named @fieldname.
	@(link_name = "gst_structure_id_str_has_field")
	structure_id_str_has_field :: proc(structure: ^Structure, fieldname: ^IdStr) -> b32 ---
	// Check if @structure contains a field named @fieldname and with GType @type.
	@(link_name = "gst_structure_id_str_has_field_typed")
	structure_id_str_has_field_typed :: proc(structure: ^Structure, fieldname: ^IdStr, type_: c.size_t) -> b32 ---
	// Get the name (as a GstIdStr) of the given field number,
	// counting from 0 onwards.
	@(link_name = "gst_structure_id_str_nth_field_name")
	structure_id_str_nth_field_name :: proc(structure: ^Structure, index: c.uint) -> ^IdStr ---
	// Removes the field with the given name.  If the field with the given
	// name does not exist, the structure is unchanged.
	@(link_name = "gst_structure_id_str_remove_field")
	structure_id_str_remove_field :: proc(structure: ^Structure, fieldname: ^IdStr) ---
	// Sets the field with the given name @field to @value.  If the field
	// does not exist, it is created.  If the field exists, the previous
	// value is replaced and freed.
	@(link_name = "gst_structure_id_str_set_value")
	structure_id_str_set_value :: proc(structure: ^Structure, fieldname: ^IdStr, value: ^gobject.Value) ---
	// Sets the field with the given GstIdStr @field to @value.  If the field
	// does not exist, it is created.  If the field exists, the previous
	// value is replaced and freed.
	@(link_name = "gst_structure_id_str_take_value")
	structure_id_str_take_value :: proc(structure: ^Structure, fieldname: ^IdStr, value: ^gobject.Value) ---
	// Sets the field with the given GQuark @field to @value.  If the field
	// does not exist, it is created.  If the field exists, the previous
	// value is replaced and freed.
	@(link_name = "gst_structure_id_take_value")
	structure_id_take_value :: proc(structure: ^Structure, field: glib.Quark, value: ^gobject.Value) ---
	// Intersects @struct1 and @struct2 and returns the intersection.
	// return transfer: full, nullable: true
	@(link_name = "gst_structure_intersect")
	structure_intersect :: proc(struct1: ^Structure, struct2: ^Structure) -> ^Structure ---
	// Tests if the two #GstStructure are equal.
	@(link_name = "gst_structure_is_equal")
	structure_is_equal :: proc(structure1: ^Structure, structure2: ^Structure) -> b32 ---
	// Checks if @subset is a subset of @superset, i.e. has the same
	// structure name and for all fields that are existing in @superset,
	// @subset has a value that is a subset of the value in @superset.
	@(link_name = "gst_structure_is_subset")
	structure_is_subset :: proc(subset: ^Structure, superset: ^Structure) -> b32 ---
	// Checks if the structure is writable. %TRUE if parent
	// is not set or its refcount is 1, %FALSE otherwise.
	@(link_name = "gst_structure_is_writable")
	structure_is_writable :: proc(structure: ^Structure) -> b32 ---
	// Calls the provided function once for each field in the #GstStructure. In
	// contrast to gst_structure_foreach(), the function may modify but not delete the
	// fields. The structure must be mutable.
	@(link_name = "gst_structure_map_in_place")
	structure_map_in_place :: proc(structure: ^Structure, func: StructureMapFunc, user_data: rawptr) -> b32 ---
	// Calls the provided function once for each field in the #GstStructure. In
	// contrast to gst_structure_foreach_id_str(), the function may modify but not delete the
	// fields. The structure must be mutable.
	@(link_name = "gst_structure_map_in_place_id_str")
	structure_map_in_place_id_str :: proc(structure: ^Structure, func: StructureMapIdStrFunc, user_data: rawptr) -> b32 ---
	// Get the number of fields in the structure.
	@(link_name = "gst_structure_n_fields")
	structure_n_fields :: proc(structure: ^Structure) -> c.int ---
	// Get the name of the given field number, counting from 0 onwards.
	@(link_name = "gst_structure_nth_field_name")
	structure_nth_field_name :: proc(structure: ^Structure, index: c.uint) -> cstring ---
	// Removes all fields in a GstStructure.
	@(link_name = "gst_structure_remove_all_fields")
	structure_remove_all_fields :: proc(structure: ^Structure) ---
	// Removes the field with the given name.  If the field with the given
	// name does not exist, the structure is unchanged.
	@(link_name = "gst_structure_remove_field")
	structure_remove_field :: proc(structure: ^Structure, fieldname: cstring) ---
	// Converts @structure to a human-readable string representation.
	//
	// This version of the caps serialization function introduces support for nested
	// structures and caps but the resulting strings won't be parsable with
	// GStreamer prior to 1.20 unless #GST_SERIALIZE_FLAG_BACKWARD_COMPAT is passed
	// as @flag.
	//
	// %GST_SERIALIZE_FLAG_STRICT flags is not allowed because it would make this
	// function nullable which is an API break for bindings.
	// Use gst_structure_serialize_full() instead.
	//
	// Free-function: g_free
	// return transfer: full, nullable: false
	@(link_name = "gst_structure_serialize")
	structure_serialize :: proc(structure: ^Structure, flags: SerializeFlags) -> cstring ---
	// Alias for gst_structure_serialize() but with nullable annotation because it
	// can return %NULL when %GST_SERIALIZE_FLAG_STRICT flag is set.
	// return transfer: full, nullable: true
	@(link_name = "gst_structure_serialize_full")
	structure_serialize_full :: proc(structure: ^Structure, flags: SerializeFlags) -> cstring ---
	// This is useful in language bindings where unknown GValue types are not
	// supported. This function will convert a @array to %GST_TYPE_ARRAY and set
	// the field specified by @fieldname.  Be aware that this is slower then using
	// %GST_TYPE_ARRAY in a #GValue directly.
	@(link_name = "gst_structure_set_array")
	structure_set_array :: proc(structure: ^Structure, fieldname: cstring, array: ^gobject.ValueArray) ---
	// This is useful in language bindings where unknown GValue types are not
	// supported. This function will convert a @array to %GST_TYPE_LIST and set
	// the field specified by @fieldname. Be aware that this is slower then using
	// %GST_TYPE_LIST in a #GValue directly.
	@(link_name = "gst_structure_set_list")
	structure_set_list :: proc(structure: ^Structure, fieldname: cstring, array: ^gobject.ValueArray) ---
	// Sets the name of the structure to the given @name.  The string
	// provided is copied before being used. It must not be empty, start with a
	// letter and can be followed by letters, numbers and any of "/-_.:".
	@(link_name = "gst_structure_set_name")
	structure_set_name :: proc(structure: ^Structure, name: cstring) ---
	// Sets the name of the structure to the given @name.  The string
	// provided is copied before being used. It must not be empty, start with a
	// letter and can be followed by letters, numbers and any of "/-_.:".
	@(link_name = "gst_structure_set_name_id_str")
	structure_set_name_id_str :: proc(structure: ^Structure, name: ^IdStr) ---
	// Sets the name of the structure to the given @name.  The string
	// provided is copied before being used. It must not be empty, start with a
	// letter and can be followed by letters, numbers and any of "/-_.:".
	//
	// @name needs to be valid for the remaining lifetime of the process, e.g. has
	// to be a static string.
	@(link_name = "gst_structure_set_name_static_str")
	structure_set_name_static_str :: proc(structure: ^Structure, name: cstring) ---
	// Sets the field with the given name @field to @value.  If the field
	// does not exist, it is created.  If the field exists, the previous
	// value is replaced and freed.
	@(link_name = "gst_structure_set_value")
	structure_set_value :: proc(structure: ^Structure, fieldname: cstring, value: ^gobject.Value) ---
	// Sets the field with the given name @field to @value.  If the field
	// does not exist, it is created.  If the field exists, the previous
	// value is replaced and freed.
	//
	// @fieldname needs to be valid for the remaining lifetime of the process, e.g.
	// has to be a static string.
	@(link_name = "gst_structure_set_value_static_str")
	structure_set_value_static_str :: proc(structure: ^Structure, fieldname: cstring, value: ^gobject.Value) ---
	// Sets the field with the given name @field to @value.  If the field
	// does not exist, it is created.  If the field exists, the previous
	// value is replaced and freed. The function will take ownership of @value.
	@(link_name = "gst_structure_take_value")
	structure_take_value :: proc(structure: ^Structure, fieldname: cstring, value: ^gobject.Value) ---
	// Sets the field with the given name @field to @value.  If the field
	// does not exist, it is created.  If the field exists, the previous
	// value is replaced and freed. The function will take ownership of @value.
	//
	// @fieldname needs to be valid for the remaining lifetime of the process, e.g.
	// has to be a static string.
	@(link_name = "gst_structure_take_value_static_str")
	structure_take_value_static_str :: proc(structure: ^Structure, fieldname: cstring, value: ^gobject.Value) ---
	// Converts @structure to a human-readable string representation.
	//
	// For debugging purposes its easier to do something like this: |[<!--
	// language="C" --> GST_LOG ("structure is %" GST_PTR_FORMAT, structure);
	// ]|
	// This prints the structure in human readable form.
	//
	// This function will lead to unexpected results when there are nested #GstCaps
	// / #GstStructure deeper than one level, you should user
	// gst_structure_serialize_full() instead for those cases.
	//
	// Free-function: g_free
	// return transfer: full, nullable: false
	@(link_name = "gst_structure_to_string")
	structure_to_string :: proc(structure: ^Structure) -> cstring ---
	@(link_name = "gst_tag_list_get_type")
	tag_list_get_type :: proc() -> c.size_t ---
	// Creates a new empty GstTagList.
	//
	// Free-function: gst_tag_list_unref
	// return transfer: full, nullable: false
	@(link_name = "gst_tag_list_new_empty")
	tag_list_new_empty :: proc() -> ^TagList ---
	// Deserializes a tag list.
	// return transfer: full, nullable: true
	@(link_name = "gst_tag_list_new_from_string")
	tag_list_new_from_string :: proc(str: cstring) -> ^TagList ---
	// Sets the GValue for a given tag using the specified mode.
	@(link_name = "gst_tag_list_add_value")
	tag_list_add_value :: proc(list: ^TagList, mode: TagMergeMode, tag: cstring, value: ^gobject.Value) ---
	// Creates a new #GstTagList as a copy of the old @taglist. The new taglist
	// will have a refcount of 1, owned by the caller, and will be writable as
	// a result.
	//
	// Note that this function is the semantic equivalent of a gst_tag_list_ref()
	// followed by a gst_tag_list_make_writable(). If you only want to hold on to a
	// reference to the data, you should use gst_tag_list_ref().
	//
	// When you are finished with the taglist, call gst_tag_list_unref() on it.
	// return transfer: full, nullable: false
	@(link_name = "gst_tag_list_copy")
	tag_list_copy :: proc(taglist: ^TagList) -> ^TagList ---
	// Calls the given function for each tag inside the tag list. Note that if there
	// is no tag, the function won't be called at all.
	@(link_name = "gst_tag_list_foreach")
	tag_list_foreach :: proc(list: ^TagList, func: TagForeachFunc, user_data: rawptr) ---
	// Copies the contents for the given tag into the value, merging multiple values
	// into one if multiple values are associated with the tag.
	@(link_name = "gst_tag_list_get_boolean")
	tag_list_get_boolean_c :: proc(list: ^TagList, tag: cstring, value: ^b32) -> b32 ---
	// Gets the value that is at the given index for the given tag in the given
	// list.
	@(link_name = "gst_tag_list_get_boolean_index")
	tag_list_get_boolean_index_c :: proc(list: ^TagList, tag: cstring, index: c.uint, value: ^b32) -> b32 ---
	// Copies the first date for the given tag in the taglist into the variable
	// pointed to by @value. Free the date with g_date_free() when it is no longer
	// needed.
	//
	// Free-function: g_date_free
	@(link_name = "gst_tag_list_get_date")
	tag_list_get_date_c :: proc(list: ^TagList, tag: cstring, value: ^^glib.Date) -> b32 ---
	// Gets the date that is at the given index for the given tag in the given
	// list and copies it into the variable pointed to by @value. Free the date
	// with g_date_free() when it is no longer needed.
	//
	// Free-function: g_date_free
	@(link_name = "gst_tag_list_get_date_index")
	tag_list_get_date_index_c :: proc(list: ^TagList, tag: cstring, index: c.uint, value: ^^glib.Date) -> b32 ---
	// Copies the first datetime for the given tag in the taglist into the variable
	// pointed to by @value. Unref the date with gst_date_time_unref() when
	// it is no longer needed.
	//
	// Free-function: gst_date_time_unref
	@(link_name = "gst_tag_list_get_date_time")
	tag_list_get_date_time_c :: proc(list: ^TagList, tag: cstring, value: ^^DateTime) -> b32 ---
	// Gets the datetime that is at the given index for the given tag in the given
	// list and copies it into the variable pointed to by @value. Unref the datetime
	// with gst_date_time_unref() when it is no longer needed.
	//
	// Free-function: gst_date_time_unref
	@(link_name = "gst_tag_list_get_date_time_index")
	tag_list_get_date_time_index_c :: proc(list: ^TagList, tag: cstring, index: c.uint, value: ^^DateTime) -> b32 ---
	// Copies the contents for the given tag into the value, merging multiple values
	// into one if multiple values are associated with the tag.
	@(link_name = "gst_tag_list_get_double")
	tag_list_get_double_c :: proc(list: ^TagList, tag: cstring, value: ^c.double) -> b32 ---
	// Gets the value that is at the given index for the given tag in the given
	// list.
	@(link_name = "gst_tag_list_get_double_index")
	tag_list_get_double_index_c :: proc(list: ^TagList, tag: cstring, index: c.uint, value: ^c.double) -> b32 ---
	// Copies the contents for the given tag into the value, merging multiple values
	// into one if multiple values are associated with the tag.
	@(link_name = "gst_tag_list_get_float")
	tag_list_get_float_c :: proc(list: ^TagList, tag: cstring, value: ^c.float) -> b32 ---
	// Gets the value that is at the given index for the given tag in the given
	// list.
	@(link_name = "gst_tag_list_get_float_index")
	tag_list_get_float_index_c :: proc(list: ^TagList, tag: cstring, index: c.uint, value: ^c.float) -> b32 ---
	// Copies the contents for the given tag into the value, merging multiple values
	// into one if multiple values are associated with the tag.
	@(link_name = "gst_tag_list_get_int")
	tag_list_get_int_c :: proc(list: ^TagList, tag: cstring, value: ^c.int) -> b32 ---
	// Copies the contents for the given tag into the value, merging multiple values
	// into one if multiple values are associated with the tag.
	@(link_name = "gst_tag_list_get_int64")
	tag_list_get_int64_c :: proc(list: ^TagList, tag: cstring, value: ^i64) -> b32 ---
	// Gets the value that is at the given index for the given tag in the given
	// list.
	@(link_name = "gst_tag_list_get_int64_index")
	tag_list_get_int64_index_c :: proc(list: ^TagList, tag: cstring, index: c.uint, value: ^i64) -> b32 ---
	// Gets the value that is at the given index for the given tag in the given
	// list.
	@(link_name = "gst_tag_list_get_int_index")
	tag_list_get_int_index_c :: proc(list: ^TagList, tag: cstring, index: c.uint, value: ^c.int) -> b32 ---
	// Copies the contents for the given tag into the value, merging multiple values
	// into one if multiple values are associated with the tag.
	@(link_name = "gst_tag_list_get_pointer")
	tag_list_get_pointer :: proc(list: ^TagList, tag: cstring, value: ^rawptr) -> b32 ---
	// Gets the value that is at the given index for the given tag in the given
	// list.
	@(link_name = "gst_tag_list_get_pointer_index")
	tag_list_get_pointer_index :: proc(list: ^TagList, tag: cstring, index: c.uint, value: ^rawptr) -> b32 ---
	// Copies the first sample for the given tag in the taglist into the variable
	// pointed to by @sample. Free the sample with gst_sample_unref() when it is
	// no longer needed. You can retrieve the buffer from the sample using
	// gst_sample_get_buffer() and the associated caps (if any) with
	// gst_sample_get_caps().
	//
	// Free-function: gst_sample_unref
	@(link_name = "gst_tag_list_get_sample")
	tag_list_get_sample_c :: proc(list: ^TagList, tag: cstring, sample: ^^Sample) -> b32 ---
	// Gets the sample that is at the given index for the given tag in the given
	// list and copies it into the variable pointed to by @sample. Free the sample
	// with gst_sample_unref() when it is no longer needed. You can retrieve the
	// buffer from the sample using gst_sample_get_buffer() and the associated
	// caps (if any) with gst_sample_get_caps().
	//
	// Free-function: gst_sample_unref
	@(link_name = "gst_tag_list_get_sample_index")
	tag_list_get_sample_index_c :: proc(list: ^TagList, tag: cstring, index: c.uint, sample: ^^Sample) -> b32 ---
	// Gets the scope of @list.
	@(link_name = "gst_tag_list_get_scope")
	tag_list_get_scope :: proc(list: ^TagList) -> TagScope ---
	// Copies the contents for the given tag into the value, possibly merging
	// multiple values into one if multiple values are associated with the tag.
	//
	// Use gst_tag_list_get_string_index (list, tag, 0, value) if you want
	// to retrieve the first string associated with this tag unmodified.
	//
	// The resulting string in @value will be in UTF-8 encoding and should be
	// freed by the caller using g_free when no longer needed. The
	// returned string is also guaranteed to be non-%NULL and non-empty.
	//
	// Free-function: g_free
	@(link_name = "gst_tag_list_get_string")
	tag_list_get_string_c :: proc(list: ^TagList, tag: cstring, value: ^cstring) -> b32 ---
	// Gets the value that is at the given index for the given tag in the given
	// list.
	//
	// The resulting string in @value will be in UTF-8 encoding and should be
	// freed by the caller using g_free when no longer needed. The
	// returned string is also guaranteed to be non-%NULL and non-empty.
	//
	// Free-function: g_free
	@(link_name = "gst_tag_list_get_string_index")
	tag_list_get_string_index_c :: proc(list: ^TagList, tag: cstring, index: c.uint, value: ^cstring) -> b32 ---
	// Checks how many value are stored in this tag list for the given tag.
	@(link_name = "gst_tag_list_get_tag_size")
	tag_list_get_tag_size :: proc(list: ^TagList, tag: cstring) -> c.uint ---
	// Copies the contents for the given tag into the value, merging multiple values
	// into one if multiple values are associated with the tag.
	@(link_name = "gst_tag_list_get_uint")
	tag_list_get_uint_c :: proc(list: ^TagList, tag: cstring, value: ^c.uint) -> b32 ---
	// Copies the contents for the given tag into the value, merging multiple values
	// into one if multiple values are associated with the tag.
	@(link_name = "gst_tag_list_get_uint64")
	tag_list_get_uint64_c :: proc(list: ^TagList, tag: cstring, value: ^u64) -> b32 ---
	// Gets the value that is at the given index for the given tag in the given
	// list.
	@(link_name = "gst_tag_list_get_uint64_index")
	tag_list_get_uint64_index_c :: proc(list: ^TagList, tag: cstring, index: c.uint, value: ^u64) -> b32 ---
	// Gets the value that is at the given index for the given tag in the given
	// list.
	@(link_name = "gst_tag_list_get_uint_index")
	tag_list_get_uint_index_c :: proc(list: ^TagList, tag: cstring, index: c.uint, value: ^c.uint) -> b32 ---
	// Gets the value that is at the given index for the given tag in the given
	// list.
	// return transfer: none, nullable: true
	@(link_name = "gst_tag_list_get_value_index")
	tag_list_get_value_index :: proc(list: ^TagList, tag: cstring, index: c.uint) -> ^gobject.Value ---
	// Inserts the tags of the @from list into the first list using the given mode.
	@(link_name = "gst_tag_list_insert")
	tag_list_insert :: proc(into: ^TagList, from: ^TagList, mode: TagMergeMode) ---
	// Checks if the given taglist is empty.
	@(link_name = "gst_tag_list_is_empty")
	tag_list_is_empty :: proc(list: ^TagList) -> b32 ---
	// Checks if the two given taglists are equal.
	@(link_name = "gst_tag_list_is_equal")
	tag_list_is_equal :: proc(list1: ^TagList, list2: ^TagList) -> b32 ---
	// Tests if you can safely modify @taglist. It is only safe to modify taglist when
	// there is only one owner of the taglist - ie, the object is writable.
	@(link_name = "gst_tag_list_is_writable")
	tag_list_is_writable :: proc(taglist: ^TagList) -> b32 ---
	// Returns a writable copy of @taglist.
	//
	// If there is only one reference count on @taglist, the caller must be the owner,
	// and so this function will return the taglist object unchanged. If on the other
	// hand there is more than one reference on the object, a new taglist object will
	// be returned. The caller's reference on @taglist will be removed, and instead the
	// caller will own a reference to the returned object.
	//
	// In short, this function unrefs the taglist in the argument and refs the taglist
	// that it returns. Don't access the argument after calling this function. See
	// also: gst_tag_list_ref().
	// return transfer: full, nullable: false
	@(link_name = "gst_tag_list_make_writable")
	tag_list_make_writable :: proc(taglist: ^TagList) -> ^TagList ---
	// Merges the two given lists into a new list. If one of the lists is %NULL, a
	// copy of the other is returned. If both lists are %NULL, %NULL is returned.
	//
	// Free-function: gst_tag_list_unref
	// return transfer: full, nullable: true
	@(link_name = "gst_tag_list_merge")
	tag_list_merge :: proc(list1: ^TagList, list2: ^TagList, mode: TagMergeMode) -> ^TagList ---
	// Get the number of tags in @list.
	@(link_name = "gst_tag_list_n_tags")
	tag_list_n_tags :: proc(list: ^TagList) -> c.int ---
	// Get the name of the tag in @list at @index.
	@(link_name = "gst_tag_list_nth_tag_name")
	tag_list_nth_tag_name :: proc(list: ^TagList, index: c.uint) -> cstring ---
	// Peeks at the value that is at the given index for the given tag in the given
	// list.
	//
	// The resulting string in @value will be in UTF-8 encoding and doesn't need
	// to be freed by the caller. The returned string is also guaranteed to
	// be non-%NULL and non-empty.
	@(link_name = "gst_tag_list_peek_string_index")
	tag_list_peek_string_index_c :: proc(list: ^TagList, tag: cstring, index: c.uint, value: ^cstring) -> b32 ---
	// Removes the given tag from the taglist.
	@(link_name = "gst_tag_list_remove_tag")
	tag_list_remove_tag :: proc(list: ^TagList, tag: cstring) ---
	// Sets the scope of @list to @scope. By default the scope
	// of a taglist is stream scope.
	@(link_name = "gst_tag_list_set_scope")
	tag_list_set_scope :: proc(list: ^TagList, scope: TagScope) ---
	// Serializes a tag list to a string.
	// return transfer: full, nullable: false
	@(link_name = "gst_tag_list_to_string")
	tag_list_to_string :: proc(list: ^TagList) -> cstring ---
	@(link_name = "gst_toc_get_type")
	toc_get_type :: proc() -> c.size_t ---
	// Create a new #GstToc structure.
	// return transfer: full, nullable: false
	@(link_name = "gst_toc_new")
	toc_new :: proc(scope: TocScope) -> ^Toc ---
	// Appends the #GstTocEntry @entry to @toc.
	@(link_name = "gst_toc_append_entry")
	toc_append_entry :: proc(toc: ^Toc, entry: ^TocEntry) ---
	@(link_name = "gst_toc_dump")
	toc_dump :: proc(toc: ^Toc) ---
	// Find #GstTocEntry with given @uid in the @toc.
	// return transfer: none, nullable: true
	@(link_name = "gst_toc_find_entry")
	toc_find_entry :: proc(toc: ^Toc, uid: cstring) -> ^TocEntry ---
	// Gets the list of #GstTocEntry of @toc.
	@(link_name = "gst_toc_get_entries")
	toc_get_entries :: proc(toc: ^Toc) -> ^glib.List ---
	@(link_name = "gst_toc_get_scope")
	toc_get_scope :: proc(toc: ^Toc) -> TocScope ---
	// Gets the tags for @toc.
	// return transfer: none, nullable: true
	@(link_name = "gst_toc_get_tags")
	toc_get_tags :: proc(toc: ^Toc) -> ^TagList ---
	// Merge @tags into the existing tags of @toc using @mode.
	@(link_name = "gst_toc_merge_tags")
	toc_merge_tags :: proc(toc: ^Toc, tags: ^TagList, mode: TagMergeMode) ---
	// Set a #GstTagList with tags for the complete @toc.
	@(link_name = "gst_toc_set_tags")
	toc_set_tags :: proc(toc: ^Toc, tags: ^TagList) ---
	@(link_name = "gst_toc_entry_get_type")
	toc_entry_get_type :: proc() -> c.size_t ---
	// Create new #GstTocEntry structure.
	// return transfer: full, nullable: false
	@(link_name = "gst_toc_entry_new")
	toc_entry_new :: proc(type_: TocEntryType, uid: cstring) -> ^TocEntry ---
	// Appends the #GstTocEntry @subentry to @entry.
	@(link_name = "gst_toc_entry_append_sub_entry")
	toc_entry_append_sub_entry :: proc(entry: ^TocEntry, subentry: ^TocEntry) ---
	@(link_name = "gst_toc_entry_get_entry_type")
	toc_entry_get_entry_type :: proc(entry: ^TocEntry) -> TocEntryType ---
	// Get @loop_type and @repeat_count values from the @entry and write them into
	// appropriate storages. Loops are e.g. used by sampled instruments. GStreamer
	// is not automatically applying the loop. The application can process this
	// meta data and use it e.g. to send a seek-event to loop a section.
	@(link_name = "gst_toc_entry_get_loop")
	toc_entry_get_loop_c :: proc(entry: ^TocEntry, loop_type: ^TocLoopType, repeat_count: ^c.int) -> b32 ---
	// Gets the parent #GstTocEntry of @entry.
	// return transfer: none, nullable: true
	@(link_name = "gst_toc_entry_get_parent")
	toc_entry_get_parent :: proc(entry: ^TocEntry) -> ^TocEntry ---
	// Get @start and @stop values from the @entry and write them into appropriate
	// storages.
	@(link_name = "gst_toc_entry_get_start_stop_times")
	toc_entry_get_start_stop_times_c :: proc(entry: ^TocEntry, start: ^i64, stop: ^i64) -> b32 ---
	// Gets the sub-entries of @entry.
	@(link_name = "gst_toc_entry_get_sub_entries")
	toc_entry_get_sub_entries :: proc(entry: ^TocEntry) -> ^glib.List ---
	// Gets the tags for @entry.
	// return transfer: none, nullable: true
	@(link_name = "gst_toc_entry_get_tags")
	toc_entry_get_tags :: proc(entry: ^TocEntry) -> ^TagList ---
	// Gets the parent #GstToc of @entry.
	// return transfer: none, nullable: true
	@(link_name = "gst_toc_entry_get_toc")
	toc_entry_get_toc :: proc(entry: ^TocEntry) -> ^Toc ---
	// Gets the UID of @entry.
	@(link_name = "gst_toc_entry_get_uid")
	toc_entry_get_uid :: proc(entry: ^TocEntry) -> cstring ---
	@(link_name = "gst_toc_entry_is_alternative")
	toc_entry_is_alternative :: proc(entry: ^TocEntry) -> b32 ---
	@(link_name = "gst_toc_entry_is_sequence")
	toc_entry_is_sequence :: proc(entry: ^TocEntry) -> b32 ---
	// Merge @tags into the existing tags of @entry using @mode.
	@(link_name = "gst_toc_entry_merge_tags")
	toc_entry_merge_tags :: proc(entry: ^TocEntry, tags: ^TagList, mode: TagMergeMode) ---
	// Set @loop_type and @repeat_count values for the @entry.
	@(link_name = "gst_toc_entry_set_loop")
	toc_entry_set_loop :: proc(entry: ^TocEntry, loop_type: TocLoopType, repeat_count: c.int) ---
	// Set @start and @stop values for the @entry.
	@(link_name = "gst_toc_entry_set_start_stop_times")
	toc_entry_set_start_stop_times :: proc(entry: ^TocEntry, start: i64, stop: i64) ---
	// Set a #GstTagList with tags for the complete @entry.
	@(link_name = "gst_toc_entry_set_tags")
	toc_entry_set_tags :: proc(entry: ^TocEntry, tags: ^TagList) ---
	// Sets whether the tracer should use structure parameters for configuration.
	// This function configures how parameters should be passed when instantiating
	// the tracer.
	//
	// This is typically called in the tracer's class initialization function to
	// indicate its parameter handling preference.
	@(link_name = "gst_tracer_class_set_use_structure_params")
	tracer_class_set_use_structure_params :: proc(tracer_class: ^TracerClass, use_structure_params: b32) ---
	// If set, the tracer subsystem will consider parameters passed to the
	// `GST_TRACERS` environment variable as a #GstStructure and use its
	// fields as properties to instanciate the tracer.
	@(link_name = "gst_tracer_class_uses_structure_params")
	tracer_class_uses_structure_params :: proc(tracer_class: ^TracerClass) -> b32 ---
	@(link_name = "gst_type_find_get_type")
	type_find_get_type :: proc() -> c.size_t ---
	// Get the length of the data stream.
	@(link_name = "gst_type_find_get_length")
	type_find_get_length :: proc(find: ^TypeFind) -> u64 ---
	// Returns the @size bytes of the stream to identify beginning at offset. If
	// offset is a positive number, the offset is relative to the beginning of the
	// stream, if offset is a negative number the offset is relative to the end of
	// the stream. The returned memory is valid until the typefinding function
	// returns and must not be freed.
	// return transfer: none, nullable: true
	@(link_name = "gst_type_find_peek")
	type_find_peek_c :: proc(find: ^TypeFind, offset: i64, size: ^c.uint) -> [^]u8 ---
	// If a #GstTypeFindFunction calls this function it suggests the caps with the
	// given probability. A #GstTypeFindFunction may supply different suggestions
	// in one call.
	// It is up to the caller of the #GstTypeFindFunction to interpret these values.
	@(link_name = "gst_type_find_suggest")
	type_find_suggest :: proc(find: ^TypeFind, probability: c.uint, caps: ^Caps) ---
	// If a #GstTypeFindFunction calls this function it suggests caps of the
	// given @media_type with the given @probability.
	//
	// This function is similar to gst_type_find_suggest_simple(), but uses
	// a #GstCaps with no fields.
	@(link_name = "gst_type_find_suggest_empty_simple")
	type_find_suggest_empty_simple :: proc(find: ^TypeFind, probability: c.uint, media_type: cstring) ---
	@(link_name = "gst_uri_get_type")
	uri_get_type :: proc() -> c.size_t ---
	// Creates a new #GstUri object with the given URI parts. The path and query
	// strings will be broken down into their elements. All strings should not be
	// escaped except where indicated.
	// return transfer: full, nullable: false
	@(link_name = "gst_uri_new")
	uri_new :: proc(scheme: cstring, userinfo: cstring, host: cstring, port: c.uint, path: cstring, query: cstring, fragment: cstring) -> ^Uri ---
	// Append a path onto the end of the path in the URI. The path is not
	// normalized, call #gst_uri_normalize() to normalize the path.
	@(link_name = "gst_uri_append_path")
	uri_append_path :: proc(uri: ^Uri, relative_path: cstring) -> b32 ---
	// Append a single path segment onto the end of the URI path.
	@(link_name = "gst_uri_append_path_segment")
	uri_append_path_segment :: proc(uri: ^Uri, path_segment: cstring) -> b32 ---
	// Create a new #GstUri object with the same data as this #GstUri object.
	// If @uri is %NULL then returns %NULL.
	// return transfer: full, nullable: false
	@(link_name = "gst_uri_copy")
	uri_copy :: proc(uri: ^Uri) -> ^Uri ---
	// Compares two #GstUri objects to see if they represent the same normalized
	// URI.
	@(link_name = "gst_uri_equal")
	uri_equal :: proc(first: ^Uri, second: ^Uri) -> b32 ---
	// Like gst_uri_from_string() but also joins with a base URI.
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_from_string_with_base")
	uri_from_string_with_base :: proc(base: ^Uri, uri: cstring) -> ^Uri ---
	// Get the fragment name from the URI or %NULL if it doesn't exist.
	// If @uri is %NULL then returns %NULL.
	// return transfer: none, nullable: true
	@(link_name = "gst_uri_get_fragment")
	uri_get_fragment :: proc(uri: ^Uri) -> cstring ---
	// Get the host name from the URI or %NULL if it doesn't exist.
	// If @uri is %NULL then returns %NULL.
	// return transfer: none, nullable: true
	@(link_name = "gst_uri_get_host")
	uri_get_host :: proc(uri: ^Uri) -> cstring ---
	// Get the media fragment table from the URI, as defined by "Media Fragments URI 1.0".
	// Hash table returned by this API is a list of "key-value" pairs, and the each
	// pair is generated by splitting "URI fragment" per "&" sub-delims, then "key"
	// and "value" are split by "=" sub-delims. The "key" returned by this API may
	// be undefined keyword by standard.
	// A value may be %NULL to indicate that the key should appear in the fragment
	// string in the URI, but does not have a value. Free the returned #GHashTable
	// with #g_hash_table_unref() when it is no longer required.
	// Modifying this hash table does not affect the fragment in the URI.
	//
	// See more about Media Fragments URI 1.0 (W3C) at https://www.w3.org/TR/media-frags/
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_get_media_fragment_table")
	uri_get_media_fragment_table :: proc(uri: ^Uri) -> ^glib.HashTable ---
	// Extract the path string from the URI object.
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_get_path")
	uri_get_path :: proc(uri: ^Uri) -> cstring ---
	// Get a list of path segments from the URI.
	// return transfer: full, nullable: false
	@(link_name = "gst_uri_get_path_segments")
	uri_get_path_segments :: proc(uri: ^Uri) -> ^glib.List ---
	// Extract the path string from the URI object as a percent encoded URI path.
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_get_path_string")
	uri_get_path_string :: proc(uri: ^Uri) -> cstring ---
	// Get the port number from the URI or %GST_URI_NO_PORT if it doesn't exist.
	// If @uri is %NULL then returns %GST_URI_NO_PORT.
	@(link_name = "gst_uri_get_port")
	uri_get_port :: proc(uri: ^Uri) -> c.uint ---
	// Get a list of the query keys from the URI.
	// return transfer: container, nullable: false
	@(link_name = "gst_uri_get_query_keys")
	uri_get_query_keys :: proc(uri: ^Uri) -> ^glib.List ---
	// Get a percent encoded URI query string from the @uri.
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_get_query_string")
	uri_get_query_string :: proc(uri: ^Uri) -> cstring ---
	// Get a percent encoded URI query string from the @uri, with query parameters
	// in the order provided by the @keys list. Only parameter keys in the list will
	// be added to the resulting URI string. This method can be used by retrieving
	// the keys with gst_uri_get_query_keys() and then sorting the list, for
	// example.
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_get_query_string_ordered")
	uri_get_query_string_ordered :: proc(uri: ^Uri, keys: ^glib.List) -> cstring ---
	// Get the query table from the URI. Keys and values in the table are freed
	// with g_free when they are deleted. A value may be %NULL to indicate that
	// the key should appear in the query string in the URI, but does not have a
	// value. Free the returned #GHashTable with #g_hash_table_unref() when it is
	// no longer required. Modifying this hash table will modify the query in the
	// URI.
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_get_query_table")
	uri_get_query_table :: proc(uri: ^Uri) -> ^glib.HashTable ---
	// Get the value associated with the @query_key key. Will return %NULL if the
	// key has no value or if the key does not exist in the URI query table. Because
	// %NULL is returned for both missing keys and keys with no value, you should
	// use gst_uri_query_has_key() to determine if a key is present in the URI
	// query.
	// return transfer: none, nullable: true
	@(link_name = "gst_uri_get_query_value")
	uri_get_query_value :: proc(uri: ^Uri, query_key: cstring) -> cstring ---
	// Get the scheme name from the URI or %NULL if it doesn't exist.
	// If @uri is %NULL then returns %NULL.
	// return transfer: none, nullable: true
	@(link_name = "gst_uri_get_scheme")
	uri_get_scheme :: proc(uri: ^Uri) -> cstring ---
	// Get the userinfo (usually in the form "username:password") from the URI
	// or %NULL if it doesn't exist. If @uri is %NULL then returns %NULL.
	// return transfer: none, nullable: true
	@(link_name = "gst_uri_get_userinfo")
	uri_get_userinfo :: proc(uri: ^Uri) -> cstring ---
	// Tests the @uri to see if it is normalized. A %NULL @uri is considered to be
	// normalized.
	@(link_name = "gst_uri_is_normalized")
	uri_is_normalized :: proc(uri: ^Uri) -> b32 ---
	// Check if it is safe to write to this #GstUri.
	//
	// Check if the refcount of @uri is exactly 1, meaning that no other
	// reference exists to the #GstUri and that the #GstUri is therefore writable.
	//
	// Modification of a #GstUri should only be done after verifying that it is
	// writable.
	@(link_name = "gst_uri_is_writable")
	uri_is_writable :: proc(uri: ^Uri) -> b32 ---
	// Join a reference URI onto a base URI using the method from RFC 3986.
	// If either URI is %NULL then the other URI will be returned with the ref count
	// increased.
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_join")
	uri_join :: proc(base_uri: ^Uri, ref_uri: ^Uri) -> ^Uri ---
	// Make the #GstUri writable.
	//
	// Checks if @uri is writable, and if so the original object is returned. If
	// not, then a writable copy is made and returned. This gives away the
	// reference to @uri and returns a reference to the new #GstUri.
	// If @uri is %NULL then %NULL is returned.
	// return transfer: full, nullable: false
	@(link_name = "gst_uri_make_writable")
	uri_make_writable :: proc(uri: ^Uri) -> ^Uri ---
	// Like gst_uri_new(), but joins the new URI onto a base URI.
	// return transfer: full, nullable: false
	@(link_name = "gst_uri_new_with_base")
	uri_new_with_base :: proc(base: ^Uri, scheme: cstring, userinfo: cstring, host: cstring, port: c.uint, path: cstring, query: cstring, fragment: cstring) -> ^Uri ---
	// Normalization will remove extra path segments ("." and "..") from the URI. It
	// will also convert the scheme and host name to lower case and any
	// percent-encoded values to uppercase.
	//
	// The #GstUri object must be writable. Check with gst_uri_is_writable() or use
	// gst_uri_make_writable() first.
	@(link_name = "gst_uri_normalize")
	uri_normalize :: proc(uri: ^Uri) -> b32 ---
	// Check if there is a query table entry for the @query_key key.
	@(link_name = "gst_uri_query_has_key")
	uri_query_has_key :: proc(uri: ^Uri, query_key: cstring) -> b32 ---
	// Add a reference to this #GstUri object. See gst_mini_object_ref() for further
	// info.
	// return transfer: full, nullable: false
	@(link_name = "gst_uri_ref")
	uri_ref :: proc(uri: ^Uri) -> ^Uri ---
	// Remove an entry from the query table by key.
	@(link_name = "gst_uri_remove_query_key")
	uri_remove_query_key :: proc(uri: ^Uri, query_key: cstring) -> b32 ---
	// Sets the fragment string in the URI. Use a value of %NULL in @fragment to
	// unset the fragment string.
	@(link_name = "gst_uri_set_fragment")
	uri_set_fragment :: proc(uri: ^Uri, fragment: cstring) -> b32 ---
	// Set or unset the host for the URI.
	@(link_name = "gst_uri_set_host")
	uri_set_host :: proc(uri: ^Uri, host: cstring) -> b32 ---
	// Sets or unsets the path in the URI.
	@(link_name = "gst_uri_set_path")
	uri_set_path :: proc(uri: ^Uri, path: cstring) -> b32 ---
	// Replace the path segments list in the URI.
	@(link_name = "gst_uri_set_path_segments")
	uri_set_path_segments :: proc(uri: ^Uri, path_segments: ^glib.List) -> b32 ---
	// Sets or unsets the path in the URI.
	@(link_name = "gst_uri_set_path_string")
	uri_set_path_string :: proc(uri: ^Uri, path: cstring) -> b32 ---
	// Set or unset the port number for the URI.
	@(link_name = "gst_uri_set_port")
	uri_set_port :: proc(uri: ^Uri, port: c.uint) -> b32 ---
	// Sets or unsets the query table in the URI.
	@(link_name = "gst_uri_set_query_string")
	uri_set_query_string :: proc(uri: ^Uri, query: cstring) -> b32 ---
	// Set the query table to use in the URI. The old table is unreferenced and a
	// reference to the new one is used instead. A value if %NULL for @query_table
	// will remove the query string from the URI.
	@(link_name = "gst_uri_set_query_table")
	uri_set_query_table :: proc(uri: ^Uri, query_table: ^glib.HashTable) -> b32 ---
	// This inserts or replaces a key in the query table. A @query_value of %NULL
	// indicates that the key has no associated value, but will still be present in
	// the query string.
	@(link_name = "gst_uri_set_query_value")
	uri_set_query_value :: proc(uri: ^Uri, query_key: cstring, query_value: cstring) -> b32 ---
	// Set or unset the scheme for the URI.
	@(link_name = "gst_uri_set_scheme")
	uri_set_scheme :: proc(uri: ^Uri, scheme: cstring) -> b32 ---
	// Set or unset the user information for the URI.
	@(link_name = "gst_uri_set_userinfo")
	uri_set_userinfo :: proc(uri: ^Uri, userinfo: cstring) -> b32 ---
	// Convert the URI to a string.
	//
	// Returns the URI as held in this object as a #gchar* nul-terminated string.
	// The caller should g_free() the string once they are finished with it.
	// The string is put together as described in RFC 3986.
	// return transfer: full, nullable: false
	@(link_name = "gst_uri_to_string")
	uri_to_string :: proc(uri: ^Uri) -> cstring ---
	// Convert the URI to a string, with the query arguments in a specific order.
	// Only the keys in the @keys list will be added to the resulting string.
	//
	// Returns the URI as held in this object as a #gchar* nul-terminated string.
	// The caller should g_free() the string once they are finished with it.
	// The string is put together as described in RFC 3986.
	// return transfer: full, nullable: false
	@(link_name = "gst_uri_to_string_with_keys")
	uri_to_string_with_keys :: proc(uri: ^Uri, keys: ^glib.List) -> cstring ---
	// Decrement the reference count to this #GstUri object.
	//
	// If the reference count drops to 0 then finalize this object.
	//
	// See gst_mini_object_unref() for further info.
	@(link_name = "gst_uri_unref")
	uri_unref :: proc(uri: ^Uri) ---
	@(link_name = "gst_allocator_get_type")
	allocator_get_type :: proc() -> c.size_t ---
	// Use @allocator to allocate a new memory block with memory that is at least
	// @size big.
	//
	// The optional @params can specify the prefix and padding for the memory. If
	// %NULL is passed, no flags, no extra prefix/padding and a default alignment is
	// used.
	//
	// The prefix/padding will be filled with 0 if flags contains
	// #GST_MEMORY_FLAG_ZERO_PREFIXED and #GST_MEMORY_FLAG_ZERO_PADDED respectively.
	//
	// When @allocator is %NULL, the default allocator will be used.
	//
	// The alignment in @params is given as a bitmask so that @align + 1 equals
	// the amount of bytes to align to. For example, to align to 8 bytes,
	// use an alignment of 7.
	// return transfer: full, nullable: true
	@(link_name = "gst_allocator_alloc")
	allocator_alloc :: proc(allocator: ^Allocator, size: c.size_t, params: ^AllocationParams) -> ^Memory ---
	// Free @memory that was previously allocated with gst_allocator_alloc().
	@(link_name = "gst_allocator_free")
	allocator_free :: proc(allocator: ^Allocator, memory: ^Memory) ---
	// Set the default allocator.
	@(link_name = "gst_allocator_set_default")
	allocator_set_default :: proc(allocator: ^Allocator) ---
	// Find a previously registered allocator with @name. When @name is %NULL, the
	// default allocator will be returned.
	// return transfer: full, nullable: true
	@(link_name = "gst_allocator_find")
	allocator_find :: proc(name: cstring) -> ^Allocator ---
	// Registers the memory @allocator with @name.
	@(link_name = "gst_allocator_register")
	allocator_register :: proc(name: cstring, allocator: ^Allocator) ---
	@(link_name = "gst_bin_get_type")
	bin_get_type :: proc() -> c.size_t ---
	// Creates a new bin with the given name.
	@(link_name = "gst_bin_new")
	bin_new :: proc(name: cstring) -> ^Bin ---
	// Adds the given element to the bin.  Sets the element's parent, and thus
	// takes ownership of the element. An element can only be added to one bin.
	//
	// If the element's pads are linked to other pads, the pads will be unlinked
	// before the element is added to the bin.
	//
	// > When you add an element to an already-running pipeline, you will have to
	// > take care to set the state of the newly-added element to the desired
	// > state (usually PLAYING or PAUSED, same you set the pipeline to originally)
	// > with gst_element_set_state(), or use gst_element_sync_state_with_parent().
	// > The bin or pipeline will not take care of this for you.
	@(link_name = "gst_bin_add")
	bin_add :: proc(bin: ^Bin, element: ^Element) -> b32 ---
	// Recursively looks for elements with an unlinked pad of the given
	// direction within the specified bin and returns an unlinked pad
	// if one is found, or %NULL otherwise. If a pad is found, the caller
	// owns a reference to it and should use gst_object_unref() on the
	// pad when it is not needed any longer.
	// return transfer: full, nullable: true
	@(link_name = "gst_bin_find_unlinked_pad")
	bin_find_unlinked_pad :: proc(bin: ^Bin, direction: PadDirection) -> ^Pad ---
	// Looks for an element inside the bin that implements the given
	// interface. If such an element is found, it returns the element.
	// You can cast this element to the given interface afterwards.  If you want
	// all elements that implement the interface, use
	// gst_bin_iterate_all_by_interface(). This function recurses into child bins.
	// return transfer: full, nullable: true
	@(link_name = "gst_bin_get_by_interface")
	bin_get_by_interface :: proc(bin: ^Bin, iface: c.size_t) -> ^Element ---
	// Gets the element with the given name from a bin. This
	// function recurses into child bins.
	// return transfer: full, nullable: true
	@(link_name = "gst_bin_get_by_name")
	bin_get_by_name :: proc(bin: ^Bin, name: cstring) -> ^Element ---
	// Gets the element with the given name from this bin. If the
	// element is not found, a recursion is performed on the parent bin.
	// return transfer: full, nullable: true
	@(link_name = "gst_bin_get_by_name_recurse_up")
	bin_get_by_name_recurse_up :: proc(bin: ^Bin, name: cstring) -> ^Element ---
	@(link_name = "gst_bin_get_suppressed_flags")
	bin_get_suppressed_flags :: proc(bin: ^Bin) -> ElementFlags ---
	// Looks for all elements inside the bin with the given element factory name.
	// The function recurses inside child bins. The iterator will yield a series of
	// #GstElement.
	// return transfer: full, nullable: false
	@(link_name = "gst_bin_iterate_all_by_element_factory_name")
	bin_iterate_all_by_element_factory_name :: proc(bin: ^Bin, factory_name: cstring) -> ^Iterator ---
	// Looks for all elements inside the bin that implements the given
	// interface. You can safely cast all returned elements to the given interface.
	// The function recurses inside child bins. The iterator will yield a series
	// of #GstElement.
	// return transfer: full, nullable: false
	@(link_name = "gst_bin_iterate_all_by_interface")
	bin_iterate_all_by_interface :: proc(bin: ^Bin, iface: c.size_t) -> ^Iterator ---
	// Gets an iterator for the elements in this bin.
	// return transfer: full, nullable: false
	@(link_name = "gst_bin_iterate_elements")
	bin_iterate_elements :: proc(bin: ^Bin) -> ^Iterator ---
	// Gets an iterator for the elements in this bin.
	// This iterator recurses into GstBin children.
	// return transfer: full, nullable: false
	@(link_name = "gst_bin_iterate_recurse")
	bin_iterate_recurse :: proc(bin: ^Bin) -> ^Iterator ---
	// Gets an iterator for all elements in the bin that have the
	// #GST_ELEMENT_FLAG_SINK flag set.
	// return transfer: full, nullable: false
	@(link_name = "gst_bin_iterate_sinks")
	bin_iterate_sinks :: proc(bin: ^Bin) -> ^Iterator ---
	// Gets an iterator for the elements in this bin in topologically
	// sorted order. This means that the elements are returned from
	// the most downstream elements (sinks) to the sources.
	//
	// This function is used internally to perform the state changes
	// of the bin elements and for clock selection.
	// return transfer: full, nullable: false
	@(link_name = "gst_bin_iterate_sorted")
	bin_iterate_sorted :: proc(bin: ^Bin) -> ^Iterator ---
	// Gets an iterator for all elements in the bin that have the
	// #GST_ELEMENT_FLAG_SOURCE flag set.
	// return transfer: full, nullable: false
	@(link_name = "gst_bin_iterate_sources")
	bin_iterate_sources :: proc(bin: ^Bin) -> ^Iterator ---
	// Queries @bin for the current latency and reconfigures this latency on all the
	// elements using a LATENCY event.
	//
	// This method is typically called on the pipeline when a #GST_MESSAGE_LATENCY
	// is posted on the bus.
	//
	// This function simply emits the #GstBin::do-latency signal so any custom latency
	// calculations will be performed.
	@(link_name = "gst_bin_recalculate_latency")
	bin_recalculate_latency :: proc(bin: ^Bin) -> b32 ---
	// Removes the element from the bin, unparenting it as well.
	// Unparenting the element means that the element will be dereferenced,
	// so if the bin holds the only reference to the element, the element
	// will be freed in the process of removing it from the bin.  If you
	// want the element to still exist after removing, you need to call
	// gst_object_ref() before removing it from the bin.
	//
	// If the element's pads are linked to other pads, the pads will be unlinked
	// before the element is removed from the bin.
	@(link_name = "gst_bin_remove")
	bin_remove :: proc(bin: ^Bin, element: ^Element) -> b32 ---
	// Suppresses the given flags on the bin. #GstElementFlags of a
	// child element are propagated when it is added to the bin.
	// When suppressed flags are set, those specified flags will
	// not be propagated to the bin.
	@(link_name = "gst_bin_set_suppressed_flags")
	bin_set_suppressed_flags :: proc(bin: ^Bin, flags: ElementFlags) ---
	// Synchronizes the state of every child of @bin with the state
	// of @bin. See also gst_element_sync_state_with_parent().
	@(link_name = "gst_bin_sync_children_states")
	bin_sync_children_states :: proc(bin: ^Bin) -> b32 ---
	@(link_name = "gst_bitmask_get_type")
	bitmask_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_buffer_pool_get_type")
	buffer_pool_get_type :: proc() -> c.size_t ---
	// Creates a new #GstBufferPool instance.
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_pool_new")
	buffer_pool_new :: proc() -> ^BufferPool ---
	// Acquires a buffer from @pool. @buffer should point to a memory location that
	// can hold a pointer to the new buffer. When the pool is empty, this function
	// will by default block until a buffer is released into the pool again or when
	// the pool is set to flushing or deactivated.
	//
	// @params can contain optional parameters to influence the allocation.
	@(link_name = "gst_buffer_pool_acquire_buffer")
	buffer_pool_acquire_buffer_c :: proc(pool: ^BufferPool, buffer: ^^Buffer, params: ^BufferPoolAcquireParams) -> FlowReturn ---
	// Gets a copy of the current configuration of the pool. This configuration
	// can be modified and used for the gst_buffer_pool_set_config() call.
	// return transfer: full, nullable: false
	@(link_name = "gst_buffer_pool_get_config")
	buffer_pool_get_config :: proc(pool: ^BufferPool) -> ^Structure ---
	// Gets a %NULL terminated array of string with supported bufferpool options for
	// @pool. An option would typically be enabled with
	// gst_buffer_pool_config_add_option().
	@(link_name = "gst_buffer_pool_get_options")
	buffer_pool_get_options :: proc(pool: ^BufferPool) -> [^]cstring ---
	// Checks if the bufferpool supports @option.
	@(link_name = "gst_buffer_pool_has_option")
	buffer_pool_has_option :: proc(pool: ^BufferPool, option: cstring) -> b32 ---
	// Checks if @pool is active. A pool can be activated with the
	// gst_buffer_pool_set_active() call.
	@(link_name = "gst_buffer_pool_is_active")
	buffer_pool_is_active :: proc(pool: ^BufferPool) -> b32 ---
	// Releases @buffer to @pool. @buffer should have previously been allocated from
	// @pool with gst_buffer_pool_acquire_buffer().
	//
	// This function is usually called automatically when the last ref on @buffer
	// disappears.
	@(link_name = "gst_buffer_pool_release_buffer")
	buffer_pool_release_buffer :: proc(pool: ^BufferPool, buffer: ^Buffer) ---
	// Controls the active state of @pool. When the pool is inactive, new calls to
	// gst_buffer_pool_acquire_buffer() will return with %GST_FLOW_FLUSHING.
	//
	// Activating the bufferpool will preallocate all resources in the pool based on
	// the configuration of the pool.
	//
	// Deactivating will free the resources again when there are no outstanding
	// buffers. When there are outstanding buffers, they will be freed as soon as
	// they are all returned to the pool.
	@(link_name = "gst_buffer_pool_set_active")
	buffer_pool_set_active :: proc(pool: ^BufferPool, active: b32) -> b32 ---
	// Sets the configuration of the pool. If the pool is already configured, and
	// the configuration hasn't changed, this function will return %TRUE. If the
	// pool is active, this method will return %FALSE and active configuration
	// will remain. Buffers allocated from this pool must be returned or else this
	// function will do nothing and return %FALSE.
	//
	// @config is a #GstStructure that contains the configuration parameters for
	// the pool. A default and mandatory set of parameters can be configured with
	// gst_buffer_pool_config_set_params(), gst_buffer_pool_config_set_allocator()
	// and gst_buffer_pool_config_add_option().
	//
	// If the parameters in @config can not be set exactly, this function returns
	// %FALSE and will try to update as much state as possible. The new state can
	// then be retrieved and refined with gst_buffer_pool_get_config().
	//
	// This function takes ownership of @config.
	@(link_name = "gst_buffer_pool_set_config")
	buffer_pool_set_config :: proc(pool: ^BufferPool, config: ^Structure) -> b32 ---
	// Enables or disables the flushing state of a @pool without freeing or
	// allocating buffers.
	@(link_name = "gst_buffer_pool_set_flushing")
	buffer_pool_set_flushing :: proc(pool: ^BufferPool, flushing: b32) ---
	// Enables the option in @config. This will instruct the @bufferpool to enable
	// the specified option on the buffers that it allocates.
	//
	// The options supported by @pool can be retrieved with gst_buffer_pool_get_options().
	@(link_name = "gst_buffer_pool_config_add_option")
	buffer_pool_config_add_option :: proc(config: ^Structure, option: cstring) ---
	// Gets the @allocator and @params from @config.
	@(link_name = "gst_buffer_pool_config_get_allocator")
	buffer_pool_config_get_allocator_c :: proc(config: ^Structure, allocator: ^^Allocator, params: ^AllocationParams) -> b32 ---
	// Parses an available @config and gets the option at @index of the options API
	// array.
	// return transfer: none, nullable: true
	@(link_name = "gst_buffer_pool_config_get_option")
	buffer_pool_config_get_option :: proc(config: ^Structure, index: c.uint) -> cstring ---
	// Gets the configuration values from @config.
	@(link_name = "gst_buffer_pool_config_get_params")
	buffer_pool_config_get_params_c :: proc(config: ^Structure, caps: ^^Caps, size: ^c.uint, min_buffers: ^c.uint, max_buffers: ^c.uint) -> b32 ---
	// Checks if @config contains @option.
	@(link_name = "gst_buffer_pool_config_has_option")
	buffer_pool_config_has_option :: proc(config: ^Structure, option: cstring) -> b32 ---
	// Retrieves the number of values currently stored in the options array of the
	// @config structure.
	@(link_name = "gst_buffer_pool_config_n_options")
	buffer_pool_config_n_options :: proc(config: ^Structure) -> c.uint ---
	// Sets the @allocator and @params on @config.
	//
	// One of @allocator and @params can be %NULL, but not both. When @allocator
	// is %NULL, the default allocator of the pool will use the values in @param
	// to perform its allocation. When @param is %NULL, the pool will use the
	// provided @allocator with its default #GstAllocationParams.
	//
	// A call to gst_buffer_pool_set_config() can update the allocator and params
	// with the values that it is able to do. Some pools are, for example, not able
	// to operate with different allocators or cannot allocate with the values
	// specified in @params. Use gst_buffer_pool_get_config() to get the currently
	// used values.
	@(link_name = "gst_buffer_pool_config_set_allocator")
	buffer_pool_config_set_allocator :: proc(config: ^Structure, allocator: ^Allocator, params: ^AllocationParams) ---
	// Configures @config with the given parameters.
	@(link_name = "gst_buffer_pool_config_set_params")
	buffer_pool_config_set_params :: proc(config: ^Structure, caps: ^Caps, size: c.uint, min_buffers: c.uint, max_buffers: c.uint) ---
	// Validates that changes made to @config are still valid in the context of the
	// expected parameters. This function is a helper that can be used to validate
	// changes made by a pool to a config when gst_buffer_pool_set_config()
	// returns %FALSE. This expects that @caps haven't changed and that
	// @min_buffers aren't lower then what we initially expected.
	// This does not check if options or allocator parameters are still valid,
	// won't check if size have changed, since changing the size is valid to adapt
	// padding.
	@(link_name = "gst_buffer_pool_config_validate_params")
	buffer_pool_config_validate_params :: proc(config: ^Structure, caps: ^Caps, size: c.uint, min_buffers: c.uint, max_buffers: c.uint) -> b32 ---
	@(link_name = "gst_bus_get_type")
	bus_get_type :: proc() -> c.size_t ---
	// Creates a new #GstBus instance.
	// return transfer: full, nullable: false
	@(link_name = "gst_bus_new")
	bus_new :: proc() -> ^Bus ---
	// Adds a bus signal watch to the default main context with the default priority
	// ( %G_PRIORITY_DEFAULT ). It is also possible to use a non-default
	// main context set up using g_main_context_push_thread_default() (before
	// one had to create a bus watch source and attach it to the desired main
	// context 'manually').
	//
	// After calling this statement, the bus will emit the "message" signal for each
	// message posted on the bus.
	//
	// This function may be called multiple times. To clean up, the caller is
	// responsible for calling gst_bus_remove_signal_watch() as many times as this
	// function is called.
	@(link_name = "gst_bus_add_signal_watch")
	bus_add_signal_watch :: proc(bus: ^Bus) ---
	// Adds a bus signal watch to the default main context with the given @priority
	// (e.g. %G_PRIORITY_DEFAULT). It is also possible to use a non-default main
	// context set up using g_main_context_push_thread_default()
	// (before one had to create a bus watch source and attach it to the desired
	// main context 'manually').
	//
	// After calling this statement, the bus will emit the "message" signal for each
	// message posted on the bus when the #GMainLoop is running.
	//
	// This function may be called multiple times. To clean up, the caller is
	// responsible for calling gst_bus_remove_signal_watch() as many times as this
	// function is called.
	//
	// There can only be a single bus watch per bus, you must remove any signal
	// watch before you can set another type of watch.
	@(link_name = "gst_bus_add_signal_watch_full")
	bus_add_signal_watch_full :: proc(bus: ^Bus, priority: c.int) ---
	// Adds a bus watch to the default main context with the given @priority (e.g.
	// %G_PRIORITY_DEFAULT). It is also possible to use a non-default  main
	// context set up using g_main_context_push_thread_default() (before
	// one had to create a bus watch source and attach it to the desired main
	// context 'manually').
	//
	// This function is used to receive asynchronous messages in the main loop.
	// There can only be a single bus watch per bus, you must remove it before you
	// can set a new one.
	//
	// The bus watch will only work if a #GMainLoop is being run.
	//
	// When @func is called, the message belongs to the caller; if you want to
	// keep a copy of it, call gst_message_ref() before leaving @func.
	//
	// The watch can be removed using gst_bus_remove_watch() or by returning %FALSE
	// from @func. If the watch was added to the default main context it is also
	// possible to remove the watch using g_source_remove().
	//
	// The bus watch will take its own reference to the @bus, so it is safe to unref
	// @bus using gst_object_unref() after setting the bus watch.
	@(link_name = "gst_bus_add_watch_full")
	bus_add_watch_full :: proc(bus: ^Bus, priority: c.int, func: BusFunc, user_data: rawptr, notify: glib.DestroyNotify) -> c.uint ---
	// A helper #GstBusFunc that can be used to convert all asynchronous messages
	// into signals.
	@(link_name = "gst_bus_async_signal_func")
	bus_async_signal_func :: proc(bus: ^Bus, message: ^Message, data: rawptr) -> b32 ---
	// Create watch for this bus. The #GSource will be dispatched whenever
	// a message is on the bus. After the GSource is dispatched, the
	// message is popped off the bus and unreffed.
	//
	// As with other watches, there can only be one watch on the bus, including
	// any signal watch added with #gst_bus_add_signal_watch.
	// return transfer: full, nullable: true
	@(link_name = "gst_bus_create_watch")
	bus_create_watch :: proc(bus: ^Bus) -> ^glib.Source ---
	// Instructs GStreamer to stop emitting the "sync-message" signal for this bus.
	// See gst_bus_enable_sync_message_emission() for more information.
	//
	// In the event that multiple pieces of code have called
	// gst_bus_enable_sync_message_emission(), the sync-message emissions will only
	// be stopped after all calls to gst_bus_enable_sync_message_emission() were
	// "cancelled" by calling this function. In this way the semantics are exactly
	// the same as gst_object_ref() that which calls enable should also call
	// disable.
	@(link_name = "gst_bus_disable_sync_message_emission")
	bus_disable_sync_message_emission :: proc(bus: ^Bus) ---
	// Instructs GStreamer to emit the "sync-message" signal after running the bus's
	// sync handler. This function is here so that code can ensure that they can
	// synchronously receive messages without having to affect what the bin's sync
	// handler is.
	//
	// This function may be called multiple times. To clean up, the caller is
	// responsible for calling gst_bus_disable_sync_message_emission() as many times
	// as this function is called.
	//
	// While this function looks similar to gst_bus_add_signal_watch(), it is not
	// exactly the same -- this function enables *synchronous* emission of
	// signals when messages arrive; gst_bus_add_signal_watch() adds an idle callback
	// to pop messages off the bus *asynchronously*. The sync-message signal
	// comes from the thread of whatever object posted the message; the "message"
	// signal is marshalled to the main thread via the #GMainLoop.
	@(link_name = "gst_bus_enable_sync_message_emission")
	bus_enable_sync_message_emission :: proc(bus: ^Bus) ---
	// Gets the file descriptor from the bus which can be used to get notified about
	// messages being available with functions like g_poll(), and allows integration
	// into other event loops based on file descriptors.
	// Whenever a message is available, the POLLIN / %G_IO_IN event is set.
	//
	// Warning: NEVER read or write anything to the returned fd but only use it
	// for getting notifications via g_poll() or similar and then use the normal
	// GstBus API, e.g. gst_bus_pop().
	@(link_name = "gst_bus_get_pollfd")
	bus_get_pollfd_c :: proc(bus: ^Bus, fd: ^glib.PollFD) ---
	// Checks if there are pending messages on the bus that
	// should be handled.
	@(link_name = "gst_bus_have_pending")
	bus_have_pending :: proc(bus: ^Bus) -> b32 ---
	// Peeks the message on the top of the bus' queue. The message will remain
	// on the bus' message queue.
	// return transfer: full, nullable: true
	@(link_name = "gst_bus_peek")
	bus_peek :: proc(bus: ^Bus) -> ^Message ---
	// Polls the bus for messages. Will block while waiting for messages to come.
	// You can specify a maximum time to poll with the @timeout parameter. If
	// @timeout is negative, this function will block indefinitely.
	//
	// All messages not in @events will be popped off the bus and will be ignored.
	// It is not possible to use message enums beyond #GST_MESSAGE_EXTENDED in the
	// @events mask
	//
	// Because poll is implemented using the "message" signal enabled by
	// gst_bus_add_signal_watch(), calling gst_bus_poll() will cause the "message"
	// signal to be emitted for every message that poll sees. Thus a "message"
	// signal handler will see the same messages that this function sees -- neither
	// will steal messages from the other.
	//
	// This function will run a #GMainLoop from the default main context when
	// polling.
	//
	// You should never use this function, since it is pure evil. This is
	// especially true for GUI applications based on Gtk+ or Qt, but also for any
	// other non-trivial application that uses the GLib main loop. As this function
	// runs a GLib main loop, any callback attached to the default GLib main
	// context may be invoked. This could be timeouts, GUI events, I/O events etc.;
	// even if gst_bus_poll() is called with a 0 timeout. Any of these callbacks
	// may do things you do not expect, e.g. destroy the main application window or
	// some other resource; change other application state; display a dialog and
	// run another main loop until the user clicks it away. In short, using this
	// function may add a lot of complexity to your code through unexpected
	// re-entrancy and unexpected changes to your application's state.
	//
	// For 0 timeouts use gst_bus_pop_filtered() instead of this function; for
	// other short timeouts use gst_bus_timed_pop_filtered(); everything else is
	// better handled by setting up an asynchronous bus watch and doing things
	// from there.
	// return transfer: full, nullable: true
	@(link_name = "gst_bus_poll")
	bus_poll :: proc(bus: ^Bus, events: MessageType, timeout: ClockTime) -> ^Message ---
	// Gets a message from the bus.
	// return transfer: full, nullable: true
	@(link_name = "gst_bus_pop")
	bus_pop :: proc(bus: ^Bus) -> ^Message ---
	// Gets a message matching @type from the bus.  Will discard all messages on
	// the bus that do not match @type and that have been posted before the first
	// message that does match @type.  If there is no message matching @type on
	// the bus, all messages will be discarded. It is not possible to use message
	// enums beyond #GST_MESSAGE_EXTENDED in the @events mask.
	// return transfer: full, nullable: true
	@(link_name = "gst_bus_pop_filtered")
	bus_pop_filtered :: proc(bus: ^Bus, types: MessageType) -> ^Message ---
	// Posts a message on the given bus. Ownership of the message
	// is taken by the bus.
	@(link_name = "gst_bus_post")
	bus_post :: proc(bus: ^Bus, message: ^Message) -> b32 ---
	// Removes a signal watch previously added with gst_bus_add_signal_watch().
	@(link_name = "gst_bus_remove_signal_watch")
	bus_remove_signal_watch :: proc(bus: ^Bus) ---
	// Removes an installed bus watch from @bus.
	@(link_name = "gst_bus_remove_watch")
	bus_remove_watch :: proc(bus: ^Bus) -> b32 ---
	// If @flushing, flushes out and unrefs any messages queued in the bus. Releases
	// references to the message origin objects. Will flush future messages until
	// gst_bus_set_flushing() sets @flushing to %FALSE.
	@(link_name = "gst_bus_set_flushing")
	bus_set_flushing :: proc(bus: ^Bus, flushing: b32) ---
	// Sets the synchronous handler on the bus. The function will be called
	// every time a new message is posted on the bus. Note that the function
	// will be called in the same thread context as the posting object. This
	// function is usually only called by the creator of the bus. Applications
	// should handle messages asynchronously using the gst_bus watch and poll
	// functions.
	//
	// Before 1.16.3 it was not possible to replace an existing handler and
	// clearing an existing handler with %NULL was not thread-safe.
	@(link_name = "gst_bus_set_sync_handler")
	bus_set_sync_handler :: proc(bus: ^Bus, func: BusSyncHandler, user_data: rawptr, notify: glib.DestroyNotify) ---
	// A helper #GstBusSyncHandler that can be used to convert all synchronous
	// messages into signals.
	@(link_name = "gst_bus_sync_signal_handler")
	bus_sync_signal_handler :: proc(bus: ^Bus, message: ^Message, data: rawptr) -> BusSyncReply ---
	// Gets a message from the bus, waiting up to the specified timeout.
	//
	// If @timeout is 0, this function behaves like gst_bus_pop(). If @timeout is
	// #GST_CLOCK_TIME_NONE, this function will block forever until a message was
	// posted on the bus.
	// return transfer: full, nullable: true
	@(link_name = "gst_bus_timed_pop")
	bus_timed_pop :: proc(bus: ^Bus, timeout: ClockTime) -> ^Message ---
	// Gets a message from the bus whose type matches the message type mask @types,
	// waiting up to the specified timeout (and discarding any messages that do not
	// match the mask provided).
	//
	// If @timeout is 0, this function behaves like gst_bus_pop_filtered(). If
	// @timeout is #GST_CLOCK_TIME_NONE, this function will block forever until a
	// matching message was posted on the bus.
	// return transfer: full, nullable: true
	@(link_name = "gst_bus_timed_pop_filtered")
	bus_timed_pop_filtered :: proc(bus: ^Bus, timeout: ClockTime, types: MessageType) -> ^Message ---
	@(link_name = "gst_clock_get_type")
	clock_get_type :: proc() -> c.size_t ---
	// The time @observation_external of the external or master clock and the time
	// @observation_internal of the internal or slave clock are added to the list of
	// observations. If enough observations are available, a linear regression
	// algorithm is run on the observations and @clock is recalibrated.
	//
	// If this functions returns %TRUE, @r_squared will contain the
	// correlation coefficient of the interpolation. A value of 1.0
	// means a perfect regression was performed. This value can
	// be used to control the sampling frequency of the master and slave
	// clocks.
	@(link_name = "gst_clock_add_observation")
	clock_add_observation_c :: proc(clock: ^Clock, observation_internal: ClockTime, observation_external: ClockTime, r_squared: ^c.double) -> b32 ---
	// Add a clock observation to the internal slaving algorithm the same as
	// gst_clock_add_observation(), and return the result of the external or master
	// clock estimation, without updating the internal calibration.
	//
	// The caller can then take the results and call gst_clock_set_calibration()
	// with the values, or some modified version of them.
	@(link_name = "gst_clock_add_observation_unapplied")
	clock_add_observation_unapplied_c :: proc(clock: ^Clock, observation_internal: ClockTime, observation_external: ClockTime, r_squared: ^c.double, internal: ^ClockTime, external: ^ClockTime, rate_num: ^ClockTime, rate_denom: ^ClockTime) -> b32 ---
	// Converts the given @internal clock time to the external time, adjusting for the
	// rate and reference time set with gst_clock_set_calibration() and making sure
	// that the returned time is increasing. This function should be called with the
	// clock's OBJECT_LOCK held and is mainly used by clock subclasses.
	//
	// This function is the reverse of gst_clock_unadjust_unlocked().
	@(link_name = "gst_clock_adjust_unlocked")
	clock_adjust_unlocked :: proc(clock: ^Clock, internal: ClockTime) -> ClockTime ---
	// Converts the given @internal_target clock time to the external time,
	// using the passed calibration parameters. This function performs the
	// same calculation as gst_clock_adjust_unlocked() when called using the
	// current calibration parameters, but doesn't ensure a monotonically
	// increasing result as gst_clock_adjust_unlocked() does.
	//
	// Note: The @clock parameter is unused and can be NULL
	@(link_name = "gst_clock_adjust_with_calibration")
	clock_adjust_with_calibration :: proc(clock: ^Clock, internal_target: ClockTime, cinternal: ClockTime, cexternal: ClockTime, cnum: ClockTime, cdenom: ClockTime) -> ClockTime ---
	// Gets the internal rate and reference time of @clock. See
	// gst_clock_set_calibration() for more information.
	//
	// @internal, @external, @rate_num, and @rate_denom can be left %NULL if the
	// caller is not interested in the values.
	@(link_name = "gst_clock_get_calibration")
	clock_get_calibration_c :: proc(clock: ^Clock, internal: ^ClockTime, external: ^ClockTime, rate_num: ^ClockTime, rate_denom: ^ClockTime) ---
	// Gets the current internal time of the given clock. The time is returned
	// unadjusted for the offset and the rate.
	@(link_name = "gst_clock_get_internal_time")
	clock_get_internal_time :: proc(clock: ^Clock) -> ClockTime ---
	// Gets the master clock that @clock is slaved to or %NULL when the clock is
	// not slaved to any master clock.
	// return transfer: full, nullable: true
	@(link_name = "gst_clock_get_master")
	clock_get_master :: proc(clock: ^Clock) -> ^Clock ---
	// Gets the accuracy of the clock. The accuracy of the clock is the granularity
	// of the values returned by gst_clock_get_time().
	@(link_name = "gst_clock_get_resolution")
	clock_get_resolution :: proc(clock: ^Clock) -> ClockTime ---
	// Gets the current time of the given clock. The time is always
	// monotonically increasing and adjusted according to the current
	// offset and rate.
	@(link_name = "gst_clock_get_time")
	clock_get_time :: proc(clock: ^Clock) -> ClockTime ---
	// Gets the amount of time that master and slave clocks are sampled.
	@(link_name = "gst_clock_get_timeout")
	clock_get_timeout :: proc(clock: ^Clock) -> ClockTime ---
	// Checks if the clock is currently synced, by looking at whether
	// %GST_CLOCK_FLAG_NEEDS_STARTUP_SYNC is set.
	@(link_name = "gst_clock_is_synced")
	clock_is_synced :: proc(clock: ^Clock) -> b32 ---
	// Checks that @clock is the default system clock, as returned by
	// gst_system_clock_obtain(), and is of type %GST_CLOCK_TYPE_MONOTONIC.
	@(link_name = "gst_clock_is_system_monotonic")
	clock_is_system_monotonic :: proc(clock: ^Clock) -> b32 ---
	// Gets an ID from @clock to trigger a periodic notification.
	// The periodic notifications will start at time @start_time and
	// will then be fired with the given @interval.
	// return transfer: full, nullable: false
	@(link_name = "gst_clock_new_periodic_id")
	clock_new_periodic_id :: proc(clock: ^Clock, start_time: ClockTime, interval: ClockTime) -> ClockID ---
	// Gets a #GstClockID from @clock to trigger a single shot
	// notification at the requested time.
	// return transfer: full, nullable: false
	@(link_name = "gst_clock_new_single_shot_id")
	clock_new_single_shot_id :: proc(clock: ^Clock, time: ClockTime) -> ClockID ---
	// Reinitializes the provided periodic @id to the provided start time and
	// interval. Does not modify the reference count.
	@(link_name = "gst_clock_periodic_id_reinit")
	clock_periodic_id_reinit :: proc(clock: ^Clock, id: ClockID, start_time: ClockTime, interval: ClockTime) -> b32 ---
	// Adjusts the rate and time of @clock. A rate of 1/1 is the normal speed of
	// the clock. Values bigger than 1/1 make the clock go faster.
	//
	// @internal and @external are calibration parameters that arrange that
	// gst_clock_get_time() should have been @external at internal time @internal.
	// This internal time should not be in the future; that is, it should be less
	// than the value of gst_clock_get_internal_time() when this function is called.
	//
	// Subsequent calls to gst_clock_get_time() will return clock times computed as
	// follows:
	//
	// ``` C
	//   time = (internal_time - internal) * rate_num / rate_denom + external
	// ```
	//
	// This formula is implemented in gst_clock_adjust_unlocked(). Of course, it
	// tries to do the integer arithmetic as precisely as possible.
	//
	// Note that gst_clock_get_time() always returns increasing values so when you
	// move the clock backwards, gst_clock_get_time() will report the previous value
	// until the clock catches up.
	@(link_name = "gst_clock_set_calibration")
	clock_set_calibration :: proc(clock: ^Clock, internal: ClockTime, external: ClockTime, rate_num: ClockTime, rate_denom: ClockTime) ---
	// Sets @master as the master clock for @clock. @clock will be automatically
	// calibrated so that gst_clock_get_time() reports the same time as the
	// master clock.
	//
	// A clock provider that slaves its clock to a master can get the current
	// calibration values with gst_clock_get_calibration().
	//
	// @master can be %NULL in which case @clock will not be slaved anymore. It will
	// however keep reporting its time adjusted with the last configured rate
	// and time offsets.
	@(link_name = "gst_clock_set_master")
	clock_set_master :: proc(clock: ^Clock, master: ^Clock) -> b32 ---
	// Sets the accuracy of the clock. Some clocks have the possibility to operate
	// with different accuracy at the expense of more resource usage. There is
	// normally no need to change the default resolution of a clock. The resolution
	// of a clock can only be changed if the clock has the
	// #GST_CLOCK_FLAG_CAN_SET_RESOLUTION flag set.
	@(link_name = "gst_clock_set_resolution")
	clock_set_resolution :: proc(clock: ^Clock, resolution: ClockTime) -> ClockTime ---
	// Sets @clock to synced and emits the #GstClock::synced signal, and wakes up any
	// thread waiting in gst_clock_wait_for_sync().
	//
	// This function must only be called if %GST_CLOCK_FLAG_NEEDS_STARTUP_SYNC
	// is set on the clock, and is intended to be called by subclasses only.
	@(link_name = "gst_clock_set_synced")
	clock_set_synced :: proc(clock: ^Clock, synced: b32) ---
	// Sets the amount of time, in nanoseconds, to sample master and slave
	// clocks
	@(link_name = "gst_clock_set_timeout")
	clock_set_timeout :: proc(clock: ^Clock, timeout: ClockTime) ---
	// Reinitializes the provided single shot @id to the provided time. Does not
	// modify the reference count.
	@(link_name = "gst_clock_single_shot_id_reinit")
	clock_single_shot_id_reinit :: proc(clock: ^Clock, id: ClockID, time: ClockTime) -> b32 ---
	// Converts the given @external clock time to the internal time of @clock,
	// using the rate and reference time set with gst_clock_set_calibration().
	// This function should be called with the clock's OBJECT_LOCK held and
	// is mainly used by clock subclasses.
	//
	// This function is the reverse of gst_clock_adjust_unlocked().
	@(link_name = "gst_clock_unadjust_unlocked")
	clock_unadjust_unlocked :: proc(clock: ^Clock, external: ClockTime) -> ClockTime ---
	// Converts the given @external_target clock time to the internal time,
	// using the passed calibration parameters. This function performs the
	// same calculation as gst_clock_unadjust_unlocked() when called using the
	// current calibration parameters.
	//
	// Note: The @clock parameter is unused and can be NULL
	@(link_name = "gst_clock_unadjust_with_calibration")
	clock_unadjust_with_calibration :: proc(clock: ^Clock, external_target: ClockTime, cinternal: ClockTime, cexternal: ClockTime, cnum: ClockTime, cdenom: ClockTime) -> ClockTime ---
	// Waits until @clock is synced for reporting the current time. If @timeout
	// is %GST_CLOCK_TIME_NONE it will wait forever, otherwise it will time out
	// after @timeout nanoseconds.
	//
	// For asynchronous waiting, the #GstClock::synced signal can be used.
	//
	// This returns immediately with %TRUE if %GST_CLOCK_FLAG_NEEDS_STARTUP_SYNC
	// is not set on the clock, or if the clock is already synced.
	@(link_name = "gst_clock_wait_for_sync")
	clock_wait_for_sync :: proc(clock: ^Clock, timeout: ClockTime) -> b32 ---
	// Compares the two #GstClockID instances. This function can be used
	// as a GCompareFunc when sorting ids.
	@(link_name = "gst_clock_id_compare_func")
	clock_id_compare_func :: proc(id1: rawptr, id2: rawptr) -> c.int ---
	// This function returns the underlying clock.
	// return transfer: full, nullable: true
	@(link_name = "gst_clock_id_get_clock")
	clock_id_get_clock :: proc(id: ClockID) -> ^Clock ---
	// Gets the time of the clock ID
	@(link_name = "gst_clock_id_get_time")
	clock_id_get_time :: proc(id: ClockID) -> ClockTime ---
	// Increases the refcount of given @id.
	// return transfer: full, nullable: false
	@(link_name = "gst_clock_id_ref")
	clock_id_ref :: proc(id: ClockID) -> ClockID ---
	// Unrefs given @id. When the refcount reaches 0 the
	// #GstClockID will be freed.
	@(link_name = "gst_clock_id_unref")
	clock_id_unref :: proc(id: ClockID) ---
	// Cancels an outstanding request with @id. This can either
	// be an outstanding async notification or a pending sync notification.
	// After this call, @id cannot be used anymore to receive sync or
	// async notifications, you need to create a new #GstClockID.
	@(link_name = "gst_clock_id_unschedule")
	clock_id_unschedule :: proc(id: ClockID) ---
	// This function returns whether @id uses @clock as the underlying clock.
	// @clock can be NULL, in which case the return value indicates whether
	// the underlying clock has been freed.  If this is the case, the @id is
	// no longer usable and should be freed.
	@(link_name = "gst_clock_id_uses_clock")
	clock_id_uses_clock :: proc(id: ClockID, clock: ^Clock) -> b32 ---
	// Performs a blocking wait on @id.
	// @id should have been created with gst_clock_new_single_shot_id()
	// or gst_clock_new_periodic_id() and should not have been unscheduled
	// with a call to gst_clock_id_unschedule().
	//
	// If the @jitter argument is not %NULL and this function returns #GST_CLOCK_OK
	// or #GST_CLOCK_EARLY, it will contain the difference
	// against the clock and the time of @id when this method was
	// called.
	// Positive values indicate how late @id was relative to the clock
	// (in which case this function will return #GST_CLOCK_EARLY).
	// Negative values indicate how much time was spent waiting on the clock
	// before this function returned.
	@(link_name = "gst_clock_id_wait")
	clock_id_wait_c :: proc(id: ClockID, jitter: ^ClockTimeDiff) -> ClockReturn ---
	// Registers a callback on the given #GstClockID @id with the given
	// function and user_data. When passing a #GstClockID with an invalid
	// time to this function, the callback will be called immediately
	// with  a time set to %GST_CLOCK_TIME_NONE. The callback will
	// be called when the time of @id has been reached.
	//
	// The callback @func can be invoked from any thread, either provided by the
	// core or from a streaming thread. The application should be prepared for this.
	@(link_name = "gst_clock_id_wait_async")
	clock_id_wait_async :: proc(id: ClockID, func: ClockCallback, user_data: rawptr, destroy_data: glib.DestroyNotify) -> ClockReturn ---
	@(link_name = "gst_control_binding_get_type")
	control_binding_get_type :: proc() -> c.size_t ---
	// Gets a number of #GValues for the given controlled property starting at the
	// requested time. The array @values need to hold enough space for @n_values of
	// #GValue.
	//
	// This function is useful if one wants to e.g. draw a graph of the control
	// curve or apply a control curve sample by sample.
	@(link_name = "gst_control_binding_get_g_value_array")
	control_binding_get_g_value_array_c :: proc(binding: ^ControlBinding, timestamp: ClockTime, interval: ClockTime, n_values: c.uint, values: [^]gobject.Value) -> b32 ---
	// Gets the value for the given controlled property at the requested time.
	// return transfer: full, nullable: true
	@(link_name = "gst_control_binding_get_value")
	control_binding_get_value :: proc(binding: ^ControlBinding, timestamp: ClockTime) -> ^gobject.Value ---
	// Checks if the control binding is disabled.
	@(link_name = "gst_control_binding_is_disabled")
	control_binding_is_disabled :: proc(binding: ^ControlBinding) -> b32 ---
	// This function is used to disable a control binding for some time, i.e.
	// gst_object_sync_values() will do nothing.
	@(link_name = "gst_control_binding_set_disabled")
	control_binding_set_disabled :: proc(binding: ^ControlBinding, disabled: b32) ---
	// Sets the property of the @object, according to the #GstControlSources that
	// handles it and for the given timestamp.
	//
	// If this function fails, it is most likely the application developers fault.
	// Most probably the control sources are not setup correctly.
	@(link_name = "gst_control_binding_sync_values")
	control_binding_sync_values :: proc(binding: ^ControlBinding, object: ^Object, timestamp: ClockTime, last_sync: ClockTime) -> b32 ---
	@(link_name = "gst_control_source_get_type")
	control_source_get_type :: proc() -> c.size_t ---
	// Gets the value for this #GstControlSource at a given timestamp.
	@(link_name = "gst_control_source_get_value")
	control_source_get_value_c :: proc(self: ^ControlSource, timestamp: ClockTime, value: ^c.double) -> b32 ---
	// Gets an array of values for for this #GstControlSource. Values that are
	// undefined contain NANs.
	@(link_name = "gst_control_source_get_value_array")
	control_source_get_value_array_c :: proc(self: ^ControlSource, timestamp: ClockTime, interval: ClockTime, n_values: c.uint, values: [^]c.double) -> b32 ---
	@(link_name = "gst_device_get_type")
	device_get_type :: proc() -> c.size_t ---
	// Creates the element with all of the required parameters set to use
	// this device.
	// return transfer: none, nullable: true
	@(link_name = "gst_device_create_element")
	device_create_element :: proc(device: ^Device, name: cstring) -> ^Element ---
	// Getter for the #GstCaps that this device supports.
	// return transfer: full, nullable: true
	@(link_name = "gst_device_get_caps")
	device_get_caps :: proc(device: ^Device) -> ^Caps ---
	// Gets the "class" of a device. This is a "/" separated list of
	// classes that represent this device. They are a subset of the
	// classes of the #GstDeviceProvider that produced this device.
	// return transfer: full, nullable: false
	@(link_name = "gst_device_get_device_class")
	device_get_device_class :: proc(device: ^Device) -> cstring ---
	// Gets the user-friendly name of the device.
	// return transfer: full, nullable: false
	@(link_name = "gst_device_get_display_name")
	device_get_display_name :: proc(device: ^Device) -> cstring ---
	// Gets the extra properties of a device.
	// return transfer: full, nullable: true
	@(link_name = "gst_device_get_properties")
	device_get_properties :: proc(device: ^Device) -> ^Structure ---
	// Check if @device matches all of the given classes
	@(link_name = "gst_device_has_classes")
	device_has_classes :: proc(device: ^Device, classes: cstring) -> b32 ---
	// Check if @factory matches all of the given classes
	@(link_name = "gst_device_has_classesv")
	device_has_classesv_c :: proc(device: ^Device, classes: [^]cstring) -> b32 ---
	// Tries to reconfigure an existing element to use the device. If this
	// function fails, then one must destroy the element and create a new one
	// using gst_device_create_element().
	//
	// Note: This should only be implemented for elements can change their
	// device in the PLAYING state.
	@(link_name = "gst_device_reconfigure_element")
	device_reconfigure_element :: proc(device: ^Device, element: ^Element) -> b32 ---
	@(link_name = "gst_device_monitor_get_type")
	device_monitor_get_type :: proc() -> c.size_t ---
	// Create a new #GstDeviceMonitor
	// return transfer: full, nullable: false
	@(link_name = "gst_device_monitor_new")
	device_monitor_new :: proc() -> ^DeviceMonitor ---
	// Adds a filter for which #GstDevice will be monitored, any device that matches
	// all these classes and the #GstCaps will be returned.
	//
	// If this function is called multiple times to add more filters, each will be
	// matched independently. That is, adding more filters will not further restrict
	// what devices are matched.
	//
	// The #GstCaps supported by the device as returned by gst_device_get_caps() are
	// not intersected with caps filters added using this function.
	//
	// Filters must be added before the #GstDeviceMonitor is started.
	@(link_name = "gst_device_monitor_add_filter")
	device_monitor_add_filter :: proc(monitor: ^DeviceMonitor, classes: cstring, caps: ^Caps) -> c.uint ---
	// Gets the #GstBus of this #GstDeviceMonitor
	// return transfer: full, nullable: false
	@(link_name = "gst_device_monitor_get_bus")
	device_monitor_get_bus :: proc(monitor: ^DeviceMonitor) -> ^Bus ---
	// Gets a list of devices from all of the relevant monitors. This may actually
	// probe the hardware if the monitor is not currently started.
	//
	// Since 1.28.3, this function will block until the monitor has finished
	// starting if gst_device_monitor_start() has been called.
	// return transfer: full, nullable: true
	@(link_name = "gst_device_monitor_get_devices")
	device_monitor_get_devices :: proc(monitor: ^DeviceMonitor) -> ^glib.List ---
	// Get a list of the currently selected device provider factories.
	//
	// This
	// return transfer: full, nullable: false
	@(link_name = "gst_device_monitor_get_providers")
	device_monitor_get_providers :: proc(monitor: ^DeviceMonitor) -> [^]cstring ---
	// Get if @monitor is currently showing all devices, even those from hidden
	// providers.
	@(link_name = "gst_device_monitor_get_show_all_devices")
	device_monitor_get_show_all_devices :: proc(monitor: ^DeviceMonitor) -> b32 ---
	// Removes a filter from the #GstDeviceMonitor using the id that was returned
	// by gst_device_monitor_add_filter().
	@(link_name = "gst_device_monitor_remove_filter")
	device_monitor_remove_filter :: proc(monitor: ^DeviceMonitor, filter_id: c.uint) -> b32 ---
	// Set if all devices should be visible, even those devices from hidden
	// providers. Setting @show_all to true might show some devices multiple times.
	@(link_name = "gst_device_monitor_set_show_all_devices")
	device_monitor_set_show_all_devices :: proc(monitor: ^DeviceMonitor, show_all: b32) ---
	// Starts monitoring the devices, once this has succeeded, the
	// %GST_MESSAGE_DEVICE_ADDED and %GST_MESSAGE_DEVICE_REMOVED messages
	// will be emitted on the bus when the list of devices changes.
	//
	// Since 1.28, device providers are started asynchronously and
	// %GST_MESSAGE_DEVICE_MONITOR_STARTED will be emitted once the initial list
	// of devices has been populated, signalling that monitor startup has
	// completed.
	//
	// The monitor will hold a strong reference to itself while it is populating
	// devices asynchronously, so you must call gst_device_monitor_stop() before
	// unreffing if you want monitoring to stop immediately.
	@(link_name = "gst_device_monitor_start")
	device_monitor_start :: proc(monitor: ^DeviceMonitor) -> b32 ---
	// Stops monitoring the devices.
	@(link_name = "gst_device_monitor_stop")
	device_monitor_stop :: proc(monitor: ^DeviceMonitor) ---
	@(link_name = "gst_device_provider_get_type")
	device_provider_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_device_provider_can_monitor")
	device_provider_can_monitor :: proc(provider: ^DeviceProvider) -> b32 ---
	// Posts a message on the provider's #GstBus to inform applications that
	// a new device has been added.
	//
	// This is for use by subclasses.
	//
	// @device's reference count will be incremented, and any floating reference
	// will be removed (see gst_object_ref_sink()).
	@(link_name = "gst_device_provider_device_add")
	device_provider_device_add :: proc(provider: ^DeviceProvider, device: ^Device) ---
	// This function is used when @changed_device was modified into its new form
	// @device. This will post a `DEVICE_CHANGED` message on the bus to let
	// the application know that the device was modified. #GstDevice is immutable
	// for MT. safety purposes so this is an "atomic" way of letting the application
	// know when a device was modified.
	@(link_name = "gst_device_provider_device_changed")
	device_provider_device_changed :: proc(provider: ^DeviceProvider, device: ^Device, changed_device: ^Device) ---
	// Posts a message on the provider's #GstBus to inform applications that
	// a device has been removed.
	//
	// This is for use by subclasses.
	@(link_name = "gst_device_provider_device_remove")
	device_provider_device_remove :: proc(provider: ^DeviceProvider, device: ^Device) ---
	// Gets the #GstBus of this #GstDeviceProvider
	// return transfer: full, nullable: false
	@(link_name = "gst_device_provider_get_bus")
	device_provider_get_bus :: proc(provider: ^DeviceProvider) -> ^Bus ---
	// Gets a list of devices that this provider understands. This may actually
	// probe the hardware if the provider is not currently started.
	//
	// If the provider has been started, this will return the same #GstDevice
	// objects that have been returned by the #GST_MESSAGE_DEVICE_ADDED messages.
	// return transfer: full, nullable: false
	@(link_name = "gst_device_provider_get_devices")
	device_provider_get_devices :: proc(provider: ^DeviceProvider) -> ^glib.List ---
	// Retrieves the factory that was used to create this device provider.
	// return transfer: none, nullable: true
	@(link_name = "gst_device_provider_get_factory")
	device_provider_get_factory :: proc(provider: ^DeviceProvider) -> ^DeviceProviderFactory ---
	// Get the provider factory names of the #GstDeviceProvider instances that
	// are hidden by @provider.
	// return transfer: full, nullable: false
	@(link_name = "gst_device_provider_get_hidden_providers")
	device_provider_get_hidden_providers :: proc(provider: ^DeviceProvider) -> [^]cstring ---
	// Get metadata with @key in @provider.
	@(link_name = "gst_device_provider_get_metadata")
	device_provider_get_metadata :: proc(provider: ^DeviceProvider, key: cstring) -> cstring ---
	// Make @provider hide the devices from the factory with @name.
	//
	// This function is used when @provider will also provide the devices reported
	// by provider factory @name. A monitor should stop monitoring the
	// device provider with @name to avoid duplicate devices.
	@(link_name = "gst_device_provider_hide_provider")
	device_provider_hide_provider :: proc(provider: ^DeviceProvider, name: cstring) ---
	// This function can be used to know if the @provider was successfully started.
	@(link_name = "gst_device_provider_is_started")
	device_provider_is_started :: proc(provider: ^DeviceProvider) -> b32 ---
	// Starts providering the devices. This will cause #GST_MESSAGE_DEVICE_ADDED
	// and #GST_MESSAGE_DEVICE_REMOVED messages to be posted on the provider's bus
	// when devices are added or removed from the system.
	//
	// Since the #GstDeviceProvider is a singleton,
	// gst_device_provider_start() may already have been called by another
	// user of the object, gst_device_provider_stop() needs to be called the same
	// number of times.
	//
	// After this function has been called, gst_device_provider_get_devices() will
	// return the same objects that have been received from the
	// #GST_MESSAGE_DEVICE_ADDED messages and will no longer probe.
	@(link_name = "gst_device_provider_start")
	device_provider_start :: proc(provider: ^DeviceProvider) -> b32 ---
	// Decreases the use-count by one. If the use count reaches zero, this
	// #GstDeviceProvider will stop providering the devices. This needs to be
	// called the same number of times that gst_device_provider_start() was called.
	@(link_name = "gst_device_provider_stop")
	device_provider_stop :: proc(provider: ^DeviceProvider) ---
	// Make @provider unhide the devices from factory @name.
	//
	// This function is used when @provider will no longer provide the devices
	// reported by provider factory @name. A monitor should start
	// monitoring the devices from provider factory @name in order to see
	// all devices again.
	@(link_name = "gst_device_provider_unhide_provider")
	device_provider_unhide_provider :: proc(provider: ^DeviceProvider, name: cstring) ---
	// Create a new device providerfactory capable of instantiating objects of the
	// @type and add the factory to @plugin.
	@(link_name = "gst_device_provider_register")
	device_provider_register :: proc(plugin: ^Plugin, name: cstring, rank: c.uint, type_: c.size_t) -> b32 ---
	@(link_name = "gst_device_provider_factory_get_type")
	device_provider_factory_get_type :: proc() -> c.size_t ---
	// Returns the device provider of the type defined by the given device
	// providerfactory.
	// return transfer: full, nullable: true
	@(link_name = "gst_device_provider_factory_get")
	device_provider_factory_get :: proc(factory: ^DeviceProviderFactory) -> ^DeviceProvider ---
	// Get the #GType for device providers managed by this factory. The type can
	// only be retrieved if the device provider factory is loaded, which can be
	// assured with gst_plugin_feature_load().
	@(link_name = "gst_device_provider_factory_get_device_provider_type")
	device_provider_factory_get_device_provider_type :: proc(factory: ^DeviceProviderFactory) -> c.size_t ---
	// Get the metadata on @factory with @key.
	// return transfer: none, nullable: true
	@(link_name = "gst_device_provider_factory_get_metadata")
	device_provider_factory_get_metadata :: proc(factory: ^DeviceProviderFactory, key: cstring) -> cstring ---
	// Get the available keys for the metadata on @factory.
	// return transfer: full, nullable: true
	@(link_name = "gst_device_provider_factory_get_metadata_keys")
	device_provider_factory_get_metadata_keys :: proc(factory: ^DeviceProviderFactory) -> [^]cstring ---
	// Check if @factory matches all of the given @classes
	@(link_name = "gst_device_provider_factory_has_classes")
	device_provider_factory_has_classes :: proc(factory: ^DeviceProviderFactory, classes: cstring) -> b32 ---
	// Check if @factory matches all of the given classes
	@(link_name = "gst_device_provider_factory_has_classesv")
	device_provider_factory_has_classesv_c :: proc(factory: ^DeviceProviderFactory, classes: [^]cstring) -> b32 ---
	// Search for an device provider factory of the given name. Refs the returned
	// device provider factory; caller is responsible for unreffing.
	// return transfer: full, nullable: true
	@(link_name = "gst_device_provider_factory_find")
	device_provider_factory_find :: proc(name: cstring) -> ^DeviceProviderFactory ---
	// Returns the device provider of the type defined by the given device
	// provider factory.
	// return transfer: full, nullable: true
	@(link_name = "gst_device_provider_factory_get_by_name")
	device_provider_factory_get_by_name :: proc(factoryname: cstring) -> ^DeviceProvider ---
	// Get a list of factories with a rank greater or equal to @minrank.
	// The list of factories is returned by decreasing rank.
	// return transfer: full, nullable: false
	@(link_name = "gst_device_provider_factory_list_get_device_providers")
	device_provider_factory_list_get_device_providers :: proc(minrank: Rank) -> ^glib.List ---
	@(link_name = "gst_double_range_get_type")
	double_range_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_dynamic_type_factory_get_type")
	dynamic_type_factory_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_dynamic_type_factory_load")
	dynamic_type_factory_load :: proc(factoryname: cstring) -> c.size_t ---
	@(link_name = "gst_element_get_type")
	element_get_type :: proc() -> c.size_t ---
	// Abort the state change of the element. This function is used
	// by elements that do asynchronous state changes and find out
	// something is wrong.
	//
	// This function should be called with the STATE_LOCK held.
	//
	// MT safe.
	@(link_name = "gst_element_abort_state")
	element_abort_state :: proc(element: ^Element) ---
	// Adds a pad (link point) to @element. @pad's parent will be set to @element;
	// see gst_object_set_parent() for refcounting information.
	//
	// Pads are automatically activated when added in the PAUSED or PLAYING
	// state.
	//
	// The pad and the element should be unlocked when calling this function.
	//
	// This function will emit the #GstElement::pad-added signal on the element.
	@(link_name = "gst_element_add_pad")
	element_add_pad :: proc(element: ^Element, pad: ^Pad) -> b32 ---
	@(link_name = "gst_element_add_property_deep_notify_watch")
	element_add_property_deep_notify_watch :: proc(element: ^Element, property_name: cstring, include_value: b32) -> c.ulong ---
	@(link_name = "gst_element_add_property_notify_watch")
	element_add_property_notify_watch :: proc(element: ^Element, property_name: cstring, include_value: b32) -> c.ulong ---
	// Calls @func from another thread and passes @user_data to it. This is to be
	// used for cases when a state change has to be performed from a streaming
	// thread, directly via gst_element_set_state() or indirectly e.g. via SEEK
	// events.
	//
	// Calling those functions directly from the streaming thread will cause
	// deadlocks in many situations, as they might involve waiting for the
	// streaming thread to shut down from this very streaming thread.
	//
	// MT safe.
	@(link_name = "gst_element_call_async")
	element_call_async :: proc(element: ^Element, func: ElementCallAsyncFunc, user_data: rawptr, destroy_notify: glib.DestroyNotify) ---
	// Perform @transition on @element.
	//
	// This function must be called with STATE_LOCK held and is mainly used
	// internally.
	@(link_name = "gst_element_change_state")
	element_change_state :: proc(element: ^Element, transition: StateChange) -> StateChangeReturn ---
	// Commit the state change of the element and proceed to the next
	// pending state if any. This function is used
	// by elements that do asynchronous state changes.
	// The core will normally call this method automatically when an
	// element returned %GST_STATE_CHANGE_SUCCESS from the state change function.
	//
	// If after calling this method the element still has not reached
	// the pending state, the next state change is performed.
	//
	// This method is used internally and should normally not be called by plugins
	// or applications.
	//
	// This function must be called with STATE_LOCK held.
	@(link_name = "gst_element_continue_state")
	element_continue_state :: proc(element: ^Element, ret: StateChangeReturn) -> StateChangeReturn ---
	// Creates a pad for each pad template that is always available.
	// This function is only useful during object initialization of
	// subclasses of #GstElement.
	@(link_name = "gst_element_create_all_pads")
	element_create_all_pads :: proc(element: ^Element) ---
	// Creates a stream-id for @element by combining the upstream information with
	// the @stream_id.
	//
	// This function generates an unique stream-id by getting the upstream
	// stream-start event stream ID and appending @stream_id to it. If the element
	// has no sinkpad it will generate an upstream stream-id by doing an URI query
	// on the element and in the worst case just uses a random number. Source
	// elements that don't implement the URI handler interface should ideally
	// generate a unique, deterministic stream-id manually instead.
	//
	// Since stream IDs are sorted alphabetically, any numbers in the stream ID
	// should be printed with a fixed number of characters, preceded by 0's, such as
	// by using the format \%03u instead of \%u.
	// return transfer: full, nullable: false
	@(link_name = "gst_element_decorate_stream_id")
	element_decorate_stream_id :: proc(element: ^Element, stream_id: cstring) -> cstring ---
	// Call @func with @user_data for each of @element's pads. @func will be called
	// exactly once for each pad that exists at the time of this call, unless
	// one of the calls to @func returns %FALSE in which case we will stop
	// iterating pads and return early. If new pads are added or pads are removed
	// while pads are being iterated, this will not be taken into account until
	// next time this function is used.
	@(link_name = "gst_element_foreach_pad")
	element_foreach_pad :: proc(element: ^Element, func: ElementForeachPadFunc, user_data: rawptr) -> b32 ---
	// Call @func with @user_data for each of @element's sink pads. @func will be
	// called exactly once for each sink pad that exists at the time of this call,
	// unless one of the calls to @func returns %FALSE in which case we will stop
	// iterating pads and return early. If new sink pads are added or sink pads
	// are removed while the sink pads are being iterated, this will not be taken
	// into account until next time this function is used.
	@(link_name = "gst_element_foreach_sink_pad")
	element_foreach_sink_pad :: proc(element: ^Element, func: ElementForeachPadFunc, user_data: rawptr) -> b32 ---
	// Call @func with @user_data for each of @element's source pads. @func will be
	// called exactly once for each source pad that exists at the time of this call,
	// unless one of the calls to @func returns %FALSE in which case we will stop
	// iterating pads and return early. If new source pads are added or source pads
	// are removed while the source pads are being iterated, this will not be taken
	// into account until next time this function is used.
	@(link_name = "gst_element_foreach_src_pad")
	element_foreach_src_pad :: proc(element: ^Element, func: ElementForeachPadFunc, user_data: rawptr) -> b32 ---
	// Returns the base time of the element. The base time is the
	// absolute time of the clock when this element was last put to
	// PLAYING. Subtracting the base time from the clock time gives
	// the running time of the element.
	@(link_name = "gst_element_get_base_time")
	element_get_base_time :: proc(element: ^Element) -> ClockTime ---
	// Returns the bus of the element. Note that only a #GstPipeline will provide a
	// bus for the application.
	// return transfer: full, nullable: true
	@(link_name = "gst_element_get_bus")
	element_get_bus :: proc(element: ^Element) -> ^Bus ---
	// Gets the currently configured clock of the element. This is the clock as was
	// last set with gst_element_set_clock().
	//
	// Elements in a pipeline will only have their clock set when the
	// pipeline is in the PLAYING state.
	// return transfer: full, nullable: true
	@(link_name = "gst_element_get_clock")
	element_get_clock :: proc(element: ^Element) -> ^Clock ---
	// Looks for an unlinked pad to which the given pad can link. It is not
	// guaranteed that linking the pads will work, though it should work in most
	// cases.
	//
	// This function will first attempt to find a compatible unlinked ALWAYS pad,
	// and if none can be found, it will request a compatible REQUEST pad by looking
	// at the templates of @element.
	// return transfer: full, nullable: true
	@(link_name = "gst_element_get_compatible_pad")
	element_get_compatible_pad :: proc(element: ^Element, pad: ^Pad, caps: ^Caps) -> ^Pad ---
	// Retrieves a pad template from @element that is compatible with @compattempl.
	// Pads from compatible templates can be linked together.
	// return transfer: none, nullable: true
	@(link_name = "gst_element_get_compatible_pad_template")
	element_get_compatible_pad_template :: proc(element: ^Element, compattempl: ^PadTemplate) -> ^PadTemplate ---
	// Gets the context with @context_type set on the element or NULL.
	//
	// MT safe.
	// return transfer: full, nullable: true
	@(link_name = "gst_element_get_context")
	element_get_context :: proc(element: ^Element, context_type: cstring) -> ^Context ---
	// Gets the context with @context_type set on the element or NULL.
	// return transfer: full, nullable: true
	@(link_name = "gst_element_get_context_unlocked")
	element_get_context_unlocked :: proc(element: ^Element, context_type: cstring) -> ^Context ---
	// Gets the contexts set on the element.
	//
	// MT safe.
	// return transfer: full, nullable: false
	@(link_name = "gst_element_get_contexts")
	element_get_contexts :: proc(element: ^Element) -> ^glib.List ---
	// Returns the current clock time of the element, as in, the time of the
	// element's clock, or GST_CLOCK_TIME_NONE if there is no clock.
	@(link_name = "gst_element_get_current_clock_time")
	element_get_current_clock_time :: proc(element: ^Element) -> ClockTime ---
	// Returns the running time of the element. The running time is the
	// element's clock time minus its base time. Will return GST_CLOCK_TIME_NONE
	// if the element has no clock, or if its base time has not been set.
	@(link_name = "gst_element_get_current_running_time")
	element_get_current_running_time :: proc(element: ^Element) -> ClockTime ---
	// Retrieves the factory that was used to create this element.
	// return transfer: none, nullable: true
	@(link_name = "gst_element_get_factory")
	element_get_factory :: proc(element: ^Element) -> ^ElementFactory ---
	// Get metadata with @key in @klass.
	@(link_name = "gst_element_get_metadata")
	element_get_metadata :: proc(element: ^Element, key: cstring) -> cstring ---
	// Retrieves a padtemplate from @element with the given name.
	// return transfer: none, nullable: true
	@(link_name = "gst_element_get_pad_template")
	element_get_pad_template :: proc(element: ^Element, name: cstring) -> ^PadTemplate ---
	// Retrieves a list of the pad templates associated with @element. The
	// list must not be modified by the calling code.
	@(link_name = "gst_element_get_pad_template_list")
	element_get_pad_template_list :: proc(element: ^Element) -> ^glib.List ---
	// The name of this function is confusing to people learning GStreamer.
	// gst_element_request_pad_simple() aims at making it more explicit it is
	// a simplified gst_element_request_pad().
	// return transfer: full, nullable: true
	@(link_name = "gst_element_get_request_pad")
	element_get_request_pad :: proc(element: ^Element, name: cstring) -> ^Pad ---
	// Returns the start time of the element. The start time is the
	// running time of the clock when this element was last put to PAUSED.
	//
	// Usually the start_time is managed by a toplevel element such as
	// #GstPipeline.
	//
	// MT safe.
	@(link_name = "gst_element_get_start_time")
	element_get_start_time :: proc(element: ^Element) -> ClockTime ---
	// Gets the state of the element.
	//
	// For elements that performed an ASYNC state change, as reported by
	// gst_element_set_state(), this function will block up to the
	// specified timeout value for the state change to complete.
	// If the element completes the state change or goes into
	// an error, this function returns immediately with a return value of
	// %GST_STATE_CHANGE_SUCCESS or %GST_STATE_CHANGE_FAILURE respectively.
	//
	// For elements that did not return %GST_STATE_CHANGE_ASYNC, this function
	// returns the current and pending state immediately.
	//
	// This function returns %GST_STATE_CHANGE_NO_PREROLL if the element
	// successfully changed its state but is not able to provide data yet.
	// This mostly happens for live sources that only produce data in
	// %GST_STATE_PLAYING. While the state change return is equivalent to
	// %GST_STATE_CHANGE_SUCCESS, it is returned to the application to signal that
	// some sink elements might not be able to complete their state change because
	// an element is not producing data to complete the preroll. When setting the
	// element to playing, the preroll will complete and playback will start.
	@(link_name = "gst_element_get_state")
	element_get_state_c :: proc(element: ^Element, state: ^State, pending: ^State, timeout: ClockTime) -> StateChangeReturn ---
	// Retrieves a pad from @element by name. This version only retrieves
	// already-existing (i.e. 'static') pads.
	// return transfer: full, nullable: true
	@(link_name = "gst_element_get_static_pad")
	element_get_static_pad :: proc(element: ^Element, name: cstring) -> ^Pad ---
	// Checks if the state of an element is locked.
	// If the state of an element is locked, state changes of the parent don't
	// affect the element.
	// This way you can leave currently unused elements inside bins. Just lock their
	// state before changing the state from #GST_STATE_NULL.
	//
	// MT safe.
	@(link_name = "gst_element_is_locked_state")
	element_is_locked_state :: proc(element: ^Element) -> b32 ---
	// Retrieves an iterator of @element's pads. The iterator should
	// be freed after usage. Also more specialized iterators exists such as
	// gst_element_iterate_src_pads() or gst_element_iterate_sink_pads().
	//
	// The order of pads returned by the iterator will be the order in which
	// the pads were added to the element.
	// return transfer: full, nullable: false
	@(link_name = "gst_element_iterate_pads")
	element_iterate_pads :: proc(element: ^Element) -> ^Iterator ---
	// Retrieves an iterator of @element's sink pads.
	//
	// The order of pads returned by the iterator will be the order in which
	// the pads were added to the element.
	// return transfer: full, nullable: false
	@(link_name = "gst_element_iterate_sink_pads")
	element_iterate_sink_pads :: proc(element: ^Element) -> ^Iterator ---
	// Retrieves an iterator of @element's source pads.
	//
	// The order of pads returned by the iterator will be the order in which
	// the pads were added to the element.
	// return transfer: full, nullable: false
	@(link_name = "gst_element_iterate_src_pads")
	element_iterate_src_pads :: proc(element: ^Element) -> ^Iterator ---
	// Links @src to @dest. The link must be from source to
	// destination; the other direction will not be tried. The function looks for
	// existing pads that aren't linked yet. It will request new pads if necessary.
	// Such pads need to be released manually when unlinking.
	// If multiple links are possible, only one is established.
	//
	// Make sure you have added your elements to a bin or pipeline with
	// gst_bin_add() before trying to link them.
	@(link_name = "gst_element_link")
	element_link :: proc(src: ^Element, dest: ^Element) -> b32 ---
	// Links @src to @dest using the given caps as filtercaps.
	// The link must be from source to
	// destination; the other direction will not be tried. The function looks for
	// existing pads that aren't linked yet. It will request new pads if necessary.
	// If multiple links are possible, only one is established.
	//
	// Make sure you have added your elements to a bin or pipeline with
	// gst_bin_add() before trying to link them.
	@(link_name = "gst_element_link_filtered")
	element_link_filtered :: proc(src: ^Element, dest: ^Element, filter: ^Caps) -> b32 ---
	// Links the two named pads of the source and destination elements.
	// Side effect is that if one of the pads has no parent, it becomes a
	// child of the parent of the other element.  If they have different
	// parents, the link fails.
	@(link_name = "gst_element_link_pads")
	element_link_pads :: proc(src: ^Element, srcpadname: cstring, dest: ^Element, destpadname: cstring) -> b32 ---
	// Links the two named pads of the source and destination elements. Side effect
	// is that if one of the pads has no parent, it becomes a child of the parent of
	// the other element. If they have different parents, the link fails. If @caps
	// is not %NULL, makes sure that the caps of the link is a subset of @caps.
	@(link_name = "gst_element_link_pads_filtered")
	element_link_pads_filtered :: proc(src: ^Element, srcpadname: cstring, dest: ^Element, destpadname: cstring, filter: ^Caps) -> b32 ---
	// Links the two named pads of the source and destination elements.
	// Side effect is that if one of the pads has no parent, it becomes a
	// child of the parent of the other element.  If they have different
	// parents, the link fails.
	//
	// Calling gst_element_link_pads_full() with @flags == %GST_PAD_LINK_CHECK_DEFAULT
	// is the same as calling gst_element_link_pads() and the recommended way of
	// linking pads with safety checks applied.
	//
	// This is a convenience function for gst_pad_link_full().
	@(link_name = "gst_element_link_pads_full")
	element_link_pads_full :: proc(src: ^Element, srcpadname: cstring, dest: ^Element, destpadname: cstring, flags: PadLinkCheck) -> b32 ---
	// Brings the element to the lost state. The current state of the
	// element is copied to the pending state so that any call to
	// gst_element_get_state() will return %GST_STATE_CHANGE_ASYNC.
	//
	// An ASYNC_START message is posted. If the element was PLAYING, it will
	// go to PAUSED. The element will be restored to its PLAYING state by
	// the parent pipeline when it prerolls again.
	//
	// This is mostly used for elements that lost their preroll buffer
	// in the %GST_STATE_PAUSED or %GST_STATE_PLAYING state after a flush,
	// they will go to their pending state again when a new preroll buffer is
	// queued. This function can only be called when the element is currently
	// not in error or an async state change.
	//
	// This function is used internally and should normally not be called from
	// plugins or applications.
	@(link_name = "gst_element_lost_state")
	element_lost_state :: proc(element: ^Element) ---
	// Post an error, warning or info message on the bus from inside an element.
	//
	// @type must be of #GST_MESSAGE_ERROR, #GST_MESSAGE_WARNING or
	// #GST_MESSAGE_INFO.
	//
	// MT safe.
	@(link_name = "gst_element_message_full")
	element_message_full :: proc(element: ^Element, type_: MessageType, domain: glib.Quark, code: c.int, text: cstring, debug: cstring, file: cstring, function: cstring, line: c.int) ---
	// Post an error, warning or info message on the bus from inside an element.
	//
	// @type must be of #GST_MESSAGE_ERROR, #GST_MESSAGE_WARNING or
	// #GST_MESSAGE_INFO.
	@(link_name = "gst_element_message_full_with_details")
	element_message_full_with_details :: proc(element: ^Element, type_: MessageType, domain: glib.Quark, code: c.int, text: cstring, debug: cstring, file: cstring, function: cstring, line: c.int, structure: ^Structure) ---
	// Use this function to signal that the element does not expect any more pads
	// to show up in the current pipeline. This function should be called whenever
	// pads have been added by the element itself. Elements with #GST_PAD_SOMETIMES
	// pad templates use this in combination with autopluggers to figure out that
	// the element is done initializing its pads.
	//
	// This function emits the #GstElement::no-more-pads signal.
	//
	// MT safe.
	@(link_name = "gst_element_no_more_pads")
	element_no_more_pads :: proc(element: ^Element) ---
	// Post a message on the element's #GstBus. This function takes ownership of the
	// message; if you want to access the message after this call, you should add an
	// additional reference before calling.
	@(link_name = "gst_element_post_message")
	element_post_message :: proc(element: ^Element, message: ^Message) -> b32 ---
	// Get the clock provided by the given element.
	// > An element is only required to provide a clock in the PAUSED
	// > state. Some elements can provide a clock in other states.
	// return transfer: full, nullable: true
	@(link_name = "gst_element_provide_clock")
	element_provide_clock :: proc(element: ^Element) -> ^Clock ---
	// Performs a query on the given element.
	//
	// For elements that don't implement a query handler, this function
	// forwards the query to a random srcpad or to the peer of a
	// random linked sinkpad of this element.
	//
	// Please note that some queries might need a running pipeline to work.
	@(link_name = "gst_element_query")
	element_query :: proc(element: ^Element, query: ^Query) -> b32 ---
	// Queries an element to convert @src_val in @src_format to @dest_format.
	@(link_name = "gst_element_query_convert")
	element_query_convert_c :: proc(element: ^Element, src_format: Format, src_val: i64, dest_format: Format, dest_val: ^i64) -> b32 ---
	// Queries an element (usually top-level pipeline or playbin element) for the
	// total stream duration in nanoseconds. This query will only work once the
	// pipeline is prerolled (i.e. reached PAUSED or PLAYING state). The application
	// will receive an ASYNC_DONE message on the pipeline bus when that is the case.
	//
	// If the duration changes for some reason, you will get a DURATION_CHANGED
	// message on the pipeline bus, in which case you should re-query the duration
	// using this function.
	@(link_name = "gst_element_query_duration")
	element_query_duration_c :: proc(element: ^Element, format: Format, duration: ^i64) -> b32 ---
	// Queries an element (usually top-level pipeline or playbin element) for the
	// stream position in nanoseconds. This will be a value between 0 and the
	// stream duration (if the stream duration is known). This query will usually
	// only work once the pipeline is prerolled (i.e. reached PAUSED or PLAYING
	// state). The application will receive an ASYNC_DONE message on the pipeline
	// bus when that is the case.
	//
	// If one repeatedly calls this function one can also create a query and reuse
	// it in gst_element_query().
	@(link_name = "gst_element_query_position")
	element_query_position_c :: proc(element: ^Element, format: Format, cur: ^i64) -> b32 ---
	// Makes the element free the previously requested pad as obtained
	// with gst_element_request_pad().
	//
	// This does not unref the pad. If the pad was created by using
	// gst_element_request_pad(), gst_element_release_request_pad() needs to be
	// followed by gst_object_unref() to free the @pad.
	//
	// MT safe.
	@(link_name = "gst_element_release_request_pad")
	element_release_request_pad :: proc(element: ^Element, pad: ^Pad) ---
	// Removes @pad from @element. @pad will be destroyed if it has not been
	// referenced elsewhere using gst_object_unparent().
	//
	// This function is used by plugin developers and should not be used
	// by applications. Pads that were dynamically requested from elements
	// with gst_element_request_pad() should be released with the
	// gst_element_release_request_pad() function instead.
	//
	// Pads are not automatically deactivated so elements should perform the needed
	// steps to deactivate the pad in case this pad is removed in the PAUSED or
	// PLAYING state. See gst_pad_set_active() for more information about
	// deactivating pads.
	//
	// The pad and the element should be unlocked when calling this function.
	//
	// This function will emit the #GstElement::pad-removed signal on the element.
	@(link_name = "gst_element_remove_pad")
	element_remove_pad :: proc(element: ^Element, pad: ^Pad) -> b32 ---
	@(link_name = "gst_element_remove_property_notify_watch")
	element_remove_property_notify_watch :: proc(element: ^Element, watch_id: c.ulong) ---
	// Retrieves a request pad from the element according to the provided template.
	// Pad templates can be looked up using
	// gst_element_factory_get_static_pad_templates().
	//
	// The pad should be released with gst_element_release_request_pad().
	// return transfer: full, nullable: true
	@(link_name = "gst_element_request_pad")
	element_request_pad :: proc(element: ^Element, templ: ^PadTemplate, name: cstring, caps: ^Caps) -> ^Pad ---
	// Retrieves a pad from the element by name (e.g. "src_\%d"). This version only
	// retrieves request pads. The pad should be released with
	// gst_element_release_request_pad().
	//
	// This method is slower than manually getting the pad template and calling
	// gst_element_request_pad() if the pads should have a specific name (e.g.
	// @name is "src_1" instead of "src_\%u").
	//
	// Note that this function was introduced in GStreamer 1.20 in order to provide
	// a better name to gst_element_get_request_pad(). Prior to 1.20, users
	// should use gst_element_get_request_pad() which provides the same
	// functionality.
	// return transfer: full, nullable: true
	@(link_name = "gst_element_request_pad_simple")
	element_request_pad_simple :: proc(element: ^Element, name: cstring) -> ^Pad ---
	// Sends a seek event to an element. See gst_event_new_seek() for the details of
	// the parameters. The seek event is sent to the element using
	// gst_element_send_event().
	//
	// MT safe.
	@(link_name = "gst_element_seek")
	element_seek :: proc(element: ^Element, rate: c.double, format: Format, flags: SeekFlags, start_type: SeekType, start: i64, stop_type: SeekType, stop: i64) -> b32 ---
	// Simple API to perform a seek on the given element, meaning it just seeks
	// to the given position relative to the start of the stream. For more complex
	// operations like segment seeks (e.g. for looping) or changing the playback
	// rate or seeking relative to the last configured playback segment you should
	// use gst_element_seek().
	//
	// In a completely prerolled PAUSED or PLAYING pipeline, seeking is always
	// guaranteed to return %TRUE on a seekable media type or %FALSE when the media
	// type is certainly not seekable (such as a live stream).
	//
	// Some elements allow for seeking in the READY state, in this
	// case they will store the seek event and execute it when they are put to
	// PAUSED. If the element supports seek in READY, it will always return %TRUE when
	// it receives the event in the READY state.
	@(link_name = "gst_element_seek_simple")
	element_seek_simple :: proc(element: ^Element, format: Format, seek_flags: SeekFlags, seek_pos: i64) -> b32 ---
	// Sends an event to an element. If the element doesn't implement an
	// event handler, the event will be pushed on a random linked sink pad for
	// downstream events or a random linked source pad for upstream events.
	//
	// This function takes ownership of the provided event so you should
	// gst_event_ref() it if you want to reuse the event after this call.
	//
	// MT safe.
	@(link_name = "gst_element_send_event")
	element_send_event :: proc(element: ^Element, event: ^Event) -> b32 ---
	// Set the base time of an element. See gst_element_get_base_time().
	//
	// MT safe.
	@(link_name = "gst_element_set_base_time")
	element_set_base_time :: proc(element: ^Element, time: ClockTime) ---
	// Sets the bus of the element. Increases the refcount on the bus.
	// For internal use only, unless you're testing elements.
	//
	// MT safe.
	@(link_name = "gst_element_set_bus")
	element_set_bus :: proc(element: ^Element, bus: ^Bus) ---
	// Sets the clock for the element. This function increases the
	// refcount on the clock. Any previously set clock on the object
	// is unreffed.
	@(link_name = "gst_element_set_clock")
	element_set_clock :: proc(element: ^Element, clock: ^Clock) -> b32 ---
	// Sets the context of the element. Increases the refcount of the context.
	//
	// MT safe.
	@(link_name = "gst_element_set_context")
	element_set_context :: proc(element: ^Element, context_: ^Context) ---
	// Locks the state of an element, so state changes of the parent don't affect
	// this element anymore.
	//
	// Note that this is racy if the state lock of the parent bin is not taken.
	// The parent bin might've just checked the flag in another thread and as the
	// next step proceed to change the child element's state.
	//
	// MT safe.
	@(link_name = "gst_element_set_locked_state")
	element_set_locked_state :: proc(element: ^Element, locked_state: b32) -> b32 ---
	// Set the start time of an element. The start time of the element is the
	// running time of the element when it last went to the PAUSED state. In READY
	// or after a flushing seek, it is set to 0.
	//
	// Toplevel elements like #GstPipeline will manage the start_time and
	// base_time on its children. Setting the start_time to #GST_CLOCK_TIME_NONE
	// on such a toplevel element will disable the distribution of the base_time to
	// the children and can be useful if the application manages the base_time
	// itself, for example if you want to synchronize capture from multiple
	// pipelines, and you can also ensure that the pipelines have the same clock.
	//
	// MT safe.
	@(link_name = "gst_element_set_start_time")
	element_set_start_time :: proc(element: ^Element, time: ClockTime) ---
	// Sets the state of the element. This function will try to set the
	// requested state by going through all the intermediary states and calling
	// the class's state change function for each.
	//
	// This function can return #GST_STATE_CHANGE_ASYNC, in which case the
	// element will perform the remainder of the state change asynchronously in
	// another thread.
	// An application can use gst_element_get_state() to wait for the completion
	// of the state change or it can wait for a %GST_MESSAGE_ASYNC_DONE or
	// %GST_MESSAGE_STATE_CHANGED on the bus.
	//
	// State changes to %GST_STATE_READY or %GST_STATE_NULL never return
	// #GST_STATE_CHANGE_ASYNC.
	@(link_name = "gst_element_set_state")
	element_set_state :: proc(element: ^Element, state: State) -> StateChangeReturn ---
	// Tries to change the state of the element to the same as its parent.
	// If this function returns %FALSE, the state of element is undefined.
	@(link_name = "gst_element_sync_state_with_parent")
	element_sync_state_with_parent :: proc(element: ^Element) -> b32 ---
	// Unlinks all source pads of the source element with all sink pads
	// of the sink element to which they are linked.
	//
	// If the link has been made using gst_element_link(), it could have created an
	// requestpad, which has to be released using gst_element_release_request_pad().
	@(link_name = "gst_element_unlink")
	element_unlink :: proc(src: ^Element, dest: ^Element) ---
	// Unlinks the two named pads of the source and destination elements.
	//
	// This is a convenience function for gst_pad_unlink().
	@(link_name = "gst_element_unlink_pads")
	element_unlink_pads :: proc(src: ^Element, srcpadname: cstring, dest: ^Element, destpadname: cstring) ---
	// Creates an element for handling the given URI.
	@(link_name = "gst_element_make_from_uri")
	element_make_from_uri_c :: proc(type_: URIType, uri: cstring, elementname: cstring, error_: ^^glib.Error) -> ^Element ---
	// Create a new elementfactory capable of instantiating objects of the
	// @type and add the factory to @plugin.
	@(link_name = "gst_element_register")
	element_register :: proc(plugin: ^Plugin, name: cstring, rank: c.uint, type_: c.size_t) -> b32 ---
	// Gets a string representing the given state change result.
	@(link_name = "gst_element_state_change_return_get_name")
	element_state_change_return_get_name :: proc(state_ret: StateChangeReturn) -> cstring ---
	// Gets a string representing the given state.
	@(link_name = "gst_element_state_get_name")
	element_state_get_name :: proc(state: State) -> cstring ---
	// Marks @type as "documentation should be skipped".
	// Can be useful for dynamically registered element to be excluded from
	// plugin documentation system.
	//
	// Example:
	// ```c
	// GType my_type;
	// GTypeInfo my_type_info;
	//
	// // Fill "my_type_info"
	// ...
	//
	// my_type = g_type_register_static (GST_TYPE_MY_ELEMENT, "my-type-name",
	//    &my_type_info, 0);
	// gst_element_type_set_skip_documentation (my_type);
	// gst_element_register (plugin, "my-plugin-feature-name", rank, my_type);
	// ```
	@(link_name = "gst_element_type_set_skip_documentation")
	element_type_set_skip_documentation :: proc(type_: c.size_t) ---
	@(link_name = "gst_element_factory_get_type")
	element_factory_get_type :: proc() -> c.size_t ---
	// Checks if the factory can sink all possible capabilities.
	@(link_name = "gst_element_factory_can_sink_all_caps")
	element_factory_can_sink_all_caps :: proc(factory: ^ElementFactory, caps: ^Caps) -> b32 ---
	// Checks if the factory can sink any possible capability.
	@(link_name = "gst_element_factory_can_sink_any_caps")
	element_factory_can_sink_any_caps :: proc(factory: ^ElementFactory, caps: ^Caps) -> b32 ---
	// Checks if the factory can src all possible capabilities.
	@(link_name = "gst_element_factory_can_src_all_caps")
	element_factory_can_src_all_caps :: proc(factory: ^ElementFactory, caps: ^Caps) -> b32 ---
	// Checks if the factory can src any possible capability.
	@(link_name = "gst_element_factory_can_src_any_caps")
	element_factory_can_src_any_caps :: proc(factory: ^ElementFactory, caps: ^Caps) -> b32 ---
	// Create a new element of the type defined by the given elementfactory.
	// It will be given the name supplied, since all elements require a name as
	// their first argument.
	// return transfer: none, nullable: true
	@(link_name = "gst_element_factory_create")
	element_factory_create :: proc(factory: ^ElementFactory, name: cstring) -> ^Element ---
	// Create a new element of the type defined by the given elementfactory.
	// The supplied list of properties, will be passed at object construction.
	// return transfer: none, nullable: true
	@(link_name = "gst_element_factory_create_with_properties")
	element_factory_create_with_properties_c :: proc(factory: ^ElementFactory, n: c.uint, names: [^]cstring, values: [^]gobject.Value) -> ^Element ---
	// Get the #GType for elements managed by this factory. The type can
	// only be retrieved if the element factory is loaded, which can be
	// assured with gst_plugin_feature_load().
	@(link_name = "gst_element_factory_get_element_type")
	element_factory_get_element_type :: proc(factory: ^ElementFactory) -> c.size_t ---
	// Get the metadata on @factory with @key.
	// return transfer: none, nullable: true
	@(link_name = "gst_element_factory_get_metadata")
	element_factory_get_metadata :: proc(factory: ^ElementFactory, key: cstring) -> cstring ---
	// Get the available keys for the metadata on @factory.
	// return transfer: full, nullable: true
	@(link_name = "gst_element_factory_get_metadata_keys")
	element_factory_get_metadata_keys :: proc(factory: ^ElementFactory) -> [^]cstring ---
	// Gets the number of pad_templates in this factory.
	@(link_name = "gst_element_factory_get_num_pad_templates")
	element_factory_get_num_pad_templates :: proc(factory: ^ElementFactory) -> c.uint ---
	// Queries whether registered element managed by @factory needs to
	// be excluded from documentation system or not.
	@(link_name = "gst_element_factory_get_skip_documentation")
	element_factory_get_skip_documentation :: proc(factory: ^ElementFactory) -> b32 ---
	// Gets the #GList of #GstStaticPadTemplate for this factory.
	@(link_name = "gst_element_factory_get_static_pad_templates")
	element_factory_get_static_pad_templates :: proc(factory: ^ElementFactory) -> ^glib.List ---
	// Gets a %NULL-terminated array of protocols this element supports or %NULL if
	// no protocols are supported. You may not change the contents of the returned
	// array, as it is still owned by the element factory. Use g_strdupv() to
	// make a copy of the protocol string array if you need to.
	@(link_name = "gst_element_factory_get_uri_protocols")
	element_factory_get_uri_protocols :: proc(factory: ^ElementFactory) -> [^]cstring ---
	// Gets the type of URIs the element supports or #GST_URI_UNKNOWN if none.
	@(link_name = "gst_element_factory_get_uri_type")
	element_factory_get_uri_type :: proc(factory: ^ElementFactory) -> URIType ---
	// Check if @factory implements the interface with name @interfacename.
	@(link_name = "gst_element_factory_has_interface")
	element_factory_has_interface :: proc(factory: ^ElementFactory, interfacename: cstring) -> b32 ---
	// Check if @factory is of the given types.
	@(link_name = "gst_element_factory_list_is_type")
	element_factory_list_is_type :: proc(factory: ^ElementFactory, type_: ElementFactoryListType) -> b32 ---
	// Search for an element factory of the given name. Refs the returned
	// element factory; caller is responsible for unreffing.
	// return transfer: full, nullable: true
	@(link_name = "gst_element_factory_find")
	element_factory_find :: proc(name: cstring) -> ^ElementFactory ---
	// Filter out all the elementfactories in @list that can handle @caps in
	// the given direction.
	//
	// If @subsetonly is %TRUE, then only the elements whose pads templates
	// are a complete superset of @caps will be returned. Else any element
	// whose pad templates caps can intersect with @caps will be returned.
	// return transfer: full, nullable: false
	@(link_name = "gst_element_factory_list_filter")
	element_factory_list_filter :: proc(list: ^glib.List, caps: ^Caps, direction: PadDirection, subsetonly: b32) -> ^glib.List ---
	// Get a list of factories that match the given @type. Only elements
	// with a rank greater or equal to @minrank will be returned.
	// The list of factories is returned by decreasing rank.
	// return transfer: full, nullable: false
	@(link_name = "gst_element_factory_list_get_elements")
	element_factory_list_get_elements :: proc(type_: ElementFactoryListType, minrank: Rank) -> ^glib.List ---
	// Create a new element of the type defined by the given element factory.
	// If name is %NULL, then the element will receive a guaranteed unique name,
	// consisting of the element factory name and a number.
	// If name is given, it will be given the name supplied.
	// return transfer: none, nullable: true
	@(link_name = "gst_element_factory_make")
	element_factory_make :: proc(factoryname: cstring, name: cstring) -> ^Element ---
	// Create a new element of the type defined by the given elementfactory.
	// The supplied list of properties, will be passed at object construction.
	// return transfer: none, nullable: true
	@(link_name = "gst_element_factory_make_with_properties")
	element_factory_make_with_properties_c :: proc(factoryname: cstring, n: c.uint, names: [^]cstring, values: [^]gobject.Value) -> ^Element ---
	@(link_name = "gst_flagset_get_type")
	flagset_get_type :: proc() -> c.size_t ---
	// Create a new sub-class of #GST_TYPE_FLAG_SET
	// which will pretty-print the human-readable flags
	// when serializing, for easier debugging.
	@(link_name = "gst_flagset_register")
	flagset_register :: proc(flags_type: c.size_t) -> c.size_t ---
	@(link_name = "gst_fraction_get_type")
	fraction_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_fraction_range_get_type")
	fraction_range_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_ghost_pad_get_type")
	ghost_pad_get_type :: proc() -> c.size_t ---
	// Create a new ghostpad with @target as the target. The direction will be taken
	// from the target pad. @target must be unlinked.
	//
	// Will ref the target.
	// return transfer: none, nullable: true
	@(link_name = "gst_ghost_pad_new")
	ghost_pad_new :: proc(name: cstring, target: ^Pad) -> ^GhostPad ---
	// Create a new ghostpad with @target as the target. The direction will be taken
	// from the target pad. The template used on the ghostpad will be @template.
	//
	// Will ref the target.
	// return transfer: none, nullable: true
	@(link_name = "gst_ghost_pad_new_from_template")
	ghost_pad_new_from_template :: proc(name: cstring, target: ^Pad, templ: ^PadTemplate) -> ^GhostPad ---
	// Create a new ghostpad without a target with the given direction.
	// A target can be set on the ghostpad later with the
	// gst_ghost_pad_set_target() function.
	//
	// The created ghostpad will not have a padtemplate.
	// return transfer: none, nullable: true
	@(link_name = "gst_ghost_pad_new_no_target")
	ghost_pad_new_no_target :: proc(name: cstring, dir: PadDirection) -> ^GhostPad ---
	// Create a new ghostpad based on @templ, without setting a target. The
	// direction will be taken from the @templ.
	// return transfer: none, nullable: true
	@(link_name = "gst_ghost_pad_new_no_target_from_template")
	ghost_pad_new_no_target_from_template :: proc(name: cstring, templ: ^PadTemplate) -> ^GhostPad ---
	// Finish initialization of a newly allocated ghost pad.
	//
	// This function is most useful in language bindings and when subclassing
	// #GstGhostPad; plugin and application developers normally will not call this
	// function. Call this function directly after a call to g_object_new
	// (GST_TYPE_GHOST_PAD, "direction", @dir, ..., NULL).
	@(link_name = "gst_ghost_pad_construct")
	ghost_pad_construct :: proc(gpad: ^GhostPad) -> b32 ---
	// Get the target pad of @gpad. Unref target pad after usage.
	// return transfer: full, nullable: true
	@(link_name = "gst_ghost_pad_get_target")
	ghost_pad_get_target :: proc(gpad: ^GhostPad) -> ^Pad ---
	// Set the new target of the ghostpad @gpad. Any existing target
	// is unlinked and links to the new target are established. if @newtarget is
	// %NULL the target will be cleared.
	@(link_name = "gst_ghost_pad_set_target")
	ghost_pad_set_target :: proc(gpad: ^GhostPad, newtarget: ^Pad) -> b32 ---
	// Invoke the default activate mode function of a ghost pad.
	@(link_name = "gst_ghost_pad_activate_mode_default")
	ghost_pad_activate_mode_default :: proc(pad: ^Pad, parent: ^Object, mode: PadMode, active: b32) -> b32 ---
	// Invoke the default activate mode function of a proxy pad that is
	// owned by a ghost pad.
	@(link_name = "gst_ghost_pad_internal_activate_mode_default")
	ghost_pad_internal_activate_mode_default :: proc(pad: ^Pad, parent: ^Object, mode: PadMode, active: b32) -> b32 ---
	@(link_name = "gst_int64_range_get_type")
	int64_range_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_int_range_get_type")
	int_range_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_meta_factory_get_type")
	meta_factory_get_type :: proc() -> c.size_t ---
	// Loads a previously registered #GstMetaInfo from the registry.
	@(link_name = "gst_meta_factory_load")
	meta_factory_load :: proc(factoryname: cstring) -> ^MetaInfo ---
	// Registers a new #GstMetaInfo in the registry
	@(link_name = "gst_meta_factory_register")
	meta_factory_register :: proc(plugin: ^Plugin, meta_info: ^MetaInfo) -> b32 ---
	@(link_name = "gst_object_get_type")
	object_get_type :: proc() -> c.size_t ---
	// Attach the #GstControlBinding to the object. If there already was a
	// #GstControlBinding for this property it will be replaced.
	//
	// The object's reference count will be incremented, and any floating
	// reference will be removed (see gst_object_ref_sink())
	@(link_name = "gst_object_add_control_binding")
	object_add_control_binding :: proc(object: ^Object, binding: ^ControlBinding) -> b32 ---
	// Equivalent to gst_element_call_async() but this API allows @func to be called
	// with #GstObject. See also gst_element_call_async()
	@(link_name = "gst_object_call_async")
	object_call_async :: proc(object: ^Object, func: ObjectCallAsyncFunc, user_data: rawptr) ---
	// A default error function that uses g_printerr() to display the error message
	// and the optional debug string..
	//
	// The default handler will simply print the error string using g_print.
	@(link_name = "gst_object_default_error")
	object_default_error :: proc(source: ^Object, error_: ^glib.Error, debug: cstring) ---
	// Gets the corresponding #GstControlBinding for the property. This should be
	// unreferenced again after use.
	// return transfer: full, nullable: true
	@(link_name = "gst_object_get_control_binding")
	object_get_control_binding :: proc(object: ^Object, property_name: cstring) -> ^ControlBinding ---
	// Obtain the control-rate for this @object. Audio processing #GstElement
	// objects will use this rate to sub-divide their processing loop and call
	// gst_object_sync_values() in between. The length of the processing segment
	// should be up to @control-rate nanoseconds.
	//
	// If the @object is not under property control, this will return
	// %GST_CLOCK_TIME_NONE. This allows the element to avoid the sub-dividing.
	//
	// The control-rate is not expected to change if the element is in
	// %GST_STATE_PAUSED or %GST_STATE_PLAYING.
	@(link_name = "gst_object_get_control_rate")
	object_get_control_rate :: proc(object: ^Object) -> ClockTime ---
	// Gets a number of #GValues for the given controlled property starting at the
	// requested time. The array @values need to hold enough space for @n_values of
	// #GValue.
	//
	// This function is useful if one wants to e.g. draw a graph of the control
	// curve or apply a control curve sample by sample.
	@(link_name = "gst_object_get_g_value_array")
	object_get_g_value_array_c :: proc(object: ^Object, property_name: cstring, timestamp: ClockTime, interval: ClockTime, n_values: c.uint, values: [^]gobject.Value) -> b32 ---
	// Returns a copy of the name of @object.
	// Caller should g_free() the return value after usage.
	// For a nameless object, this returns %NULL, which you can safely g_free()
	// as well.
	//
	// Free-function: g_free
	// return transfer: full, nullable: true
	@(link_name = "gst_object_get_name")
	object_get_name :: proc(object: ^Object) -> cstring ---
	// Returns the parent of @object. This function increases the refcount
	// of the parent object so you should gst_object_unref() it after usage.
	// return transfer: full, nullable: true
	@(link_name = "gst_object_get_parent")
	object_get_parent :: proc(object: ^Object) -> ^Object ---
	// Generates a string describing the path of @object in
	// the object hierarchy. Only useful (or used) for debugging.
	//
	// Free-function: g_free
	// return transfer: full, nullable: false
	@(link_name = "gst_object_get_path_string")
	object_get_path_string :: proc(object: ^Object) -> cstring ---
	// Returns the toplevel parent of @object. This function increases the refcount
	// of the toplevel object so you should gst_object_unref() it after usage.
	// return transfer: full, nullable: false
	@(link_name = "gst_object_get_toplevel")
	object_get_toplevel :: proc(object: ^Object) -> ^Object ---
	// Gets the value for the given controlled property at the requested time.
	// return transfer: full, nullable: true
	@(link_name = "gst_object_get_value")
	object_get_value :: proc(object: ^Object, property_name: cstring, timestamp: ClockTime) -> ^gobject.Value ---
	// Check if the @object has active controlled properties.
	@(link_name = "gst_object_has_active_control_bindings")
	object_has_active_control_bindings :: proc(object: ^Object) -> b32 ---
	// Check if @object has an ancestor @ancestor somewhere up in
	// the hierarchy. One can e.g. check if a #GstElement is inside a #GstPipeline.
	@(link_name = "gst_object_has_ancestor")
	object_has_ancestor :: proc(object: ^Object, ancestor: ^Object) -> b32 ---
	// Check if @object has an ancestor @ancestor somewhere up in
	// the hierarchy. One can e.g. check if a #GstElement is inside a #GstPipeline.
	@(link_name = "gst_object_has_as_ancestor")
	object_has_as_ancestor :: proc(object: ^Object, ancestor: ^Object) -> b32 ---
	// Check if @parent is the parent of @object.
	// E.g. a #GstElement can check if it owns a given #GstPad.
	@(link_name = "gst_object_has_as_parent")
	object_has_as_parent :: proc(object: ^Object, parent: ^Object) -> b32 ---
	// Increments the reference count on @object. This function
	// does not take the lock on @object because it relies on
	// atomic refcounting.
	//
	// This object returns the input parameter to ease writing
	// constructs like :
	//  result = gst_object_ref (object->parent);
	// return transfer: full, nullable: false
	@(link_name = "gst_object_ref")
	object_ref :: proc(object: ^Object) -> ^Object ---
	// Removes the corresponding #GstControlBinding. If it was the
	// last ref of the binding, it will be disposed.
	@(link_name = "gst_object_remove_control_binding")
	object_remove_control_binding :: proc(object: ^Object, binding: ^ControlBinding) -> b32 ---
	// This function is used to disable the control bindings on a property for
	// some time, i.e. gst_object_sync_values() will do nothing for the
	// property.
	@(link_name = "gst_object_set_control_binding_disabled")
	object_set_control_binding_disabled :: proc(object: ^Object, property_name: cstring, disabled: b32) ---
	// This function is used to disable all controlled properties of the @object for
	// some time, i.e. gst_object_sync_values() will do nothing.
	@(link_name = "gst_object_set_control_bindings_disabled")
	object_set_control_bindings_disabled :: proc(object: ^Object, disabled: b32) ---
	// Change the control-rate for this @object. Audio processing #GstElement
	// objects will use this rate to sub-divide their processing loop and call
	// gst_object_sync_values() in between. The length of the processing segment
	// should be up to @control-rate nanoseconds.
	//
	// The control-rate should not change if the element is in %GST_STATE_PAUSED or
	// %GST_STATE_PLAYING.
	@(link_name = "gst_object_set_control_rate")
	object_set_control_rate :: proc(object: ^Object, control_rate: ClockTime) ---
	// Sets the name of @object, or gives @object a guaranteed unique
	// name (if @name is %NULL).
	// This function makes a copy of the provided name, so the caller
	// retains ownership of the name it sent.
	@(link_name = "gst_object_set_name")
	object_set_name :: proc(object: ^Object, name: cstring) -> b32 ---
	// Sets the parent of @object to @parent. The object's reference count will
	// be incremented, and any floating reference will be removed (see gst_object_ref_sink()).
	@(link_name = "gst_object_set_parent")
	object_set_parent :: proc(object: ^Object, parent: ^Object) -> b32 ---
	// Returns a suggestion for timestamps where buffers should be split
	// to get best controller results.
	@(link_name = "gst_object_suggest_next_sync")
	object_suggest_next_sync :: proc(object: ^Object) -> ClockTime ---
	// Sets the properties of the object, according to the #GstControlSources that
	// (maybe) handle them and for the given timestamp.
	//
	// If this function fails, it is most likely the application developers fault.
	// Most probably the control sources are not setup correctly.
	@(link_name = "gst_object_sync_values")
	object_sync_values :: proc(object: ^Object, timestamp: ClockTime) -> b32 ---
	// Clear the parent of @object, removing the associated reference.
	// This function decreases the refcount of @object.
	//
	// MT safe. Grabs and releases @object's lock.
	@(link_name = "gst_object_unparent")
	object_unparent :: proc(object: ^Object) ---
	// Decrements the reference count on @object.  If reference count hits
	// zero, destroy @object. This function does not take the lock
	// on @object as it relies on atomic refcounting.
	//
	// The unref method should never be called with the LOCK held since
	// this might deadlock the dispose function.
	@(link_name = "gst_object_unref")
	object_unref :: proc(object: ^Object) ---
	// Checks to see if there is any object named @name in @list. This function
	// does not do any locking of any kind. You might want to protect the
	// provided list with the lock of the owner of the list. This function
	// will lock each #GstObject in the list to compare the name, so be
	// careful when passing a list with a locked object.
	@(link_name = "gst_object_check_uniqueness")
	object_check_uniqueness :: proc(list: ^glib.List, name: cstring) -> b32 ---
	// A default deep_notify signal callback for an object. The user data
	// should contain a pointer to an array of strings that should be excluded
	// from the notify. The default handler will print the new value of the property
	// using g_print.
	//
	// MT safe. This function grabs and releases @object's LOCK for getting its
	//          path string.
	@(link_name = "gst_object_default_deep_notify")
	object_default_deep_notify_c :: proc(object: ^gobject.Object, orig: ^Object, pspec: ^gobject.ParamSpec, excluded_props: [^]cstring) ---
	// Atomically modifies a pointer to point to a new object.
	// The reference count of @oldobj is decreased and the reference count of
	// @newobj is increased.
	//
	// Either @newobj and the value pointed to by @oldobj may be %NULL.
	@(link_name = "gst_object_replace")
	object_replace :: proc(oldobj: ^^Object, newobj: ^Object) -> b32 ---
	@(link_name = "gst_pad_get_type")
	pad_get_type :: proc() -> c.size_t ---
	// Creates a new pad with the given name in the given direction.
	// If name is %NULL, a guaranteed unique name (across all pads)
	// will be assigned.
	// This function makes a copy of the name so you can safely free the name.
	@(link_name = "gst_pad_new")
	pad_new :: proc(name: cstring, direction: PadDirection) -> ^Pad ---
	// Creates a new pad with the given name from the given static template.
	// If name is %NULL, a guaranteed unique name (across all pads)
	// will be assigned.
	// This function makes a copy of the name so you can safely free the name.
	@(link_name = "gst_pad_new_from_static_template")
	pad_new_from_static_template :: proc(templ: ^StaticPadTemplate, name: cstring) -> ^Pad ---
	// Creates a new pad with the given name from the given template.
	// If name is %NULL, a guaranteed unique name (across all pads)
	// will be assigned.
	// This function makes a copy of the name so you can safely free the name.
	@(link_name = "gst_pad_new_from_template")
	pad_new_from_template :: proc(templ: ^PadTemplate, name: cstring) -> ^Pad ---
	// Activates or deactivates the given pad in @mode via dispatching to the
	// pad's activatemodefunc. For use from within pad activation functions only.
	//
	// If you don't know what this is, you probably don't want to call it.
	@(link_name = "gst_pad_activate_mode")
	pad_activate_mode :: proc(pad: ^Pad, mode: PadMode, active: b32) -> b32 ---
	// Be notified of different states of pads. The provided callback is called for
	// every state that matches @mask.
	//
	// Probes are called in groups: First GST_PAD_PROBE_TYPE_BLOCK probes are
	// called, then others, then finally GST_PAD_PROBE_TYPE_IDLE. The only
	// exception here are GST_PAD_PROBE_TYPE_IDLE probes that are called
	// immediately if the pad is already idle while calling gst_pad_add_probe().
	// In each of the groups, probes are called in the order in which they were
	// added.
	@(link_name = "gst_pad_add_probe")
	pad_add_probe :: proc(pad: ^Pad, mask: PadProbeType, callback: PadProbeCallback, user_data: rawptr, destroy_data: glib.DestroyNotify) -> c.ulong ---
	// Checks if the source pad and the sink pad are compatible so they can be
	// linked.
	@(link_name = "gst_pad_can_link")
	pad_can_link :: proc(srcpad: ^Pad, sinkpad: ^Pad) -> b32 ---
	// Chain a buffer to @pad.
	//
	// The function returns #GST_FLOW_FLUSHING if the pad was flushing.
	//
	// If the buffer type is not acceptable for @pad (as negotiated with a
	// preceding GST_EVENT_CAPS event), this function returns
	// #GST_FLOW_NOT_NEGOTIATED.
	//
	// The function proceeds calling the chain function installed on @pad (see
	// gst_pad_set_chain_function()) and the return value of that function is
	// returned to the caller. #GST_FLOW_NOT_SUPPORTED is returned if @pad has no
	// chain function.
	//
	// In all cases, success or failure, the caller loses its reference to @buffer
	// after calling this function.
	@(link_name = "gst_pad_chain")
	pad_chain :: proc(pad: ^Pad, buffer: ^Buffer) -> FlowReturn ---
	// Chain a bufferlist to @pad.
	//
	// The function returns #GST_FLOW_FLUSHING if the pad was flushing.
	//
	// If @pad was not negotiated properly with a CAPS event, this function
	// returns #GST_FLOW_NOT_NEGOTIATED.
	//
	// The function proceeds calling the chainlist function installed on @pad (see
	// gst_pad_set_chain_list_function()) and the return value of that function is
	// returned to the caller. #GST_FLOW_NOT_SUPPORTED is returned if @pad has no
	// chainlist function.
	//
	// In all cases, success or failure, the caller loses its reference to @list
	// after calling this function.
	//
	// MT safe.
	@(link_name = "gst_pad_chain_list")
	pad_chain_list :: proc(pad: ^Pad, list: ^BufferList) -> FlowReturn ---
	// Check and clear the #GST_PAD_FLAG_NEED_RECONFIGURE flag on @pad and return %TRUE
	// if the flag was set.
	@(link_name = "gst_pad_check_reconfigure")
	pad_check_reconfigure :: proc(pad: ^Pad) -> b32 ---
	// Creates a stream-id for the source #GstPad @pad by combining the
	// upstream information with the optional @stream_id of the stream
	// of @pad. @pad must have a parent #GstElement and which must have zero
	// or one sinkpad. @stream_id can only be %NULL if the parent element
	// of @pad has only a single source pad.
	//
	// This function generates an unique stream-id by getting the upstream
	// stream-start event stream ID and appending @stream_id to it. If the
	// element has no sinkpad it will generate an upstream stream-id by
	// doing an URI query on the element and in the worst case just uses
	// a random number. Source elements that don't implement the URI
	// handler interface should ideally generate a unique, deterministic
	// stream-id manually instead.
	//
	// Since stream IDs are sorted alphabetically, any numbers in the
	// stream ID should be printed with a fixed number of characters,
	// preceded by 0's, such as by using the format \%03u instead of \%u.
	// return transfer: full, nullable: false
	@(link_name = "gst_pad_create_stream_id")
	pad_create_stream_id :: proc(pad: ^Pad, parent: ^Element, stream_id: cstring) -> cstring ---
	// Invokes the default event handler for the given pad.
	//
	// The EOS event will pause the task associated with @pad before it is forwarded
	// to all internally linked pads,
	//
	// The event is sent to all pads internally linked to @pad. This function
	// takes ownership of @event.
	@(link_name = "gst_pad_event_default")
	pad_event_default :: proc(pad: ^Pad, parent: ^Object, event: ^Event) -> b32 ---
	// Calls @forward for all internally linked pads of @pad. This function deals with
	// dynamically changing internal pads and will make sure that the @forward
	// function is only called once for each pad.
	//
	// When @forward returns %TRUE, no further pads will be processed.
	@(link_name = "gst_pad_forward")
	pad_forward :: proc(pad: ^Pad, forward: PadForwardFunction, user_data: rawptr) -> b32 ---
	// Gets the capabilities of the allowed media types that can flow through
	// @pad and its peer.
	//
	// The allowed capabilities is calculated as the intersection of the results of
	// calling gst_pad_query_caps() on @pad and its peer. The caller owns a reference
	// on the resulting caps.
	// return transfer: full, nullable: true
	@(link_name = "gst_pad_get_allowed_caps")
	pad_get_allowed_caps :: proc(pad: ^Pad) -> ^Caps ---
	// Gets the capabilities currently configured on @pad with the last
	// #GST_EVENT_CAPS event.
	// return transfer: full, nullable: true
	@(link_name = "gst_pad_get_current_caps")
	pad_get_current_caps :: proc(pad: ^Pad) -> ^Caps ---
	// Gets the direction of the pad. The direction of the pad is
	// decided at construction time so this function does not take
	// the LOCK.
	@(link_name = "gst_pad_get_direction")
	pad_get_direction :: proc(pad: ^Pad) -> PadDirection ---
	// Gets the private data of a pad.
	// No locking is performed in this function.
	// return transfer: none, nullable: true
	@(link_name = "gst_pad_get_element_private")
	pad_get_element_private :: proc(pad: ^Pad) -> rawptr ---
	// Gets the #GstFlowReturn return from the last data passed by this pad.
	@(link_name = "gst_pad_get_last_flow_return")
	pad_get_last_flow_return :: proc(pad: ^Pad) -> FlowReturn ---
	// Get the offset applied to the running time of @pad. @pad has to be a source
	// pad.
	@(link_name = "gst_pad_get_offset")
	pad_get_offset :: proc(pad: ^Pad) -> i64 ---
	// Gets the template for @pad.
	// return transfer: full, nullable: true
	@(link_name = "gst_pad_get_pad_template")
	pad_get_pad_template :: proc(pad: ^Pad) -> ^PadTemplate ---
	// Gets the capabilities for @pad's template.
	// return transfer: full, nullable: false
	@(link_name = "gst_pad_get_pad_template_caps")
	pad_get_pad_template_caps :: proc(pad: ^Pad) -> ^Caps ---
	// Gets the parent of @pad, cast to a #GstElement. If a @pad has no parent or
	// its parent is not an element, return %NULL.
	// return transfer: full, nullable: true
	@(link_name = "gst_pad_get_parent_element")
	pad_get_parent_element :: proc(pad: ^Pad) -> ^Element ---
	// Gets the peer of @pad. This function refs the peer pad so
	// you need to unref it after use.
	// return transfer: full, nullable: true
	@(link_name = "gst_pad_get_peer")
	pad_get_peer :: proc(pad: ^Pad) -> ^Pad ---
	// When @pad is flushing this function returns #GST_FLOW_FLUSHING
	// immediately and @buffer is %NULL.
	//
	// Calls the getrange function of @pad, see #GstPadGetRangeFunction for a
	// description of a getrange function. If @pad has no getrange function
	// installed (see gst_pad_set_getrange_function()) this function returns
	// #GST_FLOW_NOT_SUPPORTED.
	//
	// If @buffer points to a variable holding %NULL, a valid new #GstBuffer will be
	// placed in @buffer when this function returns #GST_FLOW_OK. The new buffer
	// must be freed with gst_buffer_unref() after usage.
	//
	// When @buffer points to a variable that points to a valid #GstBuffer, the
	// buffer will be filled with the result data when this function returns
	// #GST_FLOW_OK. If the provided buffer is larger than @size, only
	// @size bytes will be filled in the result buffer and its size will be updated
	// accordingly.
	//
	// Note that less than @size bytes can be returned in @buffer when, for example,
	// an EOS condition is near or when @buffer is not large enough to hold @size
	// bytes. The caller should check the result buffer size to get the result size.
	//
	// When this function returns any other result value than #GST_FLOW_OK, @buffer
	// will be unchanged.
	//
	// This is a lowlevel function. Usually gst_pad_pull_range() is used.
	@(link_name = "gst_pad_get_range")
	pad_get_range_c :: proc(pad: ^Pad, offset: u64, size: c.uint, buffer: ^^Buffer) -> FlowReturn ---
	// If there is a single internal link of the given pad, this function will
	// return it. Otherwise, it will return NULL.
	// return transfer: full, nullable: true
	@(link_name = "gst_pad_get_single_internal_link")
	pad_get_single_internal_link :: proc(pad: ^Pad) -> ^Pad ---
	// Returns a new reference of the sticky event of type @event_type
	// from the event.
	// return transfer: full, nullable: true
	@(link_name = "gst_pad_get_sticky_event")
	pad_get_sticky_event :: proc(pad: ^Pad, event_type: EventType, idx: c.uint) -> ^Event ---
	// Returns the current #GstStream for the @pad, or %NULL if none has been
	// set yet, i.e. the pad has not received a stream-start event yet.
	//
	// This is a convenience wrapper around gst_pad_get_sticky_event() and
	// gst_event_parse_stream().
	// return transfer: full, nullable: true
	@(link_name = "gst_pad_get_stream")
	pad_get_stream :: proc(pad: ^Pad) -> ^Stream ---
	// Returns the current stream-id for the @pad, or %NULL if none has been
	// set yet, i.e. the pad has not received a stream-start event yet.
	//
	// This is a convenience wrapper around gst_pad_get_sticky_event() and
	// gst_event_parse_stream_start().
	//
	// The returned stream-id string should be treated as an opaque string, its
	// contents should not be interpreted.
	// return transfer: full, nullable: true
	@(link_name = "gst_pad_get_stream_id")
	pad_get_stream_id :: proc(pad: ^Pad) -> cstring ---
	// Get @pad task state. If no task is currently
	// set, #GST_TASK_STOPPED is returned.
	@(link_name = "gst_pad_get_task_state")
	pad_get_task_state :: proc(pad: ^Pad) -> TaskState ---
	// Check if @pad has caps set on it with a #GST_EVENT_CAPS event.
	@(link_name = "gst_pad_has_current_caps")
	pad_has_current_caps :: proc(pad: ^Pad) -> b32 ---
	// Query if a pad is active
	@(link_name = "gst_pad_is_active")
	pad_is_active :: proc(pad: ^Pad) -> b32 ---
	// Checks if the pad is blocked or not. This function returns the
	// last requested state of the pad. It is not certain that the pad
	// is actually blocking at this point (see gst_pad_is_blocking()).
	@(link_name = "gst_pad_is_blocked")
	pad_is_blocked :: proc(pad: ^Pad) -> b32 ---
	// Checks if the pad is blocking or not. This is a guaranteed state
	// of whether the pad is actually blocking on a #GstBuffer or a #GstEvent.
	@(link_name = "gst_pad_is_blocking")
	pad_is_blocking :: proc(pad: ^Pad) -> b32 ---
	// Checks if a @pad is linked to another pad or not.
	@(link_name = "gst_pad_is_linked")
	pad_is_linked :: proc(pad: ^Pad) -> b32 ---
	// Gets an iterator for the pads to which the given pad is linked to inside
	// of the parent element.
	//
	// Each #GstPad element yielded by the iterator will have its refcount increased,
	// so unref after use.
	//
	// Free-function: gst_iterator_free
	// return transfer: full, nullable: true
	@(link_name = "gst_pad_iterate_internal_links")
	pad_iterate_internal_links :: proc(pad: ^Pad) -> ^Iterator ---
	// Iterate the list of pads to which the given pad is linked to inside of
	// the parent element.
	// This is the default handler, and thus returns an iterator of all of the
	// pads inside the parent element with opposite direction.
	//
	// The caller must free this iterator after use with gst_iterator_free().
	// return transfer: full, nullable: true
	@(link_name = "gst_pad_iterate_internal_links_default")
	pad_iterate_internal_links_default :: proc(pad: ^Pad, parent: ^Object) -> ^Iterator ---
	// Links the source pad and the sink pad.
	@(link_name = "gst_pad_link")
	pad_link :: proc(srcpad: ^Pad, sinkpad: ^Pad) -> PadLinkReturn ---
	// Links the source pad and the sink pad.
	//
	// This variant of #gst_pad_link provides a more granular control on the
	// checks being done when linking. While providing some considerable speedups
	// the caller of this method must be aware that wrong usage of those flags
	// can cause severe issues. Refer to the documentation of #GstPadLinkCheck
	// for more information.
	//
	// MT Safe.
	@(link_name = "gst_pad_link_full")
	pad_link_full :: proc(srcpad: ^Pad, sinkpad: ^Pad, flags: PadLinkCheck) -> PadLinkReturn ---
	// Links @src to @sink, creating any #GstGhostPad's in between as necessary.
	//
	// This is a convenience function to save having to create and add intermediate
	// #GstGhostPad's as required for linking across #GstBin boundaries.
	//
	// If @src or @sink pads don't have parent elements or do not share a common
	// ancestor, the link will fail.
	@(link_name = "gst_pad_link_maybe_ghosting")
	pad_link_maybe_ghosting :: proc(src: ^Pad, sink: ^Pad) -> b32 ---
	// Links @src to @sink, creating any #GstGhostPad's in between as necessary.
	//
	// This is a convenience function to save having to create and add intermediate
	// #GstGhostPad's as required for linking across #GstBin boundaries.
	//
	// If @src or @sink pads don't have parent elements or do not share a common
	// ancestor, the link will fail.
	//
	// Calling gst_pad_link_maybe_ghosting_full() with
	// @flags == %GST_PAD_LINK_CHECK_DEFAULT is the recommended way of linking
	// pads with safety checks applied.
	@(link_name = "gst_pad_link_maybe_ghosting_full")
	pad_link_maybe_ghosting_full :: proc(src: ^Pad, sink: ^Pad, flags: PadLinkCheck) -> b32 ---
	// Mark a pad for needing reconfiguration. The next call to
	// gst_pad_check_reconfigure() will return %TRUE after this call.
	@(link_name = "gst_pad_mark_reconfigure")
	pad_mark_reconfigure :: proc(pad: ^Pad) ---
	// Check the #GST_PAD_FLAG_NEED_RECONFIGURE flag on @pad and return %TRUE
	// if the flag was set.
	@(link_name = "gst_pad_needs_reconfigure")
	pad_needs_reconfigure :: proc(pad: ^Pad) -> b32 ---
	// Pause the task of @pad. This function will also wait until the
	// function executed by the task is finished if this function is not
	// called from the task function.
	@(link_name = "gst_pad_pause_task")
	pad_pause_task :: proc(pad: ^Pad) -> b32 ---
	// Performs gst_pad_query() on the peer of @pad.
	//
	// The caller is responsible for both the allocation and deallocation of
	// the query structure.
	@(link_name = "gst_pad_peer_query")
	pad_peer_query :: proc(pad: ^Pad, query: ^Query) -> b32 ---
	// Check if the peer of @pad accepts @caps. If @pad has no peer, this function
	// returns %TRUE.
	@(link_name = "gst_pad_peer_query_accept_caps")
	pad_peer_query_accept_caps :: proc(pad: ^Pad, caps: ^Caps) -> b32 ---
	// Gets the capabilities of the peer connected to this pad. Similar to
	// gst_pad_query_caps().
	//
	// When called on srcpads @filter contains the caps that
	// upstream could produce in the order preferred by upstream. When
	// called on sinkpads @filter contains the caps accepted by
	// downstream in the preferred order. @filter might be %NULL but
	// if it is not %NULL the returned caps will be a subset of @filter.
	// return transfer: full, nullable: false
	@(link_name = "gst_pad_peer_query_caps")
	pad_peer_query_caps :: proc(pad: ^Pad, filter: ^Caps) -> ^Caps ---
	// Queries the peer pad of a given sink pad to convert @src_val in @src_format
	// to @dest_format.
	@(link_name = "gst_pad_peer_query_convert")
	pad_peer_query_convert_c :: proc(pad: ^Pad, src_format: Format, src_val: i64, dest_format: Format, dest_val: ^i64) -> b32 ---
	// Queries the peer pad of a given sink pad for the total stream duration.
	@(link_name = "gst_pad_peer_query_duration")
	pad_peer_query_duration_c :: proc(pad: ^Pad, format: Format, duration: ^i64) -> b32 ---
	// Queries the peer of a given sink pad for the stream position.
	@(link_name = "gst_pad_peer_query_position")
	pad_peer_query_position_c :: proc(pad: ^Pad, format: Format, cur: ^i64) -> b32 ---
	// Checks if all internally linked pads of @pad accepts the caps in @query and
	// returns the intersection of the results.
	//
	// This function is useful as a default accept caps query function for an element
	// that can handle any stream format, but requires caps that are acceptable for
	// all opposite pads.
	@(link_name = "gst_pad_proxy_query_accept_caps")
	pad_proxy_query_accept_caps :: proc(pad: ^Pad, query: ^Query) -> b32 ---
	// Calls gst_pad_query_caps() for all internally linked pads of @pad and returns
	// the intersection of the results.
	//
	// This function is useful as a default caps query function for an element
	// that can handle any stream format, but requires all its pads to have
	// the same caps.  Two such elements are tee and adder.
	@(link_name = "gst_pad_proxy_query_caps")
	pad_proxy_query_caps :: proc(pad: ^Pad, query: ^Query) -> b32 ---
	// Pulls a @buffer from the peer pad or fills up a provided buffer.
	//
	// This function will first trigger the pad block signal if it was
	// installed.
	//
	// When @pad is not linked #GST_FLOW_NOT_LINKED is returned else this
	// function returns the result of gst_pad_get_range() on the peer pad.
	// See gst_pad_get_range() for a list of return values and for the
	// semantics of the arguments of this function.
	//
	// If @buffer points to a variable holding %NULL, a valid new #GstBuffer will be
	// placed in @buffer when this function returns #GST_FLOW_OK. The new buffer
	// must be freed with gst_buffer_unref() after usage. When this function
	// returns any other result value, @buffer will still point to %NULL.
	//
	// When @buffer points to a variable that points to a valid #GstBuffer, the
	// buffer will be filled with the result data when this function returns
	// #GST_FLOW_OK. When this function returns any other result value,
	// @buffer will be unchanged. If the provided buffer is larger than @size, only
	// @size bytes will be filled in the result buffer and its size will be updated
	// accordingly.
	//
	// Note that less than @size bytes can be returned in @buffer when, for example,
	// an EOS condition is near or when @buffer is not large enough to hold @size
	// bytes. The caller should check the result buffer size to get the result size.
	@(link_name = "gst_pad_pull_range")
	pad_pull_range_c :: proc(pad: ^Pad, offset: u64, size: c.uint, buffer: ^^Buffer) -> FlowReturn ---
	// Pushes a buffer to the peer of @pad.
	//
	// This function will call installed block probes before triggering any
	// installed data probes.
	//
	// The function proceeds calling gst_pad_chain() on the peer pad and returns
	// the value from that function. If @pad has no peer, #GST_FLOW_NOT_LINKED will
	// be returned.
	//
	// In all cases, success or failure, the caller loses its reference to @buffer
	// after calling this function.
	@(link_name = "gst_pad_push")
	pad_push :: proc(pad: ^Pad, buffer: ^Buffer) -> FlowReturn ---
	// Sends the event to the peer of the given pad. This function is
	// mainly used by elements to send events to their peer
	// elements.
	//
	// This function takes ownership of the provided event so you should
	// gst_event_ref() it if you want to reuse the event after this call.
	@(link_name = "gst_pad_push_event")
	pad_push_event :: proc(pad: ^Pad, event: ^Event) -> b32 ---
	// Pushes a buffer list to the peer of @pad.
	//
	// This function will call installed block probes before triggering any
	// installed data probes.
	//
	// The function proceeds calling the chain function on the peer pad and returns
	// the value from that function. If @pad has no peer, #GST_FLOW_NOT_LINKED will
	// be returned. If the peer pad does not have any installed chainlist function
	// every group buffer of the list will be merged into a normal #GstBuffer and
	// chained via gst_pad_chain().
	//
	// In all cases, success or failure, the caller loses its reference to @list
	// after calling this function.
	@(link_name = "gst_pad_push_list")
	pad_push_list :: proc(pad: ^Pad, list: ^BufferList) -> FlowReturn ---
	// Dispatches a query to a pad. The query should have been allocated by the
	// caller via one of the type-specific allocation functions. The element that
	// the pad belongs to is responsible for filling the query with an appropriate
	// response, which should then be parsed with a type-specific query parsing
	// function.
	//
	// Again, the caller is responsible for both the allocation and deallocation of
	// the query structure.
	//
	// Please also note that some queries might need a running pipeline to work.
	@(link_name = "gst_pad_query")
	pad_query :: proc(pad: ^Pad, query: ^Query) -> b32 ---
	// Check if the given pad accepts the caps.
	@(link_name = "gst_pad_query_accept_caps")
	pad_query_accept_caps :: proc(pad: ^Pad, caps: ^Caps) -> b32 ---
	// Gets the capabilities this pad can produce or consume.
	// Note that this method doesn't necessarily return the caps set by sending a
	// gst_event_new_caps() - use gst_pad_get_current_caps() for that instead.
	// gst_pad_query_caps returns all possible caps a pad can operate with, using
	// the pad's CAPS query function, If the query fails, this function will return
	// @filter, if not %NULL, otherwise ANY.
	//
	// When called on sinkpads @filter contains the caps that
	// upstream could produce in the order preferred by upstream. When
	// called on srcpads @filter contains the caps accepted by
	// downstream in the preferred order. @filter might be %NULL but
	// if it is not %NULL the returned caps will be a subset of @filter.
	//
	// Note that this function does not return writable #GstCaps, use
	// gst_caps_make_writable() before modifying the caps.
	// return transfer: full, nullable: false
	@(link_name = "gst_pad_query_caps")
	pad_query_caps :: proc(pad: ^Pad, filter: ^Caps) -> ^Caps ---
	// Queries a pad to convert @src_val in @src_format to @dest_format.
	@(link_name = "gst_pad_query_convert")
	pad_query_convert_c :: proc(pad: ^Pad, src_format: Format, src_val: i64, dest_format: Format, dest_val: ^i64) -> b32 ---
	// Invokes the default query handler for the given pad.
	// The query is sent to all pads internally linked to @pad. Note that
	// if there are many possible sink pads that are internally linked to
	// @pad, only one will be sent the query.
	// Multi-sinkpad elements should implement custom query handlers.
	@(link_name = "gst_pad_query_default")
	pad_query_default :: proc(pad: ^Pad, parent: ^Object, query: ^Query) -> b32 ---
	// Queries a pad for the total stream duration.
	@(link_name = "gst_pad_query_duration")
	pad_query_duration_c :: proc(pad: ^Pad, format: Format, duration: ^i64) -> b32 ---
	// Queries a pad for the stream position.
	@(link_name = "gst_pad_query_position")
	pad_query_position_c :: proc(pad: ^Pad, format: Format, cur: ^i64) -> b32 ---
	// Remove the probe with @id from @pad.
	//
	// MT safe.
	@(link_name = "gst_pad_remove_probe")
	pad_remove_probe :: proc(pad: ^Pad, id: c.ulong) ---
	// Sends the event to the pad. This function can be used
	// by applications to send events in the pipeline.
	//
	// If @pad is a source pad, @event should be an upstream event. If @pad is a
	// sink pad, @event should be a downstream event. For example, you would not
	// send a #GST_EVENT_EOS on a src pad; EOS events only propagate downstream.
	// Furthermore, some downstream events have to be serialized with data flow,
	// like EOS, while some can travel out-of-band, like #GST_EVENT_FLUSH_START. If
	// the event needs to be serialized with data flow, this function will take the
	// pad's stream lock while calling its event function.
	//
	// To find out whether an event type is upstream, downstream, or downstream and
	// serialized, see #GstEventTypeFlags, gst_event_type_get_flags(),
	// #GST_EVENT_IS_UPSTREAM, #GST_EVENT_IS_DOWNSTREAM, and
	// #GST_EVENT_IS_SERIALIZED. Note that in practice that an application or
	// plugin doesn't need to bother itself with this information; the core handles
	// all necessary locks and checks.
	//
	// This function takes ownership of the provided event so you should
	// gst_event_ref() it if you want to reuse the event after this call.
	@(link_name = "gst_pad_send_event")
	pad_send_event :: proc(pad: ^Pad, event: ^Event) -> b32 ---
	// Sets the given activate function for @pad. The activate function will
	// dispatch to gst_pad_activate_mode() to perform the actual activation.
	// Only makes sense to set on sink pads.
	//
	// Call this function if your sink pad can start a pull-based task.
	@(link_name = "gst_pad_set_activate_function_full")
	pad_set_activate_function_full :: proc(pad: ^Pad, activate: PadActivateFunction, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Sets the given activate_mode function for the pad. An activate_mode function
	// prepares the element for data passing.
	@(link_name = "gst_pad_set_activatemode_function_full")
	pad_set_activatemode_function_full :: proc(pad: ^Pad, activatemode: PadActivateModeFunction, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Activates or deactivates the given pad.
	// Normally called from within core state change functions.
	//
	// If @active, makes sure the pad is active. If it is already active, either in
	// push or pull mode, just return. Otherwise dispatches to the pad's activate
	// function to perform the actual activation.
	//
	// If not @active, calls gst_pad_activate_mode() with the pad's current mode
	// and a %FALSE argument.
	@(link_name = "gst_pad_set_active")
	pad_set_active :: proc(pad: ^Pad, active: b32) -> b32 ---
	// Sets the given chain function for the pad. The chain function is called to
	// process a #GstBuffer input buffer. see #GstPadChainFunction for more details.
	@(link_name = "gst_pad_set_chain_function_full")
	pad_set_chain_function_full :: proc(pad: ^Pad, chain: PadChainFunction, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Sets the given chain list function for the pad. The chainlist function is
	// called to process a #GstBufferList input buffer list. See
	// #GstPadChainListFunction for more details.
	@(link_name = "gst_pad_set_chain_list_function_full")
	pad_set_chain_list_function_full :: proc(pad: ^Pad, chainlist: PadChainListFunction, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Set the given private data gpointer on the pad.
	// This function can only be used by the element that owns the pad.
	// No locking is performed in this function.
	@(link_name = "gst_pad_set_element_private")
	pad_set_element_private :: proc(pad: ^Pad, priv: rawptr) ---
	// Sets the given event handler for the pad.
	@(link_name = "gst_pad_set_event_full_function_full")
	pad_set_event_full_function_full :: proc(pad: ^Pad, event: PadEventFullFunction, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Sets the given event handler for the pad.
	@(link_name = "gst_pad_set_event_function_full")
	pad_set_event_function_full :: proc(pad: ^Pad, event: PadEventFunction, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Sets the given getrange function for the pad. The getrange function is
	// called to produce a new #GstBuffer to start the processing pipeline. see
	// #GstPadGetRangeFunction for a description of the getrange function.
	@(link_name = "gst_pad_set_getrange_function_full")
	pad_set_getrange_function_full :: proc(pad: ^Pad, get: PadGetRangeFunction, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Sets the given internal link iterator function for the pad.
	@(link_name = "gst_pad_set_iterate_internal_links_function_full")
	pad_set_iterate_internal_links_function_full :: proc(pad: ^Pad, iterintlink: PadIterIntLinkFunction, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Sets the given link function for the pad. It will be called when
	// the pad is linked with another pad.
	//
	// The return value #GST_PAD_LINK_OK should be used when the connection can be
	// made.
	//
	// The return value #GST_PAD_LINK_REFUSED should be used when the connection
	// cannot be made for some reason.
	//
	// If @link is installed on a source pad, it should call the #GstPadLinkFunction
	// of the peer sink pad, if present.
	@(link_name = "gst_pad_set_link_function_full")
	pad_set_link_function_full :: proc(pad: ^Pad, link: PadLinkFunction, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Set the offset that will be applied to the running time of @pad. Upon next
	// buffer, every sticky events (notably segment) will be pushed again with
	// their running time adjusted. For that reason this is only reliable on
	// source pads.
	@(link_name = "gst_pad_set_offset")
	pad_set_offset :: proc(pad: ^Pad, offset: i64) ---
	// Set the given query function for the pad.
	@(link_name = "gst_pad_set_query_function_full")
	pad_set_query_function_full :: proc(pad: ^Pad, query: PadQueryFunction, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Sets the given unlink function for the pad. It will be called
	// when the pad is unlinked.
	//
	// Note that the pad's lock is already held when the unlink
	// function is called, so most pad functions cannot be called
	// from within the callback.
	@(link_name = "gst_pad_set_unlink_function_full")
	pad_set_unlink_function_full :: proc(pad: ^Pad, unlink: PadUnlinkFunction, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Starts a task that repeatedly calls @func with @user_data. This function
	// is mostly used in pad activation functions to start the dataflow.
	// The #GST_PAD_STREAM_LOCK of @pad will automatically be acquired
	// before @func is called.
	@(link_name = "gst_pad_start_task")
	pad_start_task :: proc(pad: ^Pad, func: TaskFunction, user_data: rawptr, notify: glib.DestroyNotify) -> b32 ---
	// Iterates all sticky events on @pad and calls @foreach_func for every
	// event. If @foreach_func returns %FALSE the iteration is immediately stopped.
	@(link_name = "gst_pad_sticky_events_foreach")
	pad_sticky_events_foreach :: proc(pad: ^Pad, foreach_func: PadStickyEventsForeachFunction, user_data: rawptr) ---
	// Stop the task of @pad. This function will also make sure that the
	// function executed by the task will effectively stop if not called
	// from the GstTaskFunction.
	//
	// This function will deadlock if called from the GstTaskFunction of
	// the task. Use gst_task_pause() instead.
	//
	// Regardless of whether the pad has a task, the stream lock is acquired and
	// released so as to ensure that streaming through this pad has finished.
	@(link_name = "gst_pad_stop_task")
	pad_stop_task :: proc(pad: ^Pad) -> b32 ---
	// Store the sticky @event on @pad
	@(link_name = "gst_pad_store_sticky_event")
	pad_store_sticky_event :: proc(pad: ^Pad, event: ^Event) -> FlowReturn ---
	// Unlinks the source pad from the sink pad. Will emit the #GstPad::unlinked
	// signal on both pads.
	@(link_name = "gst_pad_unlink")
	pad_unlink :: proc(srcpad: ^Pad, sinkpad: ^Pad) -> b32 ---
	// A helper function you can use that sets the FIXED_CAPS flag
	// This way the default CAPS query will always return the negotiated caps
	// or in case the pad is not negotiated, the padtemplate caps.
	//
	// The negotiated caps are the caps of the last CAPS event that passed on the
	// pad. Use this function on a pad that, once it negotiated to a CAPS, cannot
	// be renegotiated to something else.
	@(link_name = "gst_pad_use_fixed_caps")
	pad_use_fixed_caps :: proc(pad: ^Pad) ---
	// Gets a string representing the given pad-link return.
	@(link_name = "gst_pad_link_get_name")
	pad_link_get_name :: proc(ret: PadLinkReturn) -> cstring ---
	@(link_name = "gst_pad_template_get_type")
	pad_template_get_type :: proc() -> c.size_t ---
	// Creates a new pad template with a name according to the given template
	// and with the given arguments.
	// return transfer: none, nullable: true
	@(link_name = "gst_pad_template_new")
	pad_template_new :: proc(name_template: cstring, direction: PadDirection, presence: PadPresence, caps: ^Caps) -> ^PadTemplate ---
	// Converts a #GstStaticPadTemplate into a #GstPadTemplate with a type.
	// return transfer: none, nullable: true
	@(link_name = "gst_pad_template_new_from_static_pad_template_with_gtype")
	pad_template_new_from_static_pad_template_with_gtype :: proc(pad_template: ^StaticPadTemplate, pad_type: c.size_t) -> ^PadTemplate ---
	// Creates a new pad template with a name according to the given template
	// and with the given arguments.
	// return transfer: none, nullable: true
	@(link_name = "gst_pad_template_new_with_gtype")
	pad_template_new_with_gtype :: proc(name_template: cstring, direction: PadDirection, presence: PadPresence, caps: ^Caps, pad_type: c.size_t) -> ^PadTemplate ---
	// Gets the capabilities of the pad template.
	// return transfer: full, nullable: false
	@(link_name = "gst_pad_template_get_caps")
	pad_template_get_caps :: proc(templ: ^PadTemplate) -> ^Caps ---
	// See gst_pad_template_set_documentation_caps().
	// return transfer: full, nullable: false
	@(link_name = "gst_pad_template_get_documentation_caps")
	pad_template_get_documentation_caps :: proc(templ: ^PadTemplate) -> ^Caps ---
	// Emit the pad-created signal for this template when created by this pad.
	@(link_name = "gst_pad_template_pad_created")
	pad_template_pad_created :: proc(templ: ^PadTemplate, pad: ^Pad) ---
	// Certain elements will dynamically construct the caps of their
	// pad templates. In order not to let environment-specific information
	// into the documentation, element authors should use this method to
	// expose "stable" caps to the reader.
	@(link_name = "gst_pad_template_set_documentation_caps")
	pad_template_set_documentation_caps :: proc(templ: ^PadTemplate, caps: ^Caps) ---
	@(link_name = "gst_param_spec_array_get_type")
	param_spec_array_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_param_spec_fraction_get_type")
	param_spec_fraction_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_pipeline_get_type")
	pipeline_get_type :: proc() -> c.size_t ---
	// Create a new pipeline with the given name.
	@(link_name = "gst_pipeline_new")
	pipeline_new :: proc(name: cstring) -> ^Pipeline ---
	// Let @pipeline select a clock automatically. This is the default
	// behaviour.
	//
	// Use this function if you previous forced a fixed clock with
	// gst_pipeline_use_clock() and want to restore the default
	// pipeline clock selection algorithm.
	//
	// MT safe.
	@(link_name = "gst_pipeline_auto_clock")
	pipeline_auto_clock :: proc(pipeline: ^Pipeline) ---
	// Check if @pipeline will automatically flush messages when going to
	// the NULL state.
	@(link_name = "gst_pipeline_get_auto_flush_bus")
	pipeline_get_auto_flush_bus :: proc(pipeline: ^Pipeline) -> b32 ---
	// Gets the #GstBus of @pipeline. The bus allows applications to receive
	// #GstMessage packets.
	// return transfer: full, nullable: false
	@(link_name = "gst_pipeline_get_bus")
	pipeline_get_bus :: proc(pipeline: ^Pipeline) -> ^Bus ---
	// Return the configured latency on @pipeline.
	@(link_name = "gst_pipeline_get_configured_latency")
	pipeline_get_configured_latency :: proc(pipeline: ^Pipeline) -> ClockTime ---
	// Get the configured delay (see gst_pipeline_set_delay()).
	@(link_name = "gst_pipeline_get_delay")
	pipeline_get_delay :: proc(pipeline: ^Pipeline) -> ClockTime ---
	// Gets the latency that should be configured on the pipeline. See
	// gst_pipeline_set_latency().
	@(link_name = "gst_pipeline_get_latency")
	pipeline_get_latency :: proc(pipeline: ^Pipeline) -> ClockTime ---
	// Gets the current clock used by @pipeline.
	//
	// Unlike gst_element_get_clock(), this function will always return a
	// clock, even if the pipeline is not in the PLAYING state.
	// return transfer: full, nullable: false
	@(link_name = "gst_pipeline_get_pipeline_clock")
	pipeline_get_pipeline_clock :: proc(pipeline: ^Pipeline) -> ^Clock ---
	// Check if @pipeline is live.
	@(link_name = "gst_pipeline_is_live")
	pipeline_is_live :: proc(pipeline: ^Pipeline) -> b32 ---
	// Usually, when a pipeline goes from READY to NULL state, it automatically
	// flushes all pending messages on the bus, which is done for refcounting
	// purposes, to break circular references.
	//
	// This means that applications that update state using (async) bus messages
	// (e.g. do certain things when a pipeline goes from PAUSED to READY) might
	// not get to see messages when the pipeline is shut down, because they might
	// be flushed before they can be dispatched in the main thread. This behaviour
	// can be disabled using this function.
	//
	// It is important that all messages on the bus are handled when the
	// automatic flushing is disabled else memory leaks will be introduced.
	//
	// MT safe.
	@(link_name = "gst_pipeline_set_auto_flush_bus")
	pipeline_set_auto_flush_bus :: proc(pipeline: ^Pipeline, auto_flush: b32) ---
	// Set the expected delay needed for all elements to perform the
	// PAUSED to PLAYING state change. @delay will be added to the
	// base time of the elements so that they wait an additional @delay
	// amount of time before starting to process buffers and cannot be
	// #GST_CLOCK_TIME_NONE.
	//
	// This option is used for tuning purposes and should normally not be
	// used.
	//
	// MT safe.
	@(link_name = "gst_pipeline_set_delay")
	pipeline_set_delay :: proc(pipeline: ^Pipeline, delay: ClockTime) ---
	// Sets the latency that should be configured on the pipeline. Setting
	// GST_CLOCK_TIME_NONE will restore the default behaviour of using the minimum
	// latency from the LATENCY query. Setting this is usually not required and
	// the pipeline will figure out an appropriate latency automatically.
	//
	// Setting a too low latency, especially lower than the minimum latency from
	// the LATENCY query, will most likely cause the pipeline to fail.
	@(link_name = "gst_pipeline_set_latency")
	pipeline_set_latency :: proc(pipeline: ^Pipeline, latency: ClockTime) ---
	// Force @pipeline to use the given @clock. The pipeline will
	// always use the given clock even if new clock providers are added
	// to this pipeline.
	//
	// If @clock is %NULL all clocking will be disabled which will make
	// the pipeline run as fast as possible.
	//
	// MT safe.
	@(link_name = "gst_pipeline_use_clock")
	pipeline_use_clock :: proc(pipeline: ^Pipeline, clock: ^Clock) ---
	@(link_name = "gst_plugin_get_type")
	plugin_get_type :: proc() -> c.size_t ---
	// Make GStreamer aware of external dependencies which affect the feature
	// set of this plugin (ie. the elements or typefinders associated with it).
	//
	// GStreamer will re-inspect plugins with external dependencies whenever any
	// of the external dependencies change. This is useful for plugins which wrap
	// other plugin systems, e.g. a plugin which wraps a plugin-based visualisation
	// library and makes visualisations available as GStreamer elements, or a
	// codec loader which exposes elements and/or caps dependent on what external
	// codec libraries are currently installed.
	@(link_name = "gst_plugin_add_dependency")
	plugin_add_dependency_c :: proc(plugin: ^Plugin, env_vars: [^]cstring, paths: [^]cstring, names: [^]cstring, flags: PluginDependencyFlags) ---
	// Make GStreamer aware of external dependencies which affect the feature
	// set of this plugin (ie. the elements or typefinders associated with it).
	//
	// GStreamer will re-inspect plugins with external dependencies whenever any
	// of the external dependencies change. This is useful for plugins which wrap
	// other plugin systems, e.g. a plugin which wraps a plugin-based visualisation
	// library and makes visualisations available as GStreamer elements, or a
	// codec loader which exposes elements and/or caps dependent on what external
	// codec libraries are currently installed.
	//
	// Convenience wrapper function for gst_plugin_add_dependency() which
	// takes simple strings as arguments instead of string arrays, with multiple
	// arguments separated by predefined delimiters (see above).
	@(link_name = "gst_plugin_add_dependency_simple")
	plugin_add_dependency_simple :: proc(plugin: ^Plugin, env_vars: cstring, paths: cstring, names: cstring, flags: PluginDependencyFlags) ---
	@(link_name = "gst_plugin_add_status_error")
	plugin_add_status_error :: proc(plugin: ^Plugin, message: cstring) ---
	@(link_name = "gst_plugin_add_status_info")
	plugin_add_status_info :: proc(plugin: ^Plugin, message: cstring) ---
	@(link_name = "gst_plugin_add_status_warning")
	plugin_add_status_warning :: proc(plugin: ^Plugin, message: cstring) ---
	// Gets the plugin specific data cache. If it is %NULL there is no cached data
	// stored. This is the case when the registry is getting rebuilt.
	// return transfer: none, nullable: true
	@(link_name = "gst_plugin_get_cache_data")
	plugin_get_cache_data :: proc(plugin: ^Plugin) -> ^Structure ---
	// Get the long descriptive name of the plugin
	@(link_name = "gst_plugin_get_description")
	plugin_get_description :: proc(plugin: ^Plugin) -> cstring ---
	// get the filename of the plugin
	// return transfer: none, nullable: true
	@(link_name = "gst_plugin_get_filename")
	plugin_get_filename :: proc(plugin: ^Plugin) -> cstring ---
	// get the license of the plugin
	@(link_name = "gst_plugin_get_license")
	plugin_get_license :: proc(plugin: ^Plugin) -> cstring ---
	// Get the short name of the plugin
	@(link_name = "gst_plugin_get_name")
	plugin_get_name :: proc(plugin: ^Plugin) -> cstring ---
	// get the URL where the plugin comes from
	@(link_name = "gst_plugin_get_origin")
	plugin_get_origin :: proc(plugin: ^Plugin) -> cstring ---
	// get the package the plugin belongs to.
	@(link_name = "gst_plugin_get_package")
	plugin_get_package :: proc(plugin: ^Plugin) -> cstring ---
	// Get the release date (and possibly time) in form of a string, if available.
	//
	// For normal GStreamer plugin releases this will usually just be a date in
	// the form of "YYYY-MM-DD", while pre-releases and builds from git may contain
	// a time component after the date as well, in which case the string will be
	// formatted like "YYYY-MM-DDTHH:MMZ" (e.g. "2012-04-30T09:30Z").
	//
	// There may be plugins that do not have a valid release date set on them.
	// return transfer: none, nullable: true
	@(link_name = "gst_plugin_get_release_date_string")
	plugin_get_release_date_string :: proc(plugin: ^Plugin) -> cstring ---
	// get the source module the plugin belongs to.
	@(link_name = "gst_plugin_get_source")
	plugin_get_source :: proc(plugin: ^Plugin) -> cstring ---
	// return transfer: full, nullable: true
	@(link_name = "gst_plugin_get_status_errors")
	plugin_get_status_errors :: proc(plugin: ^Plugin) -> [^]cstring ---
	// return transfer: full, nullable: true
	@(link_name = "gst_plugin_get_status_infos")
	plugin_get_status_infos :: proc(plugin: ^Plugin) -> [^]cstring ---
	// return transfer: full, nullable: true
	@(link_name = "gst_plugin_get_status_warnings")
	plugin_get_status_warnings :: proc(plugin: ^Plugin) -> [^]cstring ---
	// get the version of the plugin
	@(link_name = "gst_plugin_get_version")
	plugin_get_version :: proc(plugin: ^Plugin) -> cstring ---
	// queries if the plugin is loaded into memory
	@(link_name = "gst_plugin_is_loaded")
	plugin_is_loaded :: proc(plugin: ^Plugin) -> b32 ---
	// Loads @plugin. Note that the *return value* is the loaded plugin; @plugin is
	// untouched. The normal use pattern of this function goes like this:
	//
	// |[
	// GstPlugin *loaded_plugin;
	// loaded_plugin = gst_plugin_load (plugin);
	// // presumably, we're no longer interested in the potentially-unloaded plugin
	// gst_object_unref (plugin);
	// plugin = loaded_plugin;
	// ]|
	// return transfer: full, nullable: true
	@(link_name = "gst_plugin_load")
	plugin_load :: proc(plugin: ^Plugin) -> ^Plugin ---
	// Adds plugin specific data to cache. Passes the ownership of the structure to
	// the @plugin.
	//
	// The cache is flushed every time the registry is rebuilt.
	@(link_name = "gst_plugin_set_cache_data")
	plugin_set_cache_data :: proc(plugin: ^Plugin, cache_data: ^Structure) ---
	// Unrefs each member of @list, then frees the list.
	@(link_name = "gst_plugin_list_free")
	plugin_list_free :: proc(list: ^glib.List) ---
	// Load the named plugin. Refs the plugin.
	// return transfer: full, nullable: true
	@(link_name = "gst_plugin_load_by_name")
	plugin_load_by_name :: proc(name: cstring) -> ^Plugin ---
	// Loads the given plugin and refs it.  Caller needs to unref after use.
	// return transfer: full, nullable: false
	@(link_name = "gst_plugin_load_file")
	plugin_load_file_c :: proc(filename: cstring, error_: ^^glib.Error) -> ^Plugin ---
	// Registers a static plugin, ie. a plugin which is private to an application
	// or library and contained within the application or library (as opposed to
	// being shipped as a separate module file).
	//
	// You must make sure that GStreamer has been initialised (with gst_init() or
	// via gst_init_get_option_group()) before calling this function.
	@(link_name = "gst_plugin_register_static")
	plugin_register_static :: proc(major_version: c.int, minor_version: c.int, name: cstring, description: cstring, init_func: PluginInitFunc, version: cstring, license: cstring, source: cstring, package_: cstring, origin: cstring) -> b32 ---
	// Registers a static plugin, ie. a plugin which is private to an application
	// or library and contained within the application or library (as opposed to
	// being shipped as a separate module file) with a #GstPluginInitFullFunc
	// which allows user data to be passed to the callback function (useful
	// for bindings).
	//
	// You must make sure that GStreamer has been initialised (with gst_init() or
	// via gst_init_get_option_group()) before calling this function.
	@(link_name = "gst_plugin_register_static_full")
	plugin_register_static_full :: proc(major_version: c.int, minor_version: c.int, name: cstring, description: cstring, init_full_func: PluginInitFullFunc, version: cstring, license: cstring, source: cstring, package_: cstring, origin: cstring, user_data: rawptr) -> b32 ---
	@(link_name = "gst_plugin_feature_get_type")
	plugin_feature_get_type :: proc() -> c.size_t ---
	// Checks whether the given plugin feature is at least the required version.
	//
	// Note: Since version 1.24 this function no longer returns %TRUE if the
	// version is a git development version (e.g. 1.23.0.1) and the check is
	// for the "next" micro version, that is it will no longer return %TRUE for
	// e.g. 1.23.0.1 if the check is for 1.23.1. It is still possible to parse
	// the nano version from the string and do this check that way if needed.
	@(link_name = "gst_plugin_feature_check_version")
	plugin_feature_check_version :: proc(feature: ^PluginFeature, min_major: c.uint, min_minor: c.uint, min_micro: c.uint) -> b32 ---
	// Get the plugin that provides this feature.
	// return transfer: full, nullable: true
	@(link_name = "gst_plugin_feature_get_plugin")
	plugin_feature_get_plugin :: proc(feature: ^PluginFeature) -> ^Plugin ---
	// Get the name of the plugin that provides this feature.
	// return transfer: none, nullable: true
	@(link_name = "gst_plugin_feature_get_plugin_name")
	plugin_feature_get_plugin_name :: proc(feature: ^PluginFeature) -> cstring ---
	// Gets the rank of a plugin feature.
	@(link_name = "gst_plugin_feature_get_rank")
	plugin_feature_get_rank :: proc(feature: ^PluginFeature) -> c.uint ---
	// Loads the plugin containing @feature if it's not already loaded. @feature is
	// unaffected; use the return value instead.
	//
	// Normally this function is used like this:
	// |[<!-- language="C" -->
	// GstPluginFeature *loaded_feature;
	//
	// loaded_feature = gst_plugin_feature_load (feature);
	// // presumably, we're no longer interested in the potentially-unloaded feature
	// gst_object_unref (feature);
	// feature = loaded_feature;
	// ]|
	// return transfer: full, nullable: true
	@(link_name = "gst_plugin_feature_load")
	plugin_feature_load :: proc(feature: ^PluginFeature) -> ^PluginFeature ---
	// Specifies a rank for a plugin feature, so that autoplugging uses
	// the most appropriate feature.
	@(link_name = "gst_plugin_feature_set_rank")
	plugin_feature_set_rank :: proc(feature: ^PluginFeature, rank: c.uint) ---
	// Copies the list of features. Caller should call @gst_plugin_feature_list_free
	// when done with the list.
	// return transfer: full, nullable: false
	@(link_name = "gst_plugin_feature_list_copy")
	plugin_feature_list_copy :: proc(list: ^glib.List) -> ^glib.List ---
	// Debug the plugin feature names in @list.
	@(link_name = "gst_plugin_feature_list_debug")
	plugin_feature_list_debug :: proc(list: ^glib.List) ---
	// Unrefs each member of @list, then frees the list.
	@(link_name = "gst_plugin_feature_list_free")
	plugin_feature_list_free :: proc(list: ^glib.List) ---
	// Compares the two given #GstPluginFeature instances. This function can be
	// used as a #GCompareFunc when sorting by rank and then by name.
	@(link_name = "gst_plugin_feature_rank_compare_func")
	plugin_feature_rank_compare_func :: proc(p1: rawptr, p2: rawptr) -> c.int ---
	@(link_name = "gst_proxy_pad_get_type")
	proxy_pad_get_type :: proc() -> c.size_t ---
	// Get the internal pad of @pad. Unref target pad after usage.
	//
	// The internal pad of a #GstGhostPad is the internally used
	// pad of opposite direction, which is used to link to the target.
	// return transfer: full, nullable: true
	@(link_name = "gst_proxy_pad_get_internal")
	proxy_pad_get_internal :: proc(pad: ^ProxyPad) -> ^ProxyPad ---
	// Invoke the default chain function of the proxy pad.
	@(link_name = "gst_proxy_pad_chain_default")
	proxy_pad_chain_default :: proc(pad: ^Pad, parent: ^Object, buffer: ^Buffer) -> FlowReturn ---
	// Invoke the default chain list function of the proxy pad.
	@(link_name = "gst_proxy_pad_chain_list_default")
	proxy_pad_chain_list_default :: proc(pad: ^Pad, parent: ^Object, list: ^BufferList) -> FlowReturn ---
	// Invoke the default getrange function of the proxy pad.
	@(link_name = "gst_proxy_pad_getrange_default")
	proxy_pad_getrange_default_c :: proc(pad: ^Pad, parent: ^Object, offset: u64, size: c.uint, buffer: ^^Buffer) -> FlowReturn ---
	// Invoke the default iterate internal links function of the proxy pad.
	// return transfer: full, nullable: true
	@(link_name = "gst_proxy_pad_iterate_internal_links_default")
	proxy_pad_iterate_internal_links_default :: proc(pad: ^Pad, parent: ^Object) -> ^Iterator ---
	@(link_name = "gst_registry_get_type")
	registry_get_type :: proc() -> c.size_t ---
	// Add the feature to the registry. The feature-added signal will be emitted.
	//
	// @feature's reference count will be incremented, and any floating
	// reference will be removed (see gst_object_ref_sink())
	@(link_name = "gst_registry_add_feature")
	registry_add_feature :: proc(registry: ^Registry, feature: ^PluginFeature) -> b32 ---
	// Add the plugin to the registry. The plugin-added signal will be emitted.
	//
	// @plugin's reference count will be incremented, and any floating
	// reference will be removed (see gst_object_ref_sink())
	@(link_name = "gst_registry_add_plugin")
	registry_add_plugin :: proc(registry: ^Registry, plugin: ^Plugin) -> b32 ---
	// Checks whether a plugin feature by the given name exists in
	// @registry and whether its version is at least the
	// version required.
	@(link_name = "gst_registry_check_feature_version")
	registry_check_feature_version :: proc(registry: ^Registry, feature_name: cstring, min_major: c.uint, min_minor: c.uint, min_micro: c.uint) -> b32 ---
	// Runs a filter against all features of the plugins in the registry
	// and returns a GList with the results.
	// If the first flag is set, only the first match is
	// returned (as a list with a single object).
	// return transfer: full, nullable: false
	@(link_name = "gst_registry_feature_filter")
	registry_feature_filter :: proc(registry: ^Registry, filter: PluginFeatureFilter, first: b32, user_data: rawptr) -> ^glib.List ---
	// Find the pluginfeature with the given name and type in the registry.
	// return transfer: full, nullable: true
	@(link_name = "gst_registry_find_feature")
	registry_find_feature :: proc(registry: ^Registry, name: cstring, type_: c.size_t) -> ^PluginFeature ---
	// Find the plugin with the given name in the registry.
	// The plugin will be reffed; caller is responsible for unreffing.
	// return transfer: full, nullable: true
	@(link_name = "gst_registry_find_plugin")
	registry_find_plugin :: proc(registry: ^Registry, name: cstring) -> ^Plugin ---
	// Retrieves a #GList of #GstPluginFeature of @type.
	// return transfer: full, nullable: false
	@(link_name = "gst_registry_get_feature_list")
	registry_get_feature_list :: proc(registry: ^Registry, type_: c.size_t) -> ^glib.List ---
	// Retrieves a #GList of features of the plugin with name @name.
	// return transfer: full, nullable: false
	@(link_name = "gst_registry_get_feature_list_by_plugin")
	registry_get_feature_list_by_plugin :: proc(registry: ^Registry, name: cstring) -> ^glib.List ---
	// Returns the registry's feature list cookie. This changes
	// every time a feature is added or removed from the registry.
	@(link_name = "gst_registry_get_feature_list_cookie")
	registry_get_feature_list_cookie :: proc(registry: ^Registry) -> u32 ---
	// Get a copy of all plugins registered in the given registry. The refcount
	// of each element in the list in incremented.
	// return transfer: full, nullable: false
	@(link_name = "gst_registry_get_plugin_list")
	registry_get_plugin_list :: proc(registry: ^Registry) -> ^glib.List ---
	// Look up a plugin in the given registry with the given filename.
	// If found, plugin is reffed.
	// return transfer: full, nullable: true
	@(link_name = "gst_registry_lookup")
	registry_lookup :: proc(registry: ^Registry, filename: cstring) -> ^Plugin ---
	// Find a #GstPluginFeature with @name in @registry.
	// return transfer: full, nullable: true
	@(link_name = "gst_registry_lookup_feature")
	registry_lookup_feature :: proc(registry: ^Registry, name: cstring) -> ^PluginFeature ---
	// Runs a filter against all plugins in the registry and returns a #GList with
	// the results. If the first flag is set, only the first match is
	// returned (as a list with a single object).
	// Every plugin is reffed; use gst_plugin_list_free() after use, which
	// will unref again.
	// return transfer: full, nullable: false
	@(link_name = "gst_registry_plugin_filter")
	registry_plugin_filter :: proc(registry: ^Registry, filter: PluginFilter, first: b32, user_data: rawptr) -> ^glib.List ---
	// Remove the feature from the registry.
	//
	// MT safe.
	@(link_name = "gst_registry_remove_feature")
	registry_remove_feature :: proc(registry: ^Registry, feature: ^PluginFeature) ---
	// Remove the plugin from the registry.
	//
	// MT safe.
	@(link_name = "gst_registry_remove_plugin")
	registry_remove_plugin :: proc(registry: ^Registry, plugin: ^Plugin) ---
	// Scan the given path for plugins to add to the registry. The syntax of the
	// path is specific to the registry.
	@(link_name = "gst_registry_scan_path")
	registry_scan_path :: proc(registry: ^Registry, path: cstring) -> b32 ---
	// By default GStreamer will perform scanning and rebuilding of the
	// registry file using a helper child process.
	//
	// Applications might want to disable this behaviour with the
	// gst_registry_fork_set_enabled() function, in which case new plugins
	// are scanned (and loaded) into the application process.
	@(link_name = "gst_registry_fork_is_enabled")
	registry_fork_is_enabled :: proc() -> b32 ---
	// Applications might want to disable/enable spawning of a child helper process
	// when rebuilding the registry. See gst_registry_fork_is_enabled() for more
	// information.
	@(link_name = "gst_registry_fork_set_enabled")
	registry_fork_set_enabled :: proc(enabled: b32) ---
	// Retrieves the singleton plugin registry. The caller does not own a
	// reference on the registry, as it is alive as long as GStreamer is
	// initialized.
	@(link_name = "gst_registry_get")
	registry_get :: proc() -> ^Registry ---
	@(link_name = "gst_shared_task_pool_get_type")
	shared_task_pool_get_type :: proc() -> c.size_t ---
	// Create a new shared task pool. The shared task pool will queue tasks on
	// a maximum number of threads, 1 by default.
	//
	// Do not use a #GstSharedTaskPool to manage potentially inter-dependent tasks such
	// as pad tasks, as having one task waiting on another to return before returning
	// would cause obvious deadlocks if they happen to share the same thread.
	// return transfer: full, nullable: false
	@(link_name = "gst_shared_task_pool_new")
	shared_task_pool_new :: proc() -> ^SharedTaskPool ---
	@(link_name = "gst_shared_task_pool_get_max_threads")
	shared_task_pool_get_max_threads :: proc(pool: ^SharedTaskPool) -> c.uint ---
	// Update the maximal number of threads the @pool may spawn. When
	// the maximal number of threads is reduced, existing threads are not
	// immediately shut down, see g_thread_pool_set_max_threads().
	//
	// Setting @max_threads to 0 effectively freezes the pool.
	@(link_name = "gst_shared_task_pool_set_max_threads")
	shared_task_pool_set_max_threads :: proc(pool: ^SharedTaskPool, max_threads: c.uint) ---
	@(link_name = "gst_stream_get_type")
	stream_get_type :: proc() -> c.size_t ---
	// Create a new #GstStream for the given @stream_id, @caps, @type
	// and @flags
	// return transfer: full, nullable: false
	@(link_name = "gst_stream_new")
	stream_new :: proc(stream_id: cstring, caps: ^Caps, type_: StreamType, flags: StreamFlags) -> ^Stream ---
	// Retrieve the caps for @stream, if any
	// return transfer: full, nullable: true
	@(link_name = "gst_stream_get_caps")
	stream_get_caps :: proc(stream: ^Stream) -> ^Caps ---
	// Retrieve the current stream flags for @stream
	@(link_name = "gst_stream_get_stream_flags")
	stream_get_stream_flags :: proc(stream: ^Stream) -> StreamFlags ---
	// Returns the stream ID of @stream.
	// return transfer: none, nullable: true
	@(link_name = "gst_stream_get_stream_id")
	stream_get_stream_id :: proc(stream: ^Stream) -> cstring ---
	// Retrieve the stream type for @stream
	@(link_name = "gst_stream_get_stream_type")
	stream_get_stream_type :: proc(stream: ^Stream) -> StreamType ---
	// Retrieve the tags for @stream, if any
	// return transfer: full, nullable: true
	@(link_name = "gst_stream_get_tags")
	stream_get_tags :: proc(stream: ^Stream) -> ^TagList ---
	// Set the caps for the #GstStream
	@(link_name = "gst_stream_set_caps")
	stream_set_caps :: proc(stream: ^Stream, caps: ^Caps) ---
	// Set the @flags for the @stream.
	@(link_name = "gst_stream_set_stream_flags")
	stream_set_stream_flags :: proc(stream: ^Stream, flags: StreamFlags) ---
	// Set the stream type of @stream
	@(link_name = "gst_stream_set_stream_type")
	stream_set_stream_type :: proc(stream: ^Stream, stream_type: StreamType) ---
	// Set the tags for the #GstStream
	@(link_name = "gst_stream_set_tags")
	stream_set_tags :: proc(stream: ^Stream, tags: ^TagList) ---
	@(link_name = "gst_stream_collection_get_type")
	stream_collection_get_type :: proc() -> c.size_t ---
	// Create a new #GstStreamCollection.
	// return transfer: full, nullable: false
	@(link_name = "gst_stream_collection_new")
	stream_collection_new :: proc(upstream_id: cstring) -> ^StreamCollection ---
	// Add the given @stream to the @collection.
	@(link_name = "gst_stream_collection_add_stream")
	stream_collection_add_stream :: proc(collection: ^StreamCollection, stream: ^Stream) -> b32 ---
	// Get the number of streams this collection contains
	@(link_name = "gst_stream_collection_get_size")
	stream_collection_get_size :: proc(collection: ^StreamCollection) -> c.uint ---
	// Retrieve the #GstStream with index @index from the collection.
	//
	// The caller should not modify the returned #GstStream
	// return transfer: none, nullable: true
	@(link_name = "gst_stream_collection_get_stream")
	stream_collection_get_stream :: proc(collection: ^StreamCollection, index: c.uint) -> ^Stream ---
	// Returns the upstream id of the @collection.
	// return transfer: none, nullable: true
	@(link_name = "gst_stream_collection_get_upstream_id")
	stream_collection_get_upstream_id :: proc(collection: ^StreamCollection) -> cstring ---
	@(link_name = "gst_system_clock_get_type")
	system_clock_get_type :: proc() -> c.size_t ---
	// Get a handle to the default system clock. The refcount of the
	// clock will be increased so you need to unref the clock after
	// usage.
	// return transfer: full, nullable: false
	@(link_name = "gst_system_clock_obtain")
	system_clock_obtain :: proc() -> ^Clock ---
	// Sets the default system clock that can be obtained with
	// gst_system_clock_obtain().
	//
	// This is mostly used for testing and debugging purposes when you
	// want to have control over the time reported by the default system
	// clock.
	//
	// MT safe.
	@(link_name = "gst_system_clock_set_default")
	system_clock_set_default :: proc(new_clock: ^Clock) ---
	@(link_name = "gst_task_get_type")
	task_get_type :: proc() -> c.size_t ---
	// Create a new Task that will repeatedly call the provided @func
	// with @user_data as a parameter. Typically the task will run in
	// a new thread.
	//
	// The function cannot be changed after the task has been created. You
	// must create a new #GstTask to change the function.
	//
	// This function will not yet create and start a thread. Use gst_task_start() or
	// gst_task_pause() to create and start the GThread.
	//
	// Before the task can be used, a #GRecMutex must be configured using the
	// gst_task_set_lock() function. This lock will always be acquired while
	// @func is called.
	// return transfer: full, nullable: false
	@(link_name = "gst_task_new")
	task_new :: proc(func: TaskFunction, user_data: rawptr, notify: glib.DestroyNotify) -> ^Task ---
	// Get the #GstTaskPool that this task will use for its streaming
	// threads.
	//
	// MT safe.
	// return transfer: full, nullable: false
	@(link_name = "gst_task_get_pool")
	task_get_pool :: proc(task: ^Task) -> ^TaskPool ---
	// Get the current state of the task.
	@(link_name = "gst_task_get_state")
	task_get_state :: proc(task: ^Task) -> TaskState ---
	// Joins @task. After this call, it is safe to unref the task
	// and clean up the lock set with gst_task_set_lock().
	//
	// The task will automatically be stopped with this call.
	//
	// This function cannot be called from within a task function as this
	// would cause a deadlock. The function will detect this and print a
	// g_warning.
	@(link_name = "gst_task_join")
	task_join :: proc(task: ^Task) -> b32 ---
	// Pauses @task. This method can also be called on a task in the
	// stopped state, in which case a thread will be started and will remain
	// in the paused state. This function does not wait for the task to complete
	// the paused state.
	@(link_name = "gst_task_pause")
	task_pause :: proc(task: ^Task) -> b32 ---
	// Resume @task in case it was paused. If the task was stopped, it will
	// remain in that state and this function will return %FALSE.
	@(link_name = "gst_task_resume")
	task_resume :: proc(task: ^Task) -> b32 ---
	// Call @enter_func when the task function of @task is entered. @user_data will
	// be passed to @enter_func and @notify will be called when @user_data is no
	// longer referenced.
	@(link_name = "gst_task_set_enter_callback")
	task_set_enter_callback :: proc(task: ^Task, enter_func: TaskThreadFunc, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Call @leave_func when the task function of @task is left. @user_data will
	// be passed to @leave_func and @notify will be called when @user_data is no
	// longer referenced.
	@(link_name = "gst_task_set_leave_callback")
	task_set_leave_callback :: proc(task: ^Task, leave_func: TaskThreadFunc, user_data: rawptr, notify: glib.DestroyNotify) ---
	// Set the mutex used by the task. The mutex will be acquired before
	// calling the #GstTaskFunction.
	//
	// This function has to be called before calling gst_task_pause() or
	// gst_task_start().
	//
	// MT safe.
	@(link_name = "gst_task_set_lock")
	task_set_lock :: proc(task: ^Task, mutex: ^glib.RecMutex) ---
	// Set @pool as the new GstTaskPool for @task. Any new streaming threads that
	// will be created by @task will now use @pool.
	//
	// MT safe.
	@(link_name = "gst_task_set_pool")
	task_set_pool :: proc(task: ^Task, pool: ^TaskPool) ---
	// Sets the state of @task to @state.
	//
	// The @task must have a lock associated with it using
	// gst_task_set_lock() when going to GST_TASK_STARTED or GST_TASK_PAUSED or
	// this function will return %FALSE.
	//
	// MT safe.
	@(link_name = "gst_task_set_state")
	task_set_state :: proc(task: ^Task, state: TaskState) -> b32 ---
	// Starts @task. The @task must have a lock associated with it using
	// gst_task_set_lock() or this function will return %FALSE.
	@(link_name = "gst_task_start")
	task_start :: proc(task: ^Task) -> b32 ---
	// Stops @task. This method merely schedules the task to stop and
	// will not wait for the task to have completely stopped. Use
	// gst_task_join() to stop and wait for completion.
	@(link_name = "gst_task_stop")
	task_stop :: proc(task: ^Task) -> b32 ---
	// Wait for all tasks to be stopped. This is mainly used internally
	// to ensure proper cleanup of internal data structures in test suites.
	//
	// MT safe.
	@(link_name = "gst_task_cleanup_all")
	task_cleanup_all :: proc() ---
	@(link_name = "gst_task_pool_get_type")
	task_pool_get_type :: proc() -> c.size_t ---
	// Create a new default task pool. The default task pool will use a regular
	// GThreadPool for threads.
	// return transfer: full, nullable: false
	@(link_name = "gst_task_pool_new")
	task_pool_new :: proc() -> ^TaskPool ---
	// Wait for all tasks to be stopped. This is mainly used internally
	// to ensure proper cleanup of internal data structures in test suites.
	//
	// MT safe.
	@(link_name = "gst_task_pool_cleanup")
	task_pool_cleanup :: proc(pool: ^TaskPool) ---
	// Dispose of the handle returned by gst_task_pool_push(). This does
	// not need to be called with the default implementation as the default
	// #GstTaskPoolClass::push implementation always returns %NULL. This does not need to be
	// called either when calling gst_task_pool_join(), but should be called
	// when joining is not necessary, but gst_task_pool_push() returned a
	// non-%NULL value.
	//
	// This method should only be called with the same @pool instance that provided
	// @id.
	@(link_name = "gst_task_pool_dispose_handle")
	task_pool_dispose_handle :: proc(pool: ^TaskPool, id: rawptr) ---
	// Join a task and/or return it to the pool. @id is the id obtained from
	// gst_task_pool_push(). The default implementation does nothing, as the
	// default #GstTaskPoolClass::push implementation always returns %NULL.
	//
	// This method should only be called with the same @pool instance that provided
	// @id.
	@(link_name = "gst_task_pool_join")
	task_pool_join :: proc(pool: ^TaskPool, id: rawptr) ---
	// Prepare the taskpool for accepting gst_task_pool_push() operations.
	//
	// MT safe.
	@(link_name = "gst_task_pool_prepare")
	task_pool_prepare_c :: proc(pool: ^TaskPool, error_: ^^glib.Error) ---
	// Start the execution of a new thread from @pool.
	// return transfer: full, nullable: true
	@(link_name = "gst_task_pool_push")
	task_pool_push_c :: proc(pool: ^TaskPool, func: TaskPoolFunction, user_data: rawptr, error_: ^^glib.Error) -> rawptr ---
	@(link_name = "gst_tracer_get_type")
	tracer_get_type :: proc() -> c.size_t ---
	// Create a new tracer-factory  capable of instantiating objects of the
	// @type and add the factory to @plugin.
	@(link_name = "gst_tracer_register")
	tracer_register :: proc(plugin: ^Plugin, name: cstring, type_: c.size_t) -> b32 ---
	@(link_name = "gst_tracer_factory_get_type")
	tracer_factory_get_type :: proc() -> c.size_t ---
	// Get the #GType for elements managed by this factory. The type can
	// only be retrieved if the element factory is loaded, which can be
	// assured with gst_plugin_feature_load().
	@(link_name = "gst_tracer_factory_get_tracer_type")
	tracer_factory_get_tracer_type :: proc(factory: ^TracerFactory) -> c.size_t ---
	// Gets the list of all registered tracer factories. You must free the
	// list using gst_plugin_feature_list_free().
	//
	// The returned factories are sorted by factory name.
	//
	// Free-function: gst_plugin_feature_list_free
	// return transfer: full, nullable: false
	@(link_name = "gst_tracer_factory_get_list")
	tracer_factory_get_list :: proc() -> ^glib.List ---
	@(link_name = "gst_tracer_record_get_type")
	tracer_record_get_type :: proc() -> c.size_t ---
	@(link_name = "gst_type_find_factory_get_type")
	type_find_factory_get_type :: proc() -> c.size_t ---
	// Calls the #GstTypeFindFunction associated with this factory.
	@(link_name = "gst_type_find_factory_call_function")
	type_find_factory_call_function :: proc(factory: ^TypeFindFactory, find: ^TypeFind) ---
	// Gets the #GstCaps associated with a typefind factory.
	// return transfer: none, nullable: true
	@(link_name = "gst_type_find_factory_get_caps")
	type_find_factory_get_caps :: proc(factory: ^TypeFindFactory) -> ^Caps ---
	// Gets the extensions associated with a #GstTypeFindFactory. The returned
	// array should not be changed. If you need to change stuff in it, you should
	// copy it using g_strdupv().  This function may return %NULL to indicate
	// a 0-length list.
	// return transfer: none, nullable: true
	@(link_name = "gst_type_find_factory_get_extensions")
	type_find_factory_get_extensions :: proc(factory: ^TypeFindFactory) -> [^]cstring ---
	// Check whether the factory has a typefind function. Typefind factories
	// without typefind functions are a last-effort fallback mechanism to
	// e.g. assume a certain media type based on the file extension.
	@(link_name = "gst_type_find_factory_has_function")
	type_find_factory_has_function :: proc(factory: ^TypeFindFactory) -> b32 ---
	// Gets the list of all registered typefind factories. You must free the
	// list using gst_plugin_feature_list_free().
	//
	// The returned factories are sorted by highest rank first, and then by
	// factory name.
	//
	// Free-function: gst_plugin_feature_list_free
	// return transfer: full, nullable: false
	@(link_name = "gst_type_find_factory_get_list")
	type_find_factory_get_list :: proc() -> ^glib.List ---
	@(link_name = "gst_value_array_get_type")
	value_array_get_type :: proc() -> c.size_t ---
	// Appends @append_value to the GstValueArray in @value.
	@(link_name = "gst_value_array_append_and_take_value")
	value_array_append_and_take_value :: proc(value: ^gobject.Value, append_value: ^gobject.Value) ---
	// Appends @append_value to the GstValueArray in @value.
	@(link_name = "gst_value_array_append_value")
	value_array_append_value :: proc(value: ^gobject.Value, append_value: ^gobject.Value) ---
	// Gets the number of values contained in @value.
	@(link_name = "gst_value_array_get_size")
	value_array_get_size :: proc(value: ^gobject.Value) -> c.uint ---
	// Gets the value that is a member of the array contained in @value and
	// has the index @index.
	@(link_name = "gst_value_array_get_value")
	value_array_get_value :: proc(value: ^gobject.Value, index: c.uint) -> ^gobject.Value ---
	// Initializes and pre-allocates a #GValue of type #GST_TYPE_ARRAY.
	@(link_name = "gst_value_array_init")
	value_array_init :: proc(value: ^gobject.Value, prealloc: c.uint) -> ^gobject.Value ---
	// Prepends @prepend_value to the GstValueArray in @value.
	@(link_name = "gst_value_array_prepend_value")
	value_array_prepend_value :: proc(value: ^gobject.Value, prepend_value: ^gobject.Value) ---
	@(link_name = "gst_value_list_get_type")
	value_list_get_type :: proc() -> c.size_t ---
	// Appends @append_value to the GstValueList in @value.
	@(link_name = "gst_value_list_append_and_take_value")
	value_list_append_and_take_value :: proc(value: ^gobject.Value, append_value: ^gobject.Value) ---
	// Appends @append_value to the GstValueList in @value.
	@(link_name = "gst_value_list_append_value")
	value_list_append_value :: proc(value: ^gobject.Value, append_value: ^gobject.Value) ---
	// Concatenates copies of @value1 and @value2 into a list.  Values that are not
	// of type #GST_TYPE_LIST are treated as if they were lists of length 1.
	// @dest will be initialized to the type #GST_TYPE_LIST.
	@(link_name = "gst_value_list_concat")
	value_list_concat_c :: proc(dest: ^gobject.Value, value1: ^gobject.Value, value2: ^gobject.Value) ---
	// Gets the number of values contained in @value.
	@(link_name = "gst_value_list_get_size")
	value_list_get_size :: proc(value: ^gobject.Value) -> c.uint ---
	// Gets the value that is a member of the list contained in @value and
	// has the index @index.
	@(link_name = "gst_value_list_get_value")
	value_list_get_value :: proc(value: ^gobject.Value, index: c.uint) -> ^gobject.Value ---
	// Initializes and pre-allocates a #GValue of type #GST_TYPE_LIST.
	@(link_name = "gst_value_list_init")
	value_list_init :: proc(value: ^gobject.Value, prealloc: c.uint) -> ^gobject.Value ---
	// Merges copies of @value1 and @value2.  Values that are not
	// of type #GST_TYPE_LIST are treated as if they were lists of length 1.
	//
	// The result will be put into @dest and will either be a list that will not
	// contain any duplicates, or a non-list type (if @value1 and @value2
	// were equal).
	@(link_name = "gst_value_list_merge")
	value_list_merge_c :: proc(dest: ^gobject.Value, value1: ^gobject.Value, value2: ^gobject.Value) ---
	// Prepends @prepend_value to the GstValueList in @value.
	@(link_name = "gst_value_list_prepend_value")
	value_list_prepend_value :: proc(value: ^gobject.Value, prepend_value: ^gobject.Value) ---
	@(link_name = "gst_value_unique_list_get_type")
	value_unique_list_get_type :: proc() -> c.size_t ---
	// Appends @append_value to the GstValueUniqueList in @value.
	@(link_name = "gst_value_unique_list_append_and_take_value")
	value_unique_list_append_and_take_value :: proc(value: ^gobject.Value, append_value: ^gobject.Value) ---
	// Appends @append_value to the GstValueUniqueList in @value.
	@(link_name = "gst_value_unique_list_append_value")
	value_unique_list_append_value :: proc(value: ^gobject.Value, append_value: ^gobject.Value) ---
	// Concatenates copies of @value1 and @value2 into a set.  Values that are not
	// of type #GST_TYPE_UNIQUE_LIST are treated as if they were sets of length 1.
	// @dest will be initialized to the type #GST_TYPE_UNIQUE_LIST.
	@(link_name = "gst_value_unique_list_concat")
	value_unique_list_concat_c :: proc(dest: ^gobject.Value, value1: ^gobject.Value, value2: ^gobject.Value) ---
	// Gets the number of values contained in @value.
	@(link_name = "gst_value_unique_list_get_size")
	value_unique_list_get_size :: proc(value: ^gobject.Value) -> c.uint ---
	// Gets the value that is a member of the set contained in @value and
	// has the index @index.
	@(link_name = "gst_value_unique_list_get_value")
	value_unique_list_get_value :: proc(value: ^gobject.Value, index: c.uint) -> ^gobject.Value ---
	// Prepends @prepend_value to the GstValueUniqueList in @value.
	@(link_name = "gst_value_unique_list_prepend_value")
	value_unique_list_prepend_value :: proc(value: ^gobject.Value, prepend_value: ^gobject.Value) ---
	@(link_name = "gst_child_proxy_get_type")
	child_proxy_get_type :: proc() -> c.size_t ---
	// Emits the #GstChildProxy::child-added signal.
	@(link_name = "gst_child_proxy_child_added")
	child_proxy_child_added :: proc(parent: ^ChildProxy, child: ^gobject.Object, name: cstring) ---
	// Emits the #GstChildProxy::child-removed signal.
	@(link_name = "gst_child_proxy_child_removed")
	child_proxy_child_removed :: proc(parent: ^ChildProxy, child: ^gobject.Object, name: cstring) ---
	// Fetches a child by its number.
	// return transfer: full, nullable: true
	@(link_name = "gst_child_proxy_get_child_by_index")
	child_proxy_get_child_by_index :: proc(parent: ^ChildProxy, index: c.uint) -> ^gobject.Object ---
	// Looks up a child element by the given name.
	//
	// This virtual method has a default implementation that uses #GstObject
	// together with gst_object_get_name(). If the interface is to be used with
	// #GObjects, this methods needs to be overridden.
	// return transfer: full, nullable: true
	@(link_name = "gst_child_proxy_get_child_by_name")
	child_proxy_get_child_by_name :: proc(parent: ^ChildProxy, name: cstring) -> ^gobject.Object ---
	// Looks up a child element by the given full-path name.
	//
	// Similar to gst_child_proxy_get_child_by_name(), this method
	// searches and returns a child given a name. The difference is that
	// this method allows a hierarchical path in the form of
	// child1::child2::child3. In the later example this method would
	// return a reference to child3, if found. The name should be made of
	// element names only and should not contain any property names.
	// return transfer: full, nullable: true
	@(link_name = "gst_child_proxy_get_child_by_name_recurse")
	child_proxy_get_child_by_name_recurse :: proc(child_proxy: ^ChildProxy, name: cstring) -> ^gobject.Object ---
	// Gets the number of child objects this parent contains.
	@(link_name = "gst_child_proxy_get_children_count")
	child_proxy_get_children_count :: proc(parent: ^ChildProxy) -> c.uint ---
	// Gets a single property using the GstChildProxy mechanism.
	// You are responsible for freeing it by calling g_value_unset()
	@(link_name = "gst_child_proxy_get_property")
	child_proxy_get_property_c :: proc(object: ^ChildProxy, name: cstring, value: ^gobject.Value) ---
	// Looks up which object and #GParamSpec would be effected by the given @name.
	@(link_name = "gst_child_proxy_lookup")
	child_proxy_lookup_c :: proc(object: ^ChildProxy, name: cstring, target: ^^gobject.Object, pspec: ^^gobject.ParamSpec) -> b32 ---
	// Sets a single property using the GstChildProxy mechanism.
	@(link_name = "gst_child_proxy_set_property")
	child_proxy_set_property :: proc(object: ^ChildProxy, name: cstring, value: ^gobject.Value) ---
	@(link_name = "gst_preset_get_type")
	preset_get_type :: proc() -> c.size_t ---
	// Delete the given preset.
	@(link_name = "gst_preset_delete_preset")
	preset_delete_preset :: proc(preset: ^Preset, name: cstring) -> b32 ---
	// Gets the @value for an existing meta data @tag. Meta data @tag names can be
	// something like e.g. "comment". Returned values need to be released when done.
	@(link_name = "gst_preset_get_meta")
	preset_get_meta_c :: proc(preset: ^Preset, name: cstring, tag: cstring, value: ^cstring) -> b32 ---
	// Get a copy of preset names as a %NULL terminated string array.
	// return transfer: full, nullable: false
	@(link_name = "gst_preset_get_preset_names")
	preset_get_preset_names :: proc(preset: ^Preset) -> [^]cstring ---
	// Get a the names of the GObject properties that can be used for presets.
	// return transfer: full, nullable: false
	@(link_name = "gst_preset_get_property_names")
	preset_get_property_names :: proc(preset: ^Preset) -> [^]cstring ---
	// Check if one can add new presets, change existing ones and remove presets.
	@(link_name = "gst_preset_is_editable")
	preset_is_editable :: proc(preset: ^Preset) -> b32 ---
	// Load the given preset.
	@(link_name = "gst_preset_load_preset")
	preset_load_preset :: proc(preset: ^Preset, name: cstring) -> b32 ---
	// Renames a preset. If there is already a preset by the @new_name it will be
	// overwritten.
	@(link_name = "gst_preset_rename_preset")
	preset_rename_preset :: proc(preset: ^Preset, old_name: cstring, new_name: cstring) -> b32 ---
	// Save the current object settings as a preset under the given name. If there
	// is already a preset by this @name it will be overwritten.
	@(link_name = "gst_preset_save_preset")
	preset_save_preset :: proc(preset: ^Preset, name: cstring) -> b32 ---
	// Sets a new @value for an existing meta data item or adds a new item. Meta
	// data @tag names can be something like e.g. "comment". Supplying %NULL for the
	// @value will unset an existing value.
	@(link_name = "gst_preset_set_meta")
	preset_set_meta :: proc(preset: ^Preset, name: cstring, tag: cstring, value: cstring) -> b32 ---
	@(link_name = "gst_tag_setter_get_type")
	tag_setter_get_type :: proc() -> c.size_t ---
	// Adds the given tag / GValue pair on the setter using the given merge mode.
	@(link_name = "gst_tag_setter_add_tag_value")
	tag_setter_add_tag_value :: proc(setter: ^TagSetter, mode: TagMergeMode, tag: cstring, value: ^gobject.Value) ---
	// Returns the current list of tags the setter uses.  The list should not be
	// modified or freed.
	//
	// This function is not thread-safe.
	// return transfer: none, nullable: true
	@(link_name = "gst_tag_setter_get_tag_list")
	tag_setter_get_tag_list :: proc(setter: ^TagSetter) -> ^TagList ---
	// Queries the mode by which tags inside the setter are overwritten by tags
	// from events
	@(link_name = "gst_tag_setter_get_tag_merge_mode")
	tag_setter_get_tag_merge_mode :: proc(setter: ^TagSetter) -> TagMergeMode ---
	// Merges the given list into the setter's list using the given mode.
	@(link_name = "gst_tag_setter_merge_tags")
	tag_setter_merge_tags :: proc(setter: ^TagSetter, list: ^TagList, mode: TagMergeMode) ---
	// Reset the internal taglist. Elements should call this from within the
	// state-change handler.
	@(link_name = "gst_tag_setter_reset_tags")
	tag_setter_reset_tags :: proc(setter: ^TagSetter) ---
	// Sets the given merge mode that is used for adding tags from events to tags
	// specified by this interface. The default is #GST_TAG_MERGE_KEEP, which keeps
	// the tags set with this interface and discards tags from events.
	@(link_name = "gst_tag_setter_set_tag_merge_mode")
	tag_setter_set_tag_merge_mode :: proc(setter: ^TagSetter, mode: TagMergeMode) ---
	@(link_name = "gst_toc_setter_get_type")
	toc_setter_get_type :: proc() -> c.size_t ---
	// Return current TOC the setter uses. The TOC should not be
	// modified without making it writable first.
	// return transfer: full, nullable: true
	@(link_name = "gst_toc_setter_get_toc")
	toc_setter_get_toc :: proc(setter: ^TocSetter) -> ^Toc ---
	// Reset the internal TOC. Elements should call this from within the
	// state-change handler.
	@(link_name = "gst_toc_setter_reset")
	toc_setter_reset :: proc(setter: ^TocSetter) ---
	// Set the given TOC on the setter. Previously set TOC will be
	// unreffed before setting a new one.
	@(link_name = "gst_toc_setter_set_toc")
	toc_setter_set_toc :: proc(setter: ^TocSetter, toc: ^Toc) ---
	@(link_name = "gst_uri_handler_get_type")
	uri_handler_get_type :: proc() -> c.size_t ---
	// Gets the list of protocols supported by @handler. This list may not be
	// modified.
	// return transfer: none, nullable: true
	@(link_name = "gst_uri_handler_get_protocols")
	uri_handler_get_protocols :: proc(handler: ^URIHandler) -> [^]cstring ---
	// Gets the currently handled URI.
	// return transfer: full, nullable: true
	@(link_name = "gst_uri_handler_get_uri")
	uri_handler_get_uri :: proc(handler: ^URIHandler) -> cstring ---
	// Gets the type of the given URI handler
	@(link_name = "gst_uri_handler_get_uri_type")
	uri_handler_get_uri_type :: proc(handler: ^URIHandler) -> URIType ---
	// Tries to set the URI of the given handler.
	@(link_name = "gst_uri_handler_set_uri")
	uri_handler_set_uri_c :: proc(handler: ^URIHandler, uri: cstring, error_: ^^glib.Error) -> b32 ---
}

filename_to_uri_err :: proc(filename: cstring) -> (cstring, ^glib.Error) {
	err: ^glib.Error
	res := filename_to_uri_c(filename, &err)
	return res, err
}
filename_to_uri :: proc {
	filename_to_uri_c,
	filename_to_uri_err,
}
init_check_err :: proc(argc: ^c.int, argv: ^[^]^cstring) -> (b32, ^glib.Error) {
	err: ^glib.Error
	res := init_check_c(argc, argv, &err)
	return res, err
}
init_check :: proc {
	init_check_c,
	init_check_err,
}
meta_api_type_register_strings :: proc(
	api: cstring,
	tags: []string,
	allocator := context.allocator,
) -> c.size_t {
	_cv_1 := glib.cstrv(tags, allocator)
	defer glib.cstrv_free(_cv_1, allocator)
	return meta_api_type_register_c(api, _cv_1)
}
meta_api_type_register :: proc {
	meta_api_type_register_c,
	meta_api_type_register_strings,
}
meta_api_type_tags_contain_only_strings :: proc(
	api: c.size_t,
	valid_tags: []string,
	allocator := context.allocator,
) -> b32 {
	_cv_1 := glib.cstrv(valid_tags, allocator)
	defer glib.cstrv_free(_cv_1, allocator)
	return meta_api_type_tags_contain_only_c(api, _cv_1)
}
meta_api_type_tags_contain_only :: proc {
	meta_api_type_tags_contain_only_c,
	meta_api_type_tags_contain_only_strings,
}
meta_deserialize_slice :: proc(buffer: ^Buffer, data: []u8, consumed: ^u32) -> ^Meta {
	return meta_deserialize_c(buffer, raw_data(data), c.size_t(len(data)), consumed)
}
meta_deserialize_vals :: proc(buffer: ^Buffer, data: [^]u8, size: c.size_t) -> (^Meta, u32) {
	out_consumed: u32
	res := meta_deserialize_c(buffer, data, size, &out_consumed)
	return res, out_consumed
}
meta_deserialize :: proc {
	meta_deserialize_c,
	meta_deserialize_slice,
	meta_deserialize_vals,
}
meta_register_custom_strings :: proc(
	name: cstring,
	tags: []string,
	transform_func: CustomMetaTransformFunction,
	user_data: rawptr,
	destroy_data: glib.DestroyNotify,
	allocator := context.allocator,
) -> ^MetaInfo {
	_cv_1 := glib.cstrv(tags, allocator)
	defer glib.cstrv_free(_cv_1, allocator)
	return meta_register_custom_c(name, _cv_1, transform_func, user_data, destroy_data)
}
meta_register_custom :: proc {
	meta_register_custom_c,
	meta_register_custom_strings,
}
parse_bin_from_description_err :: proc(
	bin_description: cstring,
	ghost_unlinked_pads: b32,
) -> (
	^Bin,
	^glib.Error,
) {
	err: ^glib.Error
	res := parse_bin_from_description_c(bin_description, ghost_unlinked_pads, &err)
	return res, err
}
parse_bin_from_description :: proc {
	parse_bin_from_description_c,
	parse_bin_from_description_err,
}
parse_bin_from_description_full_err :: proc(
	bin_description: cstring,
	ghost_unlinked_pads: b32,
	context_: ^ParseContext,
	flags: ParseFlags,
) -> (
	^Element,
	^glib.Error,
) {
	err: ^glib.Error
	res := parse_bin_from_description_full_c(
		bin_description,
		ghost_unlinked_pads,
		context_,
		flags,
		&err,
	)
	return res, err
}
parse_bin_from_description_full :: proc {
	parse_bin_from_description_full_c,
	parse_bin_from_description_full_err,
}
parse_launch_err :: proc(pipeline_description: cstring) -> (^Element, ^glib.Error) {
	err: ^glib.Error
	res := parse_launch_c(pipeline_description, &err)
	return res, err
}
parse_launch :: proc {
	parse_launch_c,
	parse_launch_err,
}
parse_launch_full_err :: proc(
	pipeline_description: cstring,
	context_: ^ParseContext,
	flags: ParseFlags,
) -> (
	^Element,
	^glib.Error,
) {
	err: ^glib.Error
	res := parse_launch_full_c(pipeline_description, context_, flags, &err)
	return res, err
}
parse_launch_full :: proc {
	parse_launch_full_c,
	parse_launch_full_err,
}
parse_launchv_strings :: proc(
	argv: []string,
	error_: ^^glib.Error,
	allocator := context.allocator,
) -> ^Element {
	_cv_0 := glib.cstrv(argv, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	return parse_launchv_c(_cv_0, error_)
}
parse_launchv_err :: proc(argv: [^]cstring) -> (^Element, ^glib.Error) {
	err: ^glib.Error
	res := parse_launchv_c(argv, &err)
	return res, err
}
parse_launchv :: proc {
	parse_launchv_c,
	parse_launchv_strings,
	parse_launchv_err,
}
parse_launchv_full_strings :: proc(
	argv: []string,
	context_: ^ParseContext,
	flags: ParseFlags,
	error_: ^^glib.Error,
	allocator := context.allocator,
) -> ^Element {
	_cv_0 := glib.cstrv(argv, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	return parse_launchv_full_c(_cv_0, context_, flags, error_)
}
parse_launchv_full_err :: proc(
	argv: [^]cstring,
	context_: ^ParseContext,
	flags: ParseFlags,
) -> (
	^Element,
	^glib.Error,
) {
	err: ^glib.Error
	res := parse_launchv_full_c(argv, context_, flags, &err)
	return res, err
}
parse_launchv_full :: proc {
	parse_launchv_full_c,
	parse_launchv_full_strings,
	parse_launchv_full_err,
}
protection_filter_systems_by_available_decryptors_strings :: proc(
	system_identifiers: []string,
	allocator := context.allocator,
) -> [^]cstring {
	_cv_0 := glib.cstrv(system_identifiers, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	return protection_filter_systems_by_available_decryptors_c(_cv_0)
}
protection_filter_systems_by_available_decryptors :: proc {
	protection_filter_systems_by_available_decryptors_c,
	protection_filter_systems_by_available_decryptors_strings,
}
protection_select_system_strings :: proc(
	system_identifiers: []string,
	allocator := context.allocator,
) -> cstring {
	_cv_0 := glib.cstrv(system_identifiers, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	return protection_select_system_c(_cv_0)
}
protection_select_system :: proc {
	protection_select_system_c,
	protection_select_system_strings,
}
tag_list_copy_value_vals :: proc(list: ^TagList, tag: cstring) -> (gobject.Value, bool) {
	out_dest: gobject.Value
	res := tag_list_copy_value_c(&out_dest, list, tag)
	return out_dest, bool(res)
}
tag_list_copy_value :: proc {
	tag_list_copy_value_c,
	tag_list_copy_value_vals,
}
tag_merge_strings_with_comma_vals :: proc(src: ^gobject.Value) -> gobject.Value {
	out_dest: gobject.Value
	tag_merge_strings_with_comma_c(&out_dest, src)
	return out_dest
}
tag_merge_strings_with_comma :: proc {
	tag_merge_strings_with_comma_c,
	tag_merge_strings_with_comma_vals,
}
tag_merge_use_first_vals :: proc(src: ^gobject.Value) -> gobject.Value {
	out_dest: gobject.Value
	tag_merge_use_first_c(&out_dest, src)
	return out_dest
}
tag_merge_use_first :: proc {
	tag_merge_use_first_c,
	tag_merge_use_first_vals,
}
type_is_plugin_api_vals :: proc(type_: c.size_t) -> (PluginAPIFlags, bool) {
	out_flags: PluginAPIFlags
	res := type_is_plugin_api_c(type_, &out_flags)
	return out_flags, bool(res)
}
type_is_plugin_api :: proc {
	type_is_plugin_api_c,
	type_is_plugin_api_vals,
}
util_double_to_fraction_vals :: proc(src: c.double) -> (c.int, c.int) {
	out_dest_n: c.int
	out_dest_d: c.int
	util_double_to_fraction_c(src, &out_dest_n, &out_dest_d)
	return out_dest_n, out_dest_d
}
util_double_to_fraction :: proc {
	util_double_to_fraction_c,
	util_double_to_fraction_vals,
}
util_dump_mem_slice :: proc(mem: []u8) {
	util_dump_mem_c(raw_data(mem), c.uint(len(mem)))
}
util_dump_mem :: proc {
	util_dump_mem_c,
	util_dump_mem_slice,
}
util_fraction_add_vals :: proc(
	a_n: c.int,
	a_d: c.int,
	b_n: c.int,
	b_d: c.int,
) -> (
	c.int,
	c.int,
	bool,
) {
	out_res_n: c.int
	out_res_d: c.int
	res := util_fraction_add_c(a_n, a_d, b_n, b_d, &out_res_n, &out_res_d)
	return out_res_n, out_res_d, bool(res)
}
util_fraction_add :: proc {
	util_fraction_add_c,
	util_fraction_add_vals,
}
util_fraction_multiply_vals :: proc(
	a_n: c.int,
	a_d: c.int,
	b_n: c.int,
	b_d: c.int,
) -> (
	c.int,
	c.int,
	bool,
) {
	out_res_n: c.int
	out_res_d: c.int
	res := util_fraction_multiply_c(a_n, a_d, b_n, b_d, &out_res_n, &out_res_d)
	return out_res_n, out_res_d, bool(res)
}
util_fraction_multiply :: proc {
	util_fraction_multiply_c,
	util_fraction_multiply_vals,
}
util_fraction_multiply_int64_vals :: proc(
	a_n: i64,
	a_d: i64,
	b_n: i64,
	b_d: i64,
) -> (
	i64,
	i64,
	bool,
) {
	out_res_n: i64
	out_res_d: i64
	res := util_fraction_multiply_int64_c(a_n, a_d, b_n, b_d, &out_res_n, &out_res_d)
	return out_res_n, out_res_d, bool(res)
}
util_fraction_multiply_int64 :: proc {
	util_fraction_multiply_int64_c,
	util_fraction_multiply_int64_vals,
}
util_fraction_to_double_vals :: proc(src_n: c.int, src_d: c.int) -> c.double {
	out_dest: c.double
	util_fraction_to_double_c(src_n, src_d, &out_dest)
	return out_dest
}
util_fraction_to_double :: proc {
	util_fraction_to_double_c,
	util_fraction_to_double_vals,
}
util_get_object_array_vals :: proc(
	object: ^gobject.Object,
	name: cstring,
) -> (
	^gobject.ValueArray,
	bool,
) {
	out_array: ^gobject.ValueArray
	res := util_get_object_array_c(object, name, &out_array)
	return out_array, bool(res)
}
util_get_object_array :: proc {
	util_get_object_array_c,
	util_get_object_array_vals,
}
util_set_value_from_string_vals :: proc(value_str: cstring) -> gobject.Value {
	out_value: gobject.Value
	util_set_value_from_string_c(&out_value, value_str)
	return out_value
}
util_set_value_from_string :: proc {
	util_set_value_from_string_c,
	util_set_value_from_string_vals,
}
value_deserialize_vals :: proc(src: cstring) -> (gobject.Value, bool) {
	out_dest: gobject.Value
	res := value_deserialize_c(&out_dest, src)
	return out_dest, bool(res)
}
value_deserialize :: proc {
	value_deserialize_c,
	value_deserialize_vals,
}
value_deserialize_with_pspec_vals :: proc(
	src: cstring,
	pspec: ^gobject.ParamSpec,
) -> (
	gobject.Value,
	bool,
) {
	out_dest: gobject.Value
	res := value_deserialize_with_pspec_c(&out_dest, src, pspec)
	return out_dest, bool(res)
}
value_deserialize_with_pspec :: proc {
	value_deserialize_with_pspec_c,
	value_deserialize_with_pspec_vals,
}
value_hash_vals :: proc(value: ^gobject.Value) -> (c.uint, bool) {
	out_res: c.uint
	res := value_hash_c(value, &out_res)
	return out_res, bool(res)
}
value_hash :: proc {
	value_hash_c,
	value_hash_vals,
}
value_init_and_copy_vals :: proc(src: ^gobject.Value) -> gobject.Value {
	out_dest: gobject.Value
	value_init_and_copy_c(&out_dest, src)
	return out_dest
}
value_init_and_copy :: proc {
	value_init_and_copy_c,
	value_init_and_copy_vals,
}
value_intersect_vals :: proc(
	value1: ^gobject.Value,
	value2: ^gobject.Value,
) -> (
	gobject.Value,
	bool,
) {
	out_dest: gobject.Value
	res := value_intersect_c(&out_dest, value1, value2)
	return out_dest, bool(res)
}
value_intersect :: proc {
	value_intersect_c,
	value_intersect_vals,
}
value_subtract_vals :: proc(
	minuend: ^gobject.Value,
	subtrahend: ^gobject.Value,
) -> (
	gobject.Value,
	bool,
) {
	out_dest: gobject.Value
	res := value_subtract_c(&out_dest, minuend, subtrahend)
	return out_dest, bool(res)
}
value_subtract :: proc {
	value_subtract_c,
	value_subtract_vals,
}
value_union_vals :: proc(value1: ^gobject.Value, value2: ^gobject.Value) -> (gobject.Value, bool) {
	out_dest: gobject.Value
	res := value_union_c(&out_dest, value1, value2)
	return out_dest, bool(res)
}
value_union :: proc {
	value_union_c,
	value_union_vals,
}
version_vals :: proc() -> (c.uint, c.uint, c.uint, c.uint) {
	out_major: c.uint
	out_minor: c.uint
	out_micro: c.uint
	out_nano: c.uint
	version_c(&out_major, &out_minor, &out_micro, &out_nano)
	return out_major, out_minor, out_micro, out_nano
}
version :: proc {
	version_c,
	version_vals,
}
buffer_new_memdup_slice :: proc(data: []u8) -> ^Buffer {
	return buffer_new_memdup_c(raw_data(data), c.size_t(len(data)))
}
buffer_new_memdup :: proc {
	buffer_new_memdup_c,
	buffer_new_memdup_slice,
}
buffer_new_wrapped_slice :: proc(data: []u8) -> ^Buffer {
	return buffer_new_wrapped_c(raw_data(data), c.size_t(len(data)))
}
buffer_new_wrapped :: proc {
	buffer_new_wrapped_c,
	buffer_new_wrapped_slice,
}
buffer_new_wrapped_full_slice :: proc(
	flags: MemoryFlags,
	data: []u8,
	maxsize: c.size_t,
	offset: c.size_t,
	user_data: rawptr,
	notify: glib.DestroyNotify,
) -> ^Buffer {
	return buffer_new_wrapped_full_c(
		flags,
		raw_data(data),
		maxsize,
		offset,
		c.size_t(len(data)),
		user_data,
		notify,
	)
}
buffer_new_wrapped_full :: proc {
	buffer_new_wrapped_full_c,
	buffer_new_wrapped_full_slice,
}
buffer_fill_slice :: proc(buffer: ^Buffer, offset: c.size_t, src: []u8) -> c.size_t {
	return buffer_fill_c(buffer, offset, raw_data(src), c.size_t(len(src)))
}
buffer_fill :: proc {
	buffer_fill_c,
	buffer_fill_slice,
}
buffer_find_memory_vals :: proc(
	buffer: ^Buffer,
	offset: c.size_t,
	size: c.size_t,
) -> (
	c.uint,
	c.uint,
	c.size_t,
	bool,
) {
	out_idx: c.uint
	out_length: c.uint
	out_skip: c.size_t
	res := buffer_find_memory_c(buffer, offset, size, &out_idx, &out_length, &out_skip)
	return out_idx, out_length, out_skip, bool(res)
}
buffer_find_memory :: proc {
	buffer_find_memory_c,
	buffer_find_memory_vals,
}
buffer_get_sizes_vals :: proc(buffer: ^Buffer) -> (c.size_t, c.size_t, c.size_t) {
	out_offset: c.size_t
	out_maxsize: c.size_t
	res := buffer_get_sizes_c(buffer, &out_offset, &out_maxsize)
	return res, out_offset, out_maxsize
}
buffer_get_sizes :: proc {
	buffer_get_sizes_c,
	buffer_get_sizes_vals,
}
buffer_get_sizes_range_vals :: proc(
	buffer: ^Buffer,
	idx: c.uint,
	length: c.int,
) -> (
	c.size_t,
	c.size_t,
	c.size_t,
) {
	out_offset: c.size_t
	out_maxsize: c.size_t
	res := buffer_get_sizes_range_c(buffer, idx, length, &out_offset, &out_maxsize)
	return res, out_offset, out_maxsize
}
buffer_get_sizes_range :: proc {
	buffer_get_sizes_range_c,
	buffer_get_sizes_range_vals,
}
buffer_map_vals :: proc(buffer: ^Buffer, flags: MapFlags) -> (MapInfo, bool) {
	out_info: MapInfo
	res := buffer_map_c(buffer, &out_info, flags)
	return out_info, bool(res)
}
buffer_map :: proc {
	buffer_map_c,
	buffer_map_vals,
}
buffer_map_range_vals :: proc(
	buffer: ^Buffer,
	idx: c.uint,
	length: c.int,
	flags: MapFlags,
) -> (
	MapInfo,
	bool,
) {
	out_info: MapInfo
	res := buffer_map_range_c(buffer, idx, length, &out_info, flags)
	return out_info, bool(res)
}
buffer_map_range :: proc {
	buffer_map_range_c,
	buffer_map_range_vals,
}
buffer_memcmp_slice :: proc(buffer: ^Buffer, offset: c.size_t, mem: []u8) -> c.int {
	return buffer_memcmp_c(buffer, offset, raw_data(mem), c.size_t(len(mem)))
}
buffer_memcmp :: proc {
	buffer_memcmp_c,
	buffer_memcmp_slice,
}
context_get_task_pool_vals :: proc(context_: ^Context) -> (^TaskPool, bool) {
	out_pool: ^TaskPool
	res := context_get_task_pool_c(context_, &out_pool)
	return out_pool, bool(res)
}
context_get_task_pool :: proc {
	context_get_task_pool_c,
	context_get_task_pool_vals,
}
event_parse_buffer_size_vals :: proc(event: ^Event) -> (Format, i64, i64, b32) {
	out_format: Format
	out_minsize: i64
	out_maxsize: i64
	out_async: b32
	event_parse_buffer_size_c(event, &out_format, &out_minsize, &out_maxsize, &out_async)
	return out_format, out_minsize, out_maxsize, out_async
}
event_parse_buffer_size :: proc {
	event_parse_buffer_size_c,
	event_parse_buffer_size_vals,
}
event_parse_caps_vals :: proc(event: ^Event) -> ^Caps {
	out_caps: ^Caps
	event_parse_caps_c(event, &out_caps)
	return out_caps
}
event_parse_caps :: proc {
	event_parse_caps_c,
	event_parse_caps_vals,
}
event_parse_flush_stop_vals :: proc(event: ^Event) -> b32 {
	out_reset_time: b32
	event_parse_flush_stop_c(event, &out_reset_time)
	return out_reset_time
}
event_parse_flush_stop :: proc {
	event_parse_flush_stop_c,
	event_parse_flush_stop_vals,
}
event_parse_gap_vals :: proc(event: ^Event) -> (ClockTime, ClockTime) {
	out_timestamp: ClockTime
	out_duration: ClockTime
	event_parse_gap_c(event, &out_timestamp, &out_duration)
	return out_timestamp, out_duration
}
event_parse_gap :: proc {
	event_parse_gap_c,
	event_parse_gap_vals,
}
event_parse_gap_flags_vals :: proc(event: ^Event) -> GapFlags {
	out_flags: GapFlags
	event_parse_gap_flags_c(event, &out_flags)
	return out_flags
}
event_parse_gap_flags :: proc {
	event_parse_gap_flags_c,
	event_parse_gap_flags_vals,
}
event_parse_group_id_vals :: proc(event: ^Event) -> (c.uint, bool) {
	out_group_id: c.uint
	res := event_parse_group_id_c(event, &out_group_id)
	return out_group_id, bool(res)
}
event_parse_group_id :: proc {
	event_parse_group_id_c,
	event_parse_group_id_vals,
}
event_parse_instant_rate_change_vals :: proc(event: ^Event) -> (c.double, SegmentFlags) {
	out_rate_multiplier: c.double
	out_new_flags: SegmentFlags
	event_parse_instant_rate_change_c(event, &out_rate_multiplier, &out_new_flags)
	return out_rate_multiplier, out_new_flags
}
event_parse_instant_rate_change :: proc {
	event_parse_instant_rate_change_c,
	event_parse_instant_rate_change_vals,
}
event_parse_instant_rate_sync_time_vals :: proc(
	event: ^Event,
) -> (
	c.double,
	ClockTime,
	ClockTime,
) {
	out_rate_multiplier: c.double
	out_running_time: ClockTime
	out_upstream_running_time: ClockTime
	event_parse_instant_rate_sync_time_c(
		event,
		&out_rate_multiplier,
		&out_running_time,
		&out_upstream_running_time,
	)
	return out_rate_multiplier, out_running_time, out_upstream_running_time
}
event_parse_instant_rate_sync_time :: proc {
	event_parse_instant_rate_sync_time_c,
	event_parse_instant_rate_sync_time_vals,
}
event_parse_latency_vals :: proc(event: ^Event) -> ClockTime {
	out_latency: ClockTime
	event_parse_latency_c(event, &out_latency)
	return out_latency
}
event_parse_latency :: proc {
	event_parse_latency_c,
	event_parse_latency_vals,
}
event_parse_protection_vals :: proc(event: ^Event) -> (cstring, ^Buffer, cstring) {
	out_system_id: cstring
	out_data: ^Buffer
	out_origin: cstring
	event_parse_protection_c(event, &out_system_id, &out_data, &out_origin)
	return out_system_id, out_data, out_origin
}
event_parse_protection :: proc {
	event_parse_protection_c,
	event_parse_protection_vals,
}
event_parse_qos_vals :: proc(event: ^Event) -> (QOSType, c.double, ClockTimeDiff, ClockTime) {
	out_type_: QOSType
	out_proportion: c.double
	out_diff: ClockTimeDiff
	out_timestamp: ClockTime
	event_parse_qos_c(event, &out_type_, &out_proportion, &out_diff, &out_timestamp)
	return out_type_, out_proportion, out_diff, out_timestamp
}
event_parse_qos :: proc {
	event_parse_qos_c,
	event_parse_qos_vals,
}
event_parse_seek_vals :: proc(
	event: ^Event,
) -> (
	c.double,
	Format,
	SeekFlags,
	SeekType,
	i64,
	SeekType,
	i64,
) {
	out_rate: c.double
	out_format: Format
	out_flags: SeekFlags
	out_start_type: SeekType
	out_start: i64
	out_stop_type: SeekType
	out_stop: i64
	event_parse_seek_c(
		event,
		&out_rate,
		&out_format,
		&out_flags,
		&out_start_type,
		&out_start,
		&out_stop_type,
		&out_stop,
	)
	return out_rate, out_format, out_flags, out_start_type, out_start, out_stop_type, out_stop
}
event_parse_seek :: proc {
	event_parse_seek_c,
	event_parse_seek_vals,
}
event_parse_seek_trickmode_interval_vals :: proc(event: ^Event) -> ClockTime {
	out_interval: ClockTime
	event_parse_seek_trickmode_interval_c(event, &out_interval)
	return out_interval
}
event_parse_seek_trickmode_interval :: proc {
	event_parse_seek_trickmode_interval_c,
	event_parse_seek_trickmode_interval_vals,
}
event_parse_segment_vals :: proc(event: ^Event) -> ^Segment {
	out_segment: ^Segment
	event_parse_segment_c(event, &out_segment)
	return out_segment
}
event_parse_segment :: proc {
	event_parse_segment_c,
	event_parse_segment_vals,
}
event_parse_segment_done_vals :: proc(event: ^Event) -> (Format, i64) {
	out_format: Format
	out_position: i64
	event_parse_segment_done_c(event, &out_format, &out_position)
	return out_format, out_position
}
event_parse_segment_done :: proc {
	event_parse_segment_done_c,
	event_parse_segment_done_vals,
}
event_parse_select_streams_vals :: proc(event: ^Event) -> ^glib.List {
	out_streams: ^glib.List
	event_parse_select_streams_c(event, &out_streams)
	return out_streams
}
event_parse_select_streams :: proc {
	event_parse_select_streams_c,
	event_parse_select_streams_vals,
}
event_parse_sink_message_vals :: proc(event: ^Event) -> ^Message {
	out_msg: ^Message
	event_parse_sink_message_c(event, &out_msg)
	return out_msg
}
event_parse_sink_message :: proc {
	event_parse_sink_message_c,
	event_parse_sink_message_vals,
}
event_parse_step_vals :: proc(event: ^Event) -> (Format, u64, c.double, b32, b32) {
	out_format: Format
	out_amount: u64
	out_rate: c.double
	out_flush: b32
	out_intermediate: b32
	event_parse_step_c(event, &out_format, &out_amount, &out_rate, &out_flush, &out_intermediate)
	return out_format, out_amount, out_rate, out_flush, out_intermediate
}
event_parse_step :: proc {
	event_parse_step_c,
	event_parse_step_vals,
}
event_parse_stream_vals :: proc(event: ^Event) -> ^Stream {
	out_stream: ^Stream
	event_parse_stream_c(event, &out_stream)
	return out_stream
}
event_parse_stream :: proc {
	event_parse_stream_c,
	event_parse_stream_vals,
}
event_parse_stream_collection_vals :: proc(event: ^Event) -> ^StreamCollection {
	out_collection: ^StreamCollection
	event_parse_stream_collection_c(event, &out_collection)
	return out_collection
}
event_parse_stream_collection :: proc {
	event_parse_stream_collection_c,
	event_parse_stream_collection_vals,
}
event_parse_stream_flags_vals :: proc(event: ^Event) -> StreamFlags {
	out_flags: StreamFlags
	event_parse_stream_flags_c(event, &out_flags)
	return out_flags
}
event_parse_stream_flags :: proc {
	event_parse_stream_flags_c,
	event_parse_stream_flags_vals,
}
event_parse_stream_group_done_vals :: proc(event: ^Event) -> c.uint {
	out_group_id: c.uint
	event_parse_stream_group_done_c(event, &out_group_id)
	return out_group_id
}
event_parse_stream_group_done :: proc {
	event_parse_stream_group_done_c,
	event_parse_stream_group_done_vals,
}
event_parse_stream_start_vals :: proc(event: ^Event) -> cstring {
	out_stream_id: cstring
	event_parse_stream_start_c(event, &out_stream_id)
	return out_stream_id
}
event_parse_stream_start :: proc {
	event_parse_stream_start_c,
	event_parse_stream_start_vals,
}
event_parse_tag_vals :: proc(event: ^Event) -> ^TagList {
	out_taglist: ^TagList
	event_parse_tag_c(event, &out_taglist)
	return out_taglist
}
event_parse_tag :: proc {
	event_parse_tag_c,
	event_parse_tag_vals,
}
event_parse_toc_vals :: proc(event: ^Event) -> (^Toc, b32) {
	out_toc: ^Toc
	out_updated: b32
	event_parse_toc_c(event, &out_toc, &out_updated)
	return out_toc, out_updated
}
event_parse_toc :: proc {
	event_parse_toc_c,
	event_parse_toc_vals,
}
event_parse_toc_select_vals :: proc(event: ^Event) -> cstring {
	out_uid: cstring
	event_parse_toc_select_c(event, &out_uid)
	return out_uid
}
event_parse_toc_select :: proc {
	event_parse_toc_select_c,
	event_parse_toc_select_vals,
}
iterator_find_custom_vals :: proc(
	it: ^Iterator,
	func: glib.CompareFunc,
	user_data: rawptr,
) -> (
	gobject.Value,
	bool,
) {
	out_elem: gobject.Value
	res := iterator_find_custom_c(it, func, &out_elem, user_data)
	return out_elem, bool(res)
}
iterator_find_custom :: proc {
	iterator_find_custom_c,
	iterator_find_custom_vals,
}
iterator_next_vals :: proc(it: ^Iterator) -> (IteratorResult, gobject.Value) {
	out_elem: gobject.Value
	res := iterator_next_c(it, &out_elem)
	return res, out_elem
}
iterator_next :: proc {
	iterator_next_c,
	iterator_next_vals,
}
map_info_get_data_out_slice :: proc(info: ^MapInfo) -> []u8 {
	out_len: c.size_t
	ptr := map_info_get_data_c(info, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
map_info_get_data :: proc {
	map_info_get_data_c,
	map_info_get_data_out_slice,
}
memory_new_wrapped_slice :: proc(
	flags: MemoryFlags,
	data: []u8,
	maxsize: c.size_t,
	offset: c.size_t,
	user_data: rawptr,
	notify: glib.DestroyNotify,
) -> ^Memory {
	return memory_new_wrapped_c(
		flags,
		raw_data(data),
		maxsize,
		offset,
		c.size_t(len(data)),
		user_data,
		notify,
	)
}
memory_new_wrapped :: proc {
	memory_new_wrapped_c,
	memory_new_wrapped_slice,
}
memory_get_sizes_vals :: proc(mem: ^Memory) -> (c.size_t, c.size_t, c.size_t) {
	out_offset: c.size_t
	out_maxsize: c.size_t
	res := memory_get_sizes_c(mem, &out_offset, &out_maxsize)
	return res, out_offset, out_maxsize
}
memory_get_sizes :: proc {
	memory_get_sizes_c,
	memory_get_sizes_vals,
}
memory_is_span_vals :: proc(mem1: ^Memory, mem2: ^Memory) -> (c.size_t, bool) {
	out_offset: c.size_t
	res := memory_is_span_c(mem1, mem2, &out_offset)
	return out_offset, bool(res)
}
memory_is_span :: proc {
	memory_is_span_c,
	memory_is_span_vals,
}
memory_make_mapped_vals :: proc(mem: ^Memory, flags: MapFlags) -> (^Memory, MapInfo) {
	out_info: MapInfo
	res := memory_make_mapped_c(mem, &out_info, flags)
	return res, out_info
}
memory_make_mapped :: proc {
	memory_make_mapped_c,
	memory_make_mapped_vals,
}
memory_map_vals :: proc(mem: ^Memory, flags: MapFlags) -> (MapInfo, bool) {
	out_info: MapInfo
	res := memory_map_c(mem, &out_info, flags)
	return out_info, bool(res)
}
memory_map :: proc {
	memory_map_c,
	memory_map_vals,
}
message_parse_async_done_vals :: proc(message: ^Message) -> ClockTime {
	out_running_time: ClockTime
	message_parse_async_done_c(message, &out_running_time)
	return out_running_time
}
message_parse_async_done :: proc {
	message_parse_async_done_c,
	message_parse_async_done_vals,
}
message_parse_buffering_vals :: proc(message: ^Message) -> c.int {
	out_percent: c.int
	message_parse_buffering_c(message, &out_percent)
	return out_percent
}
message_parse_buffering :: proc {
	message_parse_buffering_c,
	message_parse_buffering_vals,
}
message_parse_buffering_stats_vals :: proc(
	message: ^Message,
) -> (
	BufferingMode,
	c.int,
	c.int,
	i64,
) {
	out_mode: BufferingMode
	out_avg_in: c.int
	out_avg_out: c.int
	out_buffering_left: i64
	message_parse_buffering_stats_c(
		message,
		&out_mode,
		&out_avg_in,
		&out_avg_out,
		&out_buffering_left,
	)
	return out_mode, out_avg_in, out_avg_out, out_buffering_left
}
message_parse_buffering_stats :: proc {
	message_parse_buffering_stats_c,
	message_parse_buffering_stats_vals,
}
message_parse_clock_lost_vals :: proc(message: ^Message) -> ^Clock {
	out_clock: ^Clock
	message_parse_clock_lost_c(message, &out_clock)
	return out_clock
}
message_parse_clock_lost :: proc {
	message_parse_clock_lost_c,
	message_parse_clock_lost_vals,
}
message_parse_clock_provide_vals :: proc(message: ^Message) -> (^Clock, b32) {
	out_clock: ^Clock
	out_ready: b32
	message_parse_clock_provide_c(message, &out_clock, &out_ready)
	return out_clock, out_ready
}
message_parse_clock_provide :: proc {
	message_parse_clock_provide_c,
	message_parse_clock_provide_vals,
}
message_parse_context_type_vals :: proc(message: ^Message) -> (cstring, bool) {
	out_context_type: cstring
	res := message_parse_context_type_c(message, &out_context_type)
	return out_context_type, bool(res)
}
message_parse_context_type :: proc {
	message_parse_context_type_c,
	message_parse_context_type_vals,
}
message_parse_device_added_vals :: proc(message: ^Message) -> ^Device {
	out_device: ^Device
	message_parse_device_added_c(message, &out_device)
	return out_device
}
message_parse_device_added :: proc {
	message_parse_device_added_c,
	message_parse_device_added_vals,
}
message_parse_device_changed_vals :: proc(message: ^Message) -> (^Device, ^Device) {
	out_device: ^Device
	out_changed_device: ^Device
	message_parse_device_changed_c(message, &out_device, &out_changed_device)
	return out_device, out_changed_device
}
message_parse_device_changed :: proc {
	message_parse_device_changed_c,
	message_parse_device_changed_vals,
}
message_parse_device_monitor_started_vals :: proc(message: ^Message) -> b32 {
	out_success: b32
	message_parse_device_monitor_started_c(message, &out_success)
	return out_success
}
message_parse_device_monitor_started :: proc {
	message_parse_device_monitor_started_c,
	message_parse_device_monitor_started_vals,
}
message_parse_device_removed_vals :: proc(message: ^Message) -> ^Device {
	out_device: ^Device
	message_parse_device_removed_c(message, &out_device)
	return out_device
}
message_parse_device_removed :: proc {
	message_parse_device_removed_c,
	message_parse_device_removed_vals,
}
message_parse_error_vals :: proc(message: ^Message) -> (^glib.Error, cstring) {
	out_gerror: ^glib.Error
	out_debug: cstring
	message_parse_error_c(message, &out_gerror, &out_debug)
	return out_gerror, out_debug
}
message_parse_error :: proc {
	message_parse_error_c,
	message_parse_error_vals,
}
message_parse_error_details_vals :: proc(message: ^Message) -> ^Structure {
	out_structure: ^Structure
	message_parse_error_details_c(message, &out_structure)
	return out_structure
}
message_parse_error_details :: proc {
	message_parse_error_details_c,
	message_parse_error_details_vals,
}
message_parse_error_writable_details_vals :: proc(message: ^Message) -> ^Structure {
	out_structure: ^Structure
	message_parse_error_writable_details_c(message, &out_structure)
	return out_structure
}
message_parse_error_writable_details :: proc {
	message_parse_error_writable_details_c,
	message_parse_error_writable_details_vals,
}
message_parse_group_id_vals :: proc(message: ^Message) -> (c.uint, bool) {
	out_group_id: c.uint
	res := message_parse_group_id_c(message, &out_group_id)
	return out_group_id, bool(res)
}
message_parse_group_id :: proc {
	message_parse_group_id_c,
	message_parse_group_id_vals,
}
message_parse_have_context_vals :: proc(message: ^Message) -> ^Context {
	out_context_: ^Context
	message_parse_have_context_c(message, &out_context_)
	return out_context_
}
message_parse_have_context :: proc {
	message_parse_have_context_c,
	message_parse_have_context_vals,
}
message_parse_info_vals :: proc(message: ^Message) -> (^glib.Error, cstring) {
	out_gerror: ^glib.Error
	out_debug: cstring
	message_parse_info_c(message, &out_gerror, &out_debug)
	return out_gerror, out_debug
}
message_parse_info :: proc {
	message_parse_info_c,
	message_parse_info_vals,
}
message_parse_info_details_vals :: proc(message: ^Message) -> ^Structure {
	out_structure: ^Structure
	message_parse_info_details_c(message, &out_structure)
	return out_structure
}
message_parse_info_details :: proc {
	message_parse_info_details_c,
	message_parse_info_details_vals,
}
message_parse_info_writable_details_vals :: proc(message: ^Message) -> ^Structure {
	out_structure: ^Structure
	message_parse_info_writable_details_c(message, &out_structure)
	return out_structure
}
message_parse_info_writable_details :: proc {
	message_parse_info_writable_details_c,
	message_parse_info_writable_details_vals,
}
message_parse_instant_rate_request_vals :: proc(message: ^Message) -> c.double {
	out_rate_multiplier: c.double
	message_parse_instant_rate_request_c(message, &out_rate_multiplier)
	return out_rate_multiplier
}
message_parse_instant_rate_request :: proc {
	message_parse_instant_rate_request_c,
	message_parse_instant_rate_request_vals,
}
message_parse_new_clock_vals :: proc(message: ^Message) -> ^Clock {
	out_clock: ^Clock
	message_parse_new_clock_c(message, &out_clock)
	return out_clock
}
message_parse_new_clock :: proc {
	message_parse_new_clock_c,
	message_parse_new_clock_vals,
}
message_parse_progress_vals :: proc(message: ^Message) -> (ProgressType, cstring, cstring) {
	out_type_: ProgressType
	out_code: cstring
	out_text: cstring
	message_parse_progress_c(message, &out_type_, &out_code, &out_text)
	return out_type_, out_code, out_text
}
message_parse_progress :: proc {
	message_parse_progress_c,
	message_parse_progress_vals,
}
message_parse_property_notify_vals :: proc(
	message: ^Message,
) -> (
	^Object,
	cstring,
	^gobject.Value,
) {
	out_object: ^Object
	out_property_name: cstring
	out_property_value: ^gobject.Value
	message_parse_property_notify_c(message, &out_object, &out_property_name, &out_property_value)
	return out_object, out_property_name, out_property_value
}
message_parse_property_notify :: proc {
	message_parse_property_notify_c,
	message_parse_property_notify_vals,
}
message_parse_qos_vals :: proc(message: ^Message) -> (b32, u64, u64, u64, u64) {
	out_live: b32
	out_running_time: u64
	out_stream_time: u64
	out_timestamp: u64
	out_duration: u64
	message_parse_qos_c(
		message,
		&out_live,
		&out_running_time,
		&out_stream_time,
		&out_timestamp,
		&out_duration,
	)
	return out_live, out_running_time, out_stream_time, out_timestamp, out_duration
}
message_parse_qos :: proc {
	message_parse_qos_c,
	message_parse_qos_vals,
}
message_parse_qos_stats_vals :: proc(message: ^Message) -> (Format, u64, u64) {
	out_format: Format
	out_processed: u64
	out_dropped: u64
	message_parse_qos_stats_c(message, &out_format, &out_processed, &out_dropped)
	return out_format, out_processed, out_dropped
}
message_parse_qos_stats :: proc {
	message_parse_qos_stats_c,
	message_parse_qos_stats_vals,
}
message_parse_qos_values_vals :: proc(message: ^Message) -> (i64, c.double, c.int) {
	out_jitter: i64
	out_proportion: c.double
	out_quality: c.int
	message_parse_qos_values_c(message, &out_jitter, &out_proportion, &out_quality)
	return out_jitter, out_proportion, out_quality
}
message_parse_qos_values :: proc {
	message_parse_qos_values_c,
	message_parse_qos_values_vals,
}
message_parse_redirect_entry_vals :: proc(
	message: ^Message,
	entry_index: c.size_t,
) -> (
	cstring,
	^TagList,
	^Structure,
) {
	out_location: cstring
	out_tag_list: ^TagList
	out_entry_struct: ^Structure
	message_parse_redirect_entry_c(
		message,
		entry_index,
		&out_location,
		&out_tag_list,
		&out_entry_struct,
	)
	return out_location, out_tag_list, out_entry_struct
}
message_parse_redirect_entry :: proc {
	message_parse_redirect_entry_c,
	message_parse_redirect_entry_vals,
}
message_parse_request_state_vals :: proc(message: ^Message) -> State {
	out_state: State
	message_parse_request_state_c(message, &out_state)
	return out_state
}
message_parse_request_state :: proc {
	message_parse_request_state_c,
	message_parse_request_state_vals,
}
message_parse_reset_time_vals :: proc(message: ^Message) -> ClockTime {
	out_running_time: ClockTime
	message_parse_reset_time_c(message, &out_running_time)
	return out_running_time
}
message_parse_reset_time :: proc {
	message_parse_reset_time_c,
	message_parse_reset_time_vals,
}
message_parse_segment_done_vals :: proc(message: ^Message) -> (Format, i64) {
	out_format: Format
	out_position: i64
	message_parse_segment_done_c(message, &out_format, &out_position)
	return out_format, out_position
}
message_parse_segment_done :: proc {
	message_parse_segment_done_c,
	message_parse_segment_done_vals,
}
message_parse_segment_start_vals :: proc(message: ^Message) -> (Format, i64) {
	out_format: Format
	out_position: i64
	message_parse_segment_start_c(message, &out_format, &out_position)
	return out_format, out_position
}
message_parse_segment_start :: proc {
	message_parse_segment_start_c,
	message_parse_segment_start_vals,
}
message_parse_state_changed_vals :: proc(message: ^Message) -> (State, State, State) {
	out_oldstate: State
	out_newstate: State
	out_pending: State
	message_parse_state_changed_c(message, &out_oldstate, &out_newstate, &out_pending)
	return out_oldstate, out_newstate, out_pending
}
message_parse_state_changed :: proc {
	message_parse_state_changed_c,
	message_parse_state_changed_vals,
}
message_parse_step_done_vals :: proc(
	message: ^Message,
) -> (
	Format,
	u64,
	c.double,
	b32,
	b32,
	u64,
	b32,
) {
	out_format: Format
	out_amount: u64
	out_rate: c.double
	out_flush: b32
	out_intermediate: b32
	out_duration: u64
	out_eos: b32
	message_parse_step_done_c(
		message,
		&out_format,
		&out_amount,
		&out_rate,
		&out_flush,
		&out_intermediate,
		&out_duration,
		&out_eos,
	)
	return out_format, out_amount, out_rate, out_flush, out_intermediate, out_duration, out_eos
}
message_parse_step_done :: proc {
	message_parse_step_done_c,
	message_parse_step_done_vals,
}
message_parse_step_start_vals :: proc(
	message: ^Message,
) -> (
	b32,
	Format,
	u64,
	c.double,
	b32,
	b32,
) {
	out_active: b32
	out_format: Format
	out_amount: u64
	out_rate: c.double
	out_flush: b32
	out_intermediate: b32
	message_parse_step_start_c(
		message,
		&out_active,
		&out_format,
		&out_amount,
		&out_rate,
		&out_flush,
		&out_intermediate,
	)
	return out_active, out_format, out_amount, out_rate, out_flush, out_intermediate
}
message_parse_step_start :: proc {
	message_parse_step_start_c,
	message_parse_step_start_vals,
}
message_parse_stream_collection_vals :: proc(message: ^Message) -> ^StreamCollection {
	out_collection: ^StreamCollection
	message_parse_stream_collection_c(message, &out_collection)
	return out_collection
}
message_parse_stream_collection :: proc {
	message_parse_stream_collection_c,
	message_parse_stream_collection_vals,
}
message_parse_stream_status_vals :: proc(message: ^Message) -> (StreamStatusType, ^Element) {
	out_type_: StreamStatusType
	out_owner: ^Element
	message_parse_stream_status_c(message, &out_type_, &out_owner)
	return out_type_, out_owner
}
message_parse_stream_status :: proc {
	message_parse_stream_status_c,
	message_parse_stream_status_vals,
}
message_parse_streams_selected_vals :: proc(message: ^Message) -> ^StreamCollection {
	out_collection: ^StreamCollection
	message_parse_streams_selected_c(message, &out_collection)
	return out_collection
}
message_parse_streams_selected :: proc {
	message_parse_streams_selected_c,
	message_parse_streams_selected_vals,
}
message_parse_structure_change_vals :: proc(
	message: ^Message,
) -> (
	StructureChangeType,
	^Element,
	b32,
) {
	out_type_: StructureChangeType
	out_owner: ^Element
	out_busy: b32
	message_parse_structure_change_c(message, &out_type_, &out_owner, &out_busy)
	return out_type_, out_owner, out_busy
}
message_parse_structure_change :: proc {
	message_parse_structure_change_c,
	message_parse_structure_change_vals,
}
message_parse_tag_vals :: proc(message: ^Message) -> ^TagList {
	out_tag_list: ^TagList
	message_parse_tag_c(message, &out_tag_list)
	return out_tag_list
}
message_parse_tag :: proc {
	message_parse_tag_c,
	message_parse_tag_vals,
}
message_parse_toc_vals :: proc(message: ^Message) -> (^Toc, b32) {
	out_toc: ^Toc
	out_updated: b32
	message_parse_toc_c(message, &out_toc, &out_updated)
	return out_toc, out_updated
}
message_parse_toc :: proc {
	message_parse_toc_c,
	message_parse_toc_vals,
}
message_parse_warning_vals :: proc(message: ^Message) -> (^glib.Error, cstring) {
	out_gerror: ^glib.Error
	out_debug: cstring
	message_parse_warning_c(message, &out_gerror, &out_debug)
	return out_gerror, out_debug
}
message_parse_warning :: proc {
	message_parse_warning_c,
	message_parse_warning_vals,
}
message_parse_warning_details_vals :: proc(message: ^Message) -> ^Structure {
	out_structure: ^Structure
	message_parse_warning_details_c(message, &out_structure)
	return out_structure
}
message_parse_warning_details :: proc {
	message_parse_warning_details_c,
	message_parse_warning_details_vals,
}
message_parse_warning_writable_details_vals :: proc(message: ^Message) -> ^Structure {
	out_structure: ^Structure
	message_parse_warning_writable_details_c(message, &out_structure)
	return out_structure
}
message_parse_warning_writable_details :: proc {
	message_parse_warning_writable_details_c,
	message_parse_warning_writable_details_vals,
}
query_find_allocation_meta_vals :: proc(query: ^Query, api: c.size_t) -> (c.uint, bool) {
	out_index: c.uint
	res := query_find_allocation_meta_c(query, api, &out_index)
	return out_index, bool(res)
}
query_find_allocation_meta :: proc {
	query_find_allocation_meta_c,
	query_find_allocation_meta_vals,
}
query_parse_accept_caps_vals :: proc(query: ^Query) -> ^Caps {
	out_caps: ^Caps
	query_parse_accept_caps_c(query, &out_caps)
	return out_caps
}
query_parse_accept_caps :: proc {
	query_parse_accept_caps_c,
	query_parse_accept_caps_vals,
}
query_parse_accept_caps_result_vals :: proc(query: ^Query) -> b32 {
	out_result: b32
	query_parse_accept_caps_result_c(query, &out_result)
	return out_result
}
query_parse_accept_caps_result :: proc {
	query_parse_accept_caps_result_c,
	query_parse_accept_caps_result_vals,
}
query_parse_allocation_vals :: proc(query: ^Query) -> (^Caps, b32) {
	out_caps: ^Caps
	out_need_pool: b32
	query_parse_allocation_c(query, &out_caps, &out_need_pool)
	return out_caps, out_need_pool
}
query_parse_allocation :: proc {
	query_parse_allocation_c,
	query_parse_allocation_vals,
}
query_parse_bitrate_vals :: proc(query: ^Query) -> c.uint {
	out_nominal_bitrate: c.uint
	query_parse_bitrate_c(query, &out_nominal_bitrate)
	return out_nominal_bitrate
}
query_parse_bitrate :: proc {
	query_parse_bitrate_c,
	query_parse_bitrate_vals,
}
query_parse_buffering_percent_vals :: proc(query: ^Query) -> (b32, c.int) {
	out_busy: b32
	out_percent: c.int
	query_parse_buffering_percent_c(query, &out_busy, &out_percent)
	return out_busy, out_percent
}
query_parse_buffering_percent :: proc {
	query_parse_buffering_percent_c,
	query_parse_buffering_percent_vals,
}
query_parse_buffering_range_vals :: proc(query: ^Query) -> (Format, i64, i64, i64) {
	out_format: Format
	out_start: i64
	out_stop: i64
	out_estimated_total: i64
	query_parse_buffering_range_c(query, &out_format, &out_start, &out_stop, &out_estimated_total)
	return out_format, out_start, out_stop, out_estimated_total
}
query_parse_buffering_range :: proc {
	query_parse_buffering_range_c,
	query_parse_buffering_range_vals,
}
query_parse_buffering_stats_vals :: proc(query: ^Query) -> (BufferingMode, c.int, c.int, i64) {
	out_mode: BufferingMode
	out_avg_in: c.int
	out_avg_out: c.int
	out_buffering_left: i64
	query_parse_buffering_stats_c(query, &out_mode, &out_avg_in, &out_avg_out, &out_buffering_left)
	return out_mode, out_avg_in, out_avg_out, out_buffering_left
}
query_parse_buffering_stats :: proc {
	query_parse_buffering_stats_c,
	query_parse_buffering_stats_vals,
}
query_parse_caps_vals :: proc(query: ^Query) -> ^Caps {
	out_filter: ^Caps
	query_parse_caps_c(query, &out_filter)
	return out_filter
}
query_parse_caps :: proc {
	query_parse_caps_c,
	query_parse_caps_vals,
}
query_parse_caps_result_vals :: proc(query: ^Query) -> ^Caps {
	out_caps: ^Caps
	query_parse_caps_result_c(query, &out_caps)
	return out_caps
}
query_parse_caps_result :: proc {
	query_parse_caps_result_c,
	query_parse_caps_result_vals,
}
query_parse_context_vals :: proc(query: ^Query) -> ^Context {
	out_context_: ^Context
	query_parse_context_c(query, &out_context_)
	return out_context_
}
query_parse_context :: proc {
	query_parse_context_c,
	query_parse_context_vals,
}
query_parse_context_type_vals :: proc(query: ^Query) -> (cstring, bool) {
	out_context_type: cstring
	res := query_parse_context_type_c(query, &out_context_type)
	return out_context_type, bool(res)
}
query_parse_context_type :: proc {
	query_parse_context_type_c,
	query_parse_context_type_vals,
}
query_parse_convert_vals :: proc(query: ^Query) -> (Format, i64, Format, i64) {
	out_src_format: Format
	out_src_value: i64
	out_dest_format: Format
	out_dest_value: i64
	query_parse_convert_c(
		query,
		&out_src_format,
		&out_src_value,
		&out_dest_format,
		&out_dest_value,
	)
	return out_src_format, out_src_value, out_dest_format, out_dest_value
}
query_parse_convert :: proc {
	query_parse_convert_c,
	query_parse_convert_vals,
}
query_parse_duration_vals :: proc(query: ^Query) -> (Format, i64) {
	out_format: Format
	out_duration: i64
	query_parse_duration_c(query, &out_format, &out_duration)
	return out_format, out_duration
}
query_parse_duration :: proc {
	query_parse_duration_c,
	query_parse_duration_vals,
}
query_parse_latency_vals :: proc(query: ^Query) -> (b32, ClockTime, ClockTime) {
	out_live: b32
	out_min_latency: ClockTime
	out_max_latency: ClockTime
	query_parse_latency_c(query, &out_live, &out_min_latency, &out_max_latency)
	return out_live, out_min_latency, out_max_latency
}
query_parse_latency :: proc {
	query_parse_latency_c,
	query_parse_latency_vals,
}
query_parse_n_formats_vals :: proc(query: ^Query) -> c.uint {
	out_n_formats: c.uint
	query_parse_n_formats_c(query, &out_n_formats)
	return out_n_formats
}
query_parse_n_formats :: proc {
	query_parse_n_formats_c,
	query_parse_n_formats_vals,
}
query_parse_nth_allocation_meta_vals :: proc(
	query: ^Query,
	index: c.uint,
) -> (
	c.size_t,
	^Structure,
) {
	out_params: ^Structure
	res := query_parse_nth_allocation_meta_c(query, index, &out_params)
	return res, out_params
}
query_parse_nth_allocation_meta :: proc {
	query_parse_nth_allocation_meta_c,
	query_parse_nth_allocation_meta_vals,
}
query_parse_nth_allocation_param_vals :: proc(
	query: ^Query,
	index: c.uint,
) -> (
	^Allocator,
	AllocationParams,
) {
	out_allocator: ^Allocator
	out_params: AllocationParams
	query_parse_nth_allocation_param_c(query, index, &out_allocator, &out_params)
	return out_allocator, out_params
}
query_parse_nth_allocation_param :: proc {
	query_parse_nth_allocation_param_c,
	query_parse_nth_allocation_param_vals,
}
query_parse_nth_allocation_pool_vals :: proc(
	query: ^Query,
	index: c.uint,
) -> (
	^BufferPool,
	c.uint,
	c.uint,
	c.uint,
) {
	out_pool: ^BufferPool
	out_size: c.uint
	out_min_buffers: c.uint
	out_max_buffers: c.uint
	query_parse_nth_allocation_pool_c(
		query,
		index,
		&out_pool,
		&out_size,
		&out_min_buffers,
		&out_max_buffers,
	)
	return out_pool, out_size, out_min_buffers, out_max_buffers
}
query_parse_nth_allocation_pool :: proc {
	query_parse_nth_allocation_pool_c,
	query_parse_nth_allocation_pool_vals,
}
query_parse_nth_buffering_range_vals :: proc(query: ^Query, index: c.uint) -> (i64, i64, bool) {
	out_start: i64
	out_stop: i64
	res := query_parse_nth_buffering_range_c(query, index, &out_start, &out_stop)
	return out_start, out_stop, bool(res)
}
query_parse_nth_buffering_range :: proc {
	query_parse_nth_buffering_range_c,
	query_parse_nth_buffering_range_vals,
}
query_parse_nth_format_vals :: proc(query: ^Query, nth: c.uint) -> Format {
	out_format: Format
	query_parse_nth_format_c(query, nth, &out_format)
	return out_format
}
query_parse_nth_format :: proc {
	query_parse_nth_format_c,
	query_parse_nth_format_vals,
}
query_parse_position_vals :: proc(query: ^Query) -> (Format, i64) {
	out_format: Format
	out_cur: i64
	query_parse_position_c(query, &out_format, &out_cur)
	return out_format, out_cur
}
query_parse_position :: proc {
	query_parse_position_c,
	query_parse_position_vals,
}
query_parse_scheduling_vals :: proc(query: ^Query) -> (SchedulingFlags, c.int, c.int, c.int) {
	out_flags: SchedulingFlags
	out_minsize: c.int
	out_maxsize: c.int
	out_align: c.int
	query_parse_scheduling_c(query, &out_flags, &out_minsize, &out_maxsize, &out_align)
	return out_flags, out_minsize, out_maxsize, out_align
}
query_parse_scheduling :: proc {
	query_parse_scheduling_c,
	query_parse_scheduling_vals,
}
query_parse_seeking_vals :: proc(query: ^Query) -> (Format, b32, i64, i64) {
	out_format: Format
	out_seekable: b32
	out_segment_start: i64
	out_segment_end: i64
	query_parse_seeking_c(query, &out_format, &out_seekable, &out_segment_start, &out_segment_end)
	return out_format, out_seekable, out_segment_start, out_segment_end
}
query_parse_seeking :: proc {
	query_parse_seeking_c,
	query_parse_seeking_vals,
}
query_parse_segment_vals :: proc(query: ^Query) -> (c.double, Format, i64, i64) {
	out_rate: c.double
	out_format: Format
	out_start_value: i64
	out_stop_value: i64
	query_parse_segment_c(query, &out_rate, &out_format, &out_start_value, &out_stop_value)
	return out_rate, out_format, out_start_value, out_stop_value
}
query_parse_segment :: proc {
	query_parse_segment_c,
	query_parse_segment_vals,
}
query_parse_selectable_vals :: proc(query: ^Query) -> b32 {
	out_selectable: b32
	query_parse_selectable_c(query, &out_selectable)
	return out_selectable
}
query_parse_selectable :: proc {
	query_parse_selectable_c,
	query_parse_selectable_vals,
}
query_parse_uri_vals :: proc(query: ^Query) -> cstring {
	out_uri: cstring
	query_parse_uri_c(query, &out_uri)
	return out_uri
}
query_parse_uri :: proc {
	query_parse_uri_c,
	query_parse_uri_vals,
}
query_parse_uri_redirection_vals :: proc(query: ^Query) -> cstring {
	out_uri: cstring
	query_parse_uri_redirection_c(query, &out_uri)
	return out_uri
}
query_parse_uri_redirection :: proc {
	query_parse_uri_redirection_c,
	query_parse_uri_redirection_vals,
}
query_parse_uri_redirection_permanent_vals :: proc(query: ^Query) -> b32 {
	out_permanent: b32
	query_parse_uri_redirection_permanent_c(query, &out_permanent)
	return out_permanent
}
query_parse_uri_redirection_permanent :: proc {
	query_parse_uri_redirection_permanent_c,
	query_parse_uri_redirection_permanent_vals,
}
query_set_formatsv_slice :: proc(query: ^Query, formats: []Format) {
	query_set_formatsv_c(query, c.int(len(formats)), raw_data(formats))
}
query_set_formatsv :: proc {
	query_set_formatsv_c,
	query_set_formatsv_slice,
}
segment_clip_vals :: proc(
	segment: ^Segment,
	format: Format,
	start: u64,
	stop: u64,
) -> (
	u64,
	u64,
	bool,
) {
	out_clip_start: u64
	out_clip_stop: u64
	res := segment_clip_c(segment, format, start, stop, &out_clip_start, &out_clip_stop)
	return out_clip_start, out_clip_stop, bool(res)
}
segment_clip :: proc {
	segment_clip_c,
	segment_clip_vals,
}
segment_do_seek_vals :: proc(
	segment: ^Segment,
	rate: c.double,
	format: Format,
	flags: SeekFlags,
	start_type: SeekType,
	start: u64,
	stop_type: SeekType,
	stop: u64,
) -> (
	b32,
	bool,
) {
	out_update: b32
	res := segment_do_seek_c(
		segment,
		rate,
		format,
		flags,
		start_type,
		start,
		stop_type,
		stop,
		&out_update,
	)
	return out_update, bool(res)
}
segment_do_seek :: proc {
	segment_do_seek_c,
	segment_do_seek_vals,
}
segment_position_from_running_time_full_vals :: proc(
	segment: ^Segment,
	format: Format,
	running_time: u64,
) -> (
	c.int,
	u64,
) {
	out_position: u64
	res := segment_position_from_running_time_full_c(segment, format, running_time, &out_position)
	return res, out_position
}
segment_position_from_running_time_full :: proc {
	segment_position_from_running_time_full_c,
	segment_position_from_running_time_full_vals,
}
segment_position_from_stream_time_full_vals :: proc(
	segment: ^Segment,
	format: Format,
	stream_time: u64,
) -> (
	c.int,
	u64,
) {
	out_position: u64
	res := segment_position_from_stream_time_full_c(segment, format, stream_time, &out_position)
	return res, out_position
}
segment_position_from_stream_time_full :: proc {
	segment_position_from_stream_time_full_c,
	segment_position_from_stream_time_full_vals,
}
segment_to_running_time_full_vals :: proc(
	segment: ^Segment,
	format: Format,
	position: u64,
) -> (
	c.int,
	u64,
) {
	out_running_time: u64
	res := segment_to_running_time_full_c(segment, format, position, &out_running_time)
	return res, out_running_time
}
segment_to_running_time_full :: proc {
	segment_to_running_time_full_c,
	segment_to_running_time_full_vals,
}
segment_to_stream_time_full_vals :: proc(
	segment: ^Segment,
	format: Format,
	position: u64,
) -> (
	c.int,
	u64,
) {
	out_stream_time: u64
	res := segment_to_stream_time_full_c(segment, format, position, &out_stream_time)
	return res, out_stream_time
}
segment_to_stream_time_full :: proc {
	segment_to_stream_time_full_c,
	segment_to_stream_time_full_vals,
}
structure_from_string_vals :: proc(string_: cstring) -> (^Structure, cstring) {
	out_end: cstring
	res := structure_from_string_c(string_, &out_end)
	return res, out_end
}
structure_from_string :: proc {
	structure_from_string_c,
	structure_from_string_vals,
}
structure_get_array_vals :: proc(
	structure: ^Structure,
	fieldname: cstring,
) -> (
	^gobject.ValueArray,
	bool,
) {
	out_array: ^gobject.ValueArray
	res := structure_get_array_c(structure, fieldname, &out_array)
	return out_array, bool(res)
}
structure_get_array :: proc {
	structure_get_array_c,
	structure_get_array_vals,
}
structure_get_boolean_vals :: proc(structure: ^Structure, fieldname: cstring) -> (b32, bool) {
	out_value: b32
	res := structure_get_boolean_c(structure, fieldname, &out_value)
	return out_value, bool(res)
}
structure_get_boolean :: proc {
	structure_get_boolean_c,
	structure_get_boolean_vals,
}
structure_get_caps_vals :: proc(structure: ^Structure, fieldname: cstring) -> (^Caps, bool) {
	out_caps: ^Caps
	res := structure_get_caps_c(structure, fieldname, &out_caps)
	return out_caps, bool(res)
}
structure_get_caps :: proc {
	structure_get_caps_c,
	structure_get_caps_vals,
}
structure_get_clock_time_vals :: proc(
	structure: ^Structure,
	fieldname: cstring,
) -> (
	ClockTime,
	bool,
) {
	out_value: ClockTime
	res := structure_get_clock_time_c(structure, fieldname, &out_value)
	return out_value, bool(res)
}
structure_get_clock_time :: proc {
	structure_get_clock_time_c,
	structure_get_clock_time_vals,
}
structure_get_date_vals :: proc(structure: ^Structure, fieldname: cstring) -> (^glib.Date, bool) {
	out_value: ^glib.Date
	res := structure_get_date_c(structure, fieldname, &out_value)
	return out_value, bool(res)
}
structure_get_date :: proc {
	structure_get_date_c,
	structure_get_date_vals,
}
structure_get_date_time_vals :: proc(
	structure: ^Structure,
	fieldname: cstring,
) -> (
	^DateTime,
	bool,
) {
	out_value: ^DateTime
	res := structure_get_date_time_c(structure, fieldname, &out_value)
	return out_value, bool(res)
}
structure_get_date_time :: proc {
	structure_get_date_time_c,
	structure_get_date_time_vals,
}
structure_get_double_vals :: proc(structure: ^Structure, fieldname: cstring) -> (c.double, bool) {
	out_value: c.double
	res := structure_get_double_c(structure, fieldname, &out_value)
	return out_value, bool(res)
}
structure_get_double :: proc {
	structure_get_double_c,
	structure_get_double_vals,
}
structure_get_enum_vals :: proc(
	structure: ^Structure,
	fieldname: cstring,
	enumtype: c.size_t,
) -> (
	c.int,
	bool,
) {
	out_value: c.int
	res := structure_get_enum_c(structure, fieldname, enumtype, &out_value)
	return out_value, bool(res)
}
structure_get_enum :: proc {
	structure_get_enum_c,
	structure_get_enum_vals,
}
structure_get_flags_vals :: proc(
	structure: ^Structure,
	fieldname: cstring,
	flags_type: c.size_t,
) -> (
	c.uint,
	bool,
) {
	out_value: c.uint
	res := structure_get_flags_c(structure, fieldname, flags_type, &out_value)
	return out_value, bool(res)
}
structure_get_flags :: proc {
	structure_get_flags_c,
	structure_get_flags_vals,
}
structure_get_flagset_vals :: proc(
	structure: ^Structure,
	fieldname: cstring,
) -> (
	c.uint,
	c.uint,
	bool,
) {
	out_value_flags: c.uint
	out_value_mask: c.uint
	res := structure_get_flagset_c(structure, fieldname, &out_value_flags, &out_value_mask)
	return out_value_flags, out_value_mask, bool(res)
}
structure_get_flagset :: proc {
	structure_get_flagset_c,
	structure_get_flagset_vals,
}
structure_get_fraction_vals :: proc(
	structure: ^Structure,
	fieldname: cstring,
) -> (
	c.int,
	c.int,
	bool,
) {
	out_value_numerator: c.int
	out_value_denominator: c.int
	res := structure_get_fraction_c(
		structure,
		fieldname,
		&out_value_numerator,
		&out_value_denominator,
	)
	return out_value_numerator, out_value_denominator, bool(res)
}
structure_get_fraction :: proc {
	structure_get_fraction_c,
	structure_get_fraction_vals,
}
structure_get_int_vals :: proc(structure: ^Structure, fieldname: cstring) -> (c.int, bool) {
	out_value: c.int
	res := structure_get_int_c(structure, fieldname, &out_value)
	return out_value, bool(res)
}
structure_get_int :: proc {
	structure_get_int_c,
	structure_get_int_vals,
}
structure_get_int64_vals :: proc(structure: ^Structure, fieldname: cstring) -> (i64, bool) {
	out_value: i64
	res := structure_get_int64_c(structure, fieldname, &out_value)
	return out_value, bool(res)
}
structure_get_int64 :: proc {
	structure_get_int64_c,
	structure_get_int64_vals,
}
structure_get_list_vals :: proc(
	structure: ^Structure,
	fieldname: cstring,
) -> (
	^gobject.ValueArray,
	bool,
) {
	out_array: ^gobject.ValueArray
	res := structure_get_list_c(structure, fieldname, &out_array)
	return out_array, bool(res)
}
structure_get_list :: proc {
	structure_get_list_c,
	structure_get_list_vals,
}
structure_get_uint_vals :: proc(structure: ^Structure, fieldname: cstring) -> (c.uint, bool) {
	out_value: c.uint
	res := structure_get_uint_c(structure, fieldname, &out_value)
	return out_value, bool(res)
}
structure_get_uint :: proc {
	structure_get_uint_c,
	structure_get_uint_vals,
}
structure_get_uint64_vals :: proc(structure: ^Structure, fieldname: cstring) -> (u64, bool) {
	out_value: u64
	res := structure_get_uint64_c(structure, fieldname, &out_value)
	return out_value, bool(res)
}
structure_get_uint64 :: proc {
	structure_get_uint64_c,
	structure_get_uint64_vals,
}
tag_list_get_boolean_vals :: proc(list: ^TagList, tag: cstring) -> (b32, bool) {
	out_value: b32
	res := tag_list_get_boolean_c(list, tag, &out_value)
	return out_value, bool(res)
}
tag_list_get_boolean :: proc {
	tag_list_get_boolean_c,
	tag_list_get_boolean_vals,
}
tag_list_get_boolean_index_vals :: proc(
	list: ^TagList,
	tag: cstring,
	index: c.uint,
) -> (
	b32,
	bool,
) {
	out_value: b32
	res := tag_list_get_boolean_index_c(list, tag, index, &out_value)
	return out_value, bool(res)
}
tag_list_get_boolean_index :: proc {
	tag_list_get_boolean_index_c,
	tag_list_get_boolean_index_vals,
}
tag_list_get_date_vals :: proc(list: ^TagList, tag: cstring) -> (^glib.Date, bool) {
	out_value: ^glib.Date
	res := tag_list_get_date_c(list, tag, &out_value)
	return out_value, bool(res)
}
tag_list_get_date :: proc {
	tag_list_get_date_c,
	tag_list_get_date_vals,
}
tag_list_get_date_index_vals :: proc(
	list: ^TagList,
	tag: cstring,
	index: c.uint,
) -> (
	^glib.Date,
	bool,
) {
	out_value: ^glib.Date
	res := tag_list_get_date_index_c(list, tag, index, &out_value)
	return out_value, bool(res)
}
tag_list_get_date_index :: proc {
	tag_list_get_date_index_c,
	tag_list_get_date_index_vals,
}
tag_list_get_date_time_vals :: proc(list: ^TagList, tag: cstring) -> (^DateTime, bool) {
	out_value: ^DateTime
	res := tag_list_get_date_time_c(list, tag, &out_value)
	return out_value, bool(res)
}
tag_list_get_date_time :: proc {
	tag_list_get_date_time_c,
	tag_list_get_date_time_vals,
}
tag_list_get_date_time_index_vals :: proc(
	list: ^TagList,
	tag: cstring,
	index: c.uint,
) -> (
	^DateTime,
	bool,
) {
	out_value: ^DateTime
	res := tag_list_get_date_time_index_c(list, tag, index, &out_value)
	return out_value, bool(res)
}
tag_list_get_date_time_index :: proc {
	tag_list_get_date_time_index_c,
	tag_list_get_date_time_index_vals,
}
tag_list_get_double_vals :: proc(list: ^TagList, tag: cstring) -> (c.double, bool) {
	out_value: c.double
	res := tag_list_get_double_c(list, tag, &out_value)
	return out_value, bool(res)
}
tag_list_get_double :: proc {
	tag_list_get_double_c,
	tag_list_get_double_vals,
}
tag_list_get_double_index_vals :: proc(
	list: ^TagList,
	tag: cstring,
	index: c.uint,
) -> (
	c.double,
	bool,
) {
	out_value: c.double
	res := tag_list_get_double_index_c(list, tag, index, &out_value)
	return out_value, bool(res)
}
tag_list_get_double_index :: proc {
	tag_list_get_double_index_c,
	tag_list_get_double_index_vals,
}
tag_list_get_float_vals :: proc(list: ^TagList, tag: cstring) -> (c.float, bool) {
	out_value: c.float
	res := tag_list_get_float_c(list, tag, &out_value)
	return out_value, bool(res)
}
tag_list_get_float :: proc {
	tag_list_get_float_c,
	tag_list_get_float_vals,
}
tag_list_get_float_index_vals :: proc(
	list: ^TagList,
	tag: cstring,
	index: c.uint,
) -> (
	c.float,
	bool,
) {
	out_value: c.float
	res := tag_list_get_float_index_c(list, tag, index, &out_value)
	return out_value, bool(res)
}
tag_list_get_float_index :: proc {
	tag_list_get_float_index_c,
	tag_list_get_float_index_vals,
}
tag_list_get_int_vals :: proc(list: ^TagList, tag: cstring) -> (c.int, bool) {
	out_value: c.int
	res := tag_list_get_int_c(list, tag, &out_value)
	return out_value, bool(res)
}
tag_list_get_int :: proc {
	tag_list_get_int_c,
	tag_list_get_int_vals,
}
tag_list_get_int64_vals :: proc(list: ^TagList, tag: cstring) -> (i64, bool) {
	out_value: i64
	res := tag_list_get_int64_c(list, tag, &out_value)
	return out_value, bool(res)
}
tag_list_get_int64 :: proc {
	tag_list_get_int64_c,
	tag_list_get_int64_vals,
}
tag_list_get_int64_index_vals :: proc(list: ^TagList, tag: cstring, index: c.uint) -> (i64, bool) {
	out_value: i64
	res := tag_list_get_int64_index_c(list, tag, index, &out_value)
	return out_value, bool(res)
}
tag_list_get_int64_index :: proc {
	tag_list_get_int64_index_c,
	tag_list_get_int64_index_vals,
}
tag_list_get_int_index_vals :: proc(list: ^TagList, tag: cstring, index: c.uint) -> (c.int, bool) {
	out_value: c.int
	res := tag_list_get_int_index_c(list, tag, index, &out_value)
	return out_value, bool(res)
}
tag_list_get_int_index :: proc {
	tag_list_get_int_index_c,
	tag_list_get_int_index_vals,
}
tag_list_get_sample_vals :: proc(list: ^TagList, tag: cstring) -> (^Sample, bool) {
	out_sample: ^Sample
	res := tag_list_get_sample_c(list, tag, &out_sample)
	return out_sample, bool(res)
}
tag_list_get_sample :: proc {
	tag_list_get_sample_c,
	tag_list_get_sample_vals,
}
tag_list_get_sample_index_vals :: proc(
	list: ^TagList,
	tag: cstring,
	index: c.uint,
) -> (
	^Sample,
	bool,
) {
	out_sample: ^Sample
	res := tag_list_get_sample_index_c(list, tag, index, &out_sample)
	return out_sample, bool(res)
}
tag_list_get_sample_index :: proc {
	tag_list_get_sample_index_c,
	tag_list_get_sample_index_vals,
}
tag_list_get_string_vals :: proc(list: ^TagList, tag: cstring) -> (cstring, bool) {
	out_value: cstring
	res := tag_list_get_string_c(list, tag, &out_value)
	return out_value, bool(res)
}
tag_list_get_string :: proc {
	tag_list_get_string_c,
	tag_list_get_string_vals,
}
tag_list_get_string_index_vals :: proc(
	list: ^TagList,
	tag: cstring,
	index: c.uint,
) -> (
	cstring,
	bool,
) {
	out_value: cstring
	res := tag_list_get_string_index_c(list, tag, index, &out_value)
	return out_value, bool(res)
}
tag_list_get_string_index :: proc {
	tag_list_get_string_index_c,
	tag_list_get_string_index_vals,
}
tag_list_get_uint_vals :: proc(list: ^TagList, tag: cstring) -> (c.uint, bool) {
	out_value: c.uint
	res := tag_list_get_uint_c(list, tag, &out_value)
	return out_value, bool(res)
}
tag_list_get_uint :: proc {
	tag_list_get_uint_c,
	tag_list_get_uint_vals,
}
tag_list_get_uint64_vals :: proc(list: ^TagList, tag: cstring) -> (u64, bool) {
	out_value: u64
	res := tag_list_get_uint64_c(list, tag, &out_value)
	return out_value, bool(res)
}
tag_list_get_uint64 :: proc {
	tag_list_get_uint64_c,
	tag_list_get_uint64_vals,
}
tag_list_get_uint64_index_vals :: proc(
	list: ^TagList,
	tag: cstring,
	index: c.uint,
) -> (
	u64,
	bool,
) {
	out_value: u64
	res := tag_list_get_uint64_index_c(list, tag, index, &out_value)
	return out_value, bool(res)
}
tag_list_get_uint64_index :: proc {
	tag_list_get_uint64_index_c,
	tag_list_get_uint64_index_vals,
}
tag_list_get_uint_index_vals :: proc(
	list: ^TagList,
	tag: cstring,
	index: c.uint,
) -> (
	c.uint,
	bool,
) {
	out_value: c.uint
	res := tag_list_get_uint_index_c(list, tag, index, &out_value)
	return out_value, bool(res)
}
tag_list_get_uint_index :: proc {
	tag_list_get_uint_index_c,
	tag_list_get_uint_index_vals,
}
tag_list_peek_string_index_vals :: proc(
	list: ^TagList,
	tag: cstring,
	index: c.uint,
) -> (
	cstring,
	bool,
) {
	out_value: cstring
	res := tag_list_peek_string_index_c(list, tag, index, &out_value)
	return out_value, bool(res)
}
tag_list_peek_string_index :: proc {
	tag_list_peek_string_index_c,
	tag_list_peek_string_index_vals,
}
toc_entry_get_loop_vals :: proc(entry: ^TocEntry) -> (TocLoopType, c.int, bool) {
	out_loop_type: TocLoopType
	out_repeat_count: c.int
	res := toc_entry_get_loop_c(entry, &out_loop_type, &out_repeat_count)
	return out_loop_type, out_repeat_count, bool(res)
}
toc_entry_get_loop :: proc {
	toc_entry_get_loop_c,
	toc_entry_get_loop_vals,
}
toc_entry_get_start_stop_times_vals :: proc(entry: ^TocEntry) -> (i64, i64, bool) {
	out_start: i64
	out_stop: i64
	res := toc_entry_get_start_stop_times_c(entry, &out_start, &out_stop)
	return out_start, out_stop, bool(res)
}
toc_entry_get_start_stop_times :: proc {
	toc_entry_get_start_stop_times_c,
	toc_entry_get_start_stop_times_vals,
}
type_find_peek_out_slice :: proc(find: ^TypeFind, offset: i64) -> []u8 {
	out_len: c.uint
	ptr := type_find_peek_c(find, offset, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
type_find_peek :: proc {
	type_find_peek_c,
	type_find_peek_out_slice,
}
buffer_pool_acquire_buffer_vals :: proc(
	pool: ^BufferPool,
	params: ^BufferPoolAcquireParams,
) -> (
	FlowReturn,
	^Buffer,
) {
	out_buffer: ^Buffer
	res := buffer_pool_acquire_buffer_c(pool, &out_buffer, params)
	return res, out_buffer
}
buffer_pool_acquire_buffer :: proc {
	buffer_pool_acquire_buffer_c,
	buffer_pool_acquire_buffer_vals,
}
buffer_pool_config_get_allocator_vals :: proc(
	config: ^Structure,
) -> (
	^Allocator,
	AllocationParams,
	bool,
) {
	out_allocator: ^Allocator
	out_params: AllocationParams
	res := buffer_pool_config_get_allocator_c(config, &out_allocator, &out_params)
	return out_allocator, out_params, bool(res)
}
buffer_pool_config_get_allocator :: proc {
	buffer_pool_config_get_allocator_c,
	buffer_pool_config_get_allocator_vals,
}
buffer_pool_config_get_params_vals :: proc(
	config: ^Structure,
) -> (
	^Caps,
	c.uint,
	c.uint,
	c.uint,
	bool,
) {
	out_caps: ^Caps
	out_size: c.uint
	out_min_buffers: c.uint
	out_max_buffers: c.uint
	res := buffer_pool_config_get_params_c(
		config,
		&out_caps,
		&out_size,
		&out_min_buffers,
		&out_max_buffers,
	)
	return out_caps, out_size, out_min_buffers, out_max_buffers, bool(res)
}
buffer_pool_config_get_params :: proc {
	buffer_pool_config_get_params_c,
	buffer_pool_config_get_params_vals,
}
bus_get_pollfd_vals :: proc(bus: ^Bus) -> glib.PollFD {
	out_fd: glib.PollFD
	bus_get_pollfd_c(bus, &out_fd)
	return out_fd
}
bus_get_pollfd :: proc {
	bus_get_pollfd_c,
	bus_get_pollfd_vals,
}
clock_add_observation_vals :: proc(
	clock: ^Clock,
	observation_internal: ClockTime,
	observation_external: ClockTime,
) -> (
	c.double,
	bool,
) {
	out_r_squared: c.double
	res := clock_add_observation_c(
		clock,
		observation_internal,
		observation_external,
		&out_r_squared,
	)
	return out_r_squared, bool(res)
}
clock_add_observation :: proc {
	clock_add_observation_c,
	clock_add_observation_vals,
}
clock_add_observation_unapplied_vals :: proc(
	clock: ^Clock,
	observation_internal: ClockTime,
	observation_external: ClockTime,
) -> (
	c.double,
	ClockTime,
	ClockTime,
	ClockTime,
	ClockTime,
	bool,
) {
	out_r_squared: c.double
	out_internal: ClockTime
	out_external: ClockTime
	out_rate_num: ClockTime
	out_rate_denom: ClockTime
	res := clock_add_observation_unapplied_c(
		clock,
		observation_internal,
		observation_external,
		&out_r_squared,
		&out_internal,
		&out_external,
		&out_rate_num,
		&out_rate_denom,
	)
	return out_r_squared, out_internal, out_external, out_rate_num, out_rate_denom, bool(res)
}
clock_add_observation_unapplied :: proc {
	clock_add_observation_unapplied_c,
	clock_add_observation_unapplied_vals,
}
clock_get_calibration_vals :: proc(clock: ^Clock) -> (ClockTime, ClockTime, ClockTime, ClockTime) {
	out_internal: ClockTime
	out_external: ClockTime
	out_rate_num: ClockTime
	out_rate_denom: ClockTime
	clock_get_calibration_c(clock, &out_internal, &out_external, &out_rate_num, &out_rate_denom)
	return out_internal, out_external, out_rate_num, out_rate_denom
}
clock_get_calibration :: proc {
	clock_get_calibration_c,
	clock_get_calibration_vals,
}
clock_id_wait_vals :: proc(id: ClockID) -> (ClockReturn, ClockTimeDiff) {
	out_jitter: ClockTimeDiff
	res := clock_id_wait_c(id, &out_jitter)
	return res, out_jitter
}
clock_id_wait :: proc {
	clock_id_wait_c,
	clock_id_wait_vals,
}
control_binding_get_g_value_array_slice :: proc(
	binding: ^ControlBinding,
	timestamp: ClockTime,
	interval: ClockTime,
	values: []gobject.Value,
) -> b32 {
	return control_binding_get_g_value_array_c(
		binding,
		timestamp,
		interval,
		c.uint(len(values)),
		raw_data(values),
	)
}
control_binding_get_g_value_array :: proc {
	control_binding_get_g_value_array_c,
	control_binding_get_g_value_array_slice,
}
control_source_get_value_vals :: proc(
	self: ^ControlSource,
	timestamp: ClockTime,
) -> (
	c.double,
	bool,
) {
	out_value: c.double
	res := control_source_get_value_c(self, timestamp, &out_value)
	return out_value, bool(res)
}
control_source_get_value :: proc {
	control_source_get_value_c,
	control_source_get_value_vals,
}
control_source_get_value_array_slice :: proc(
	self: ^ControlSource,
	timestamp: ClockTime,
	interval: ClockTime,
	values: []c.double,
) -> b32 {
	return control_source_get_value_array_c(
		self,
		timestamp,
		interval,
		c.uint(len(values)),
		raw_data(values),
	)
}
control_source_get_value_array :: proc {
	control_source_get_value_array_c,
	control_source_get_value_array_slice,
}
device_has_classesv_strings :: proc(
	device: ^Device,
	classes: []string,
	allocator := context.allocator,
) -> b32 {
	_cv_0 := glib.cstrv(classes, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	return device_has_classesv_c(device, _cv_0)
}
device_has_classesv :: proc {
	device_has_classesv_c,
	device_has_classesv_strings,
}
device_provider_factory_has_classesv_strings :: proc(
	factory: ^DeviceProviderFactory,
	classes: []string,
	allocator := context.allocator,
) -> b32 {
	_cv_0 := glib.cstrv(classes, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	return device_provider_factory_has_classesv_c(factory, _cv_0)
}
device_provider_factory_has_classesv :: proc {
	device_provider_factory_has_classesv_c,
	device_provider_factory_has_classesv_strings,
}
element_get_state_vals :: proc(
	element: ^Element,
	timeout: ClockTime,
) -> (
	StateChangeReturn,
	State,
	State,
) {
	out_state: State
	out_pending: State
	res := element_get_state_c(element, &out_state, &out_pending, timeout)
	return res, out_state, out_pending
}
element_get_state :: proc {
	element_get_state_c,
	element_get_state_vals,
}
element_query_convert_vals :: proc(
	element: ^Element,
	src_format: Format,
	src_val: i64,
	dest_format: Format,
) -> (
	i64,
	bool,
) {
	out_dest_val: i64
	res := element_query_convert_c(element, src_format, src_val, dest_format, &out_dest_val)
	return out_dest_val, bool(res)
}
element_query_convert :: proc {
	element_query_convert_c,
	element_query_convert_vals,
}
element_query_duration_vals :: proc(element: ^Element, format: Format) -> (i64, bool) {
	out_duration: i64
	res := element_query_duration_c(element, format, &out_duration)
	return out_duration, bool(res)
}
element_query_duration :: proc {
	element_query_duration_c,
	element_query_duration_vals,
}
element_query_position_vals :: proc(element: ^Element, format: Format) -> (i64, bool) {
	out_cur: i64
	res := element_query_position_c(element, format, &out_cur)
	return out_cur, bool(res)
}
element_query_position :: proc {
	element_query_position_c,
	element_query_position_vals,
}
element_make_from_uri_err :: proc(
	type_: URIType,
	uri: cstring,
	elementname: cstring,
) -> (
	^Element,
	^glib.Error,
) {
	err: ^glib.Error
	res := element_make_from_uri_c(type_, uri, elementname, &err)
	return res, err
}
element_make_from_uri :: proc {
	element_make_from_uri_c,
	element_make_from_uri_err,
}
element_factory_create_with_properties_strings :: proc(
	factory: ^ElementFactory,
	n: c.uint,
	names: []string,
	values: [^]gobject.Value,
	allocator := context.allocator,
) -> ^Element {
	_cv_1 := glib.cstrv(names, allocator)
	defer glib.cstrv_free(_cv_1, allocator)
	return element_factory_create_with_properties_c(factory, n, _cv_1, values)
}
element_factory_create_with_properties :: proc {
	element_factory_create_with_properties_c,
	element_factory_create_with_properties_strings,
}
element_factory_make_with_properties_strings :: proc(
	factoryname: cstring,
	n: c.uint,
	names: []string,
	values: [^]gobject.Value,
	allocator := context.allocator,
) -> ^Element {
	_cv_2 := glib.cstrv(names, allocator)
	defer glib.cstrv_free(_cv_2, allocator)
	return element_factory_make_with_properties_c(factoryname, n, _cv_2, values)
}
element_factory_make_with_properties :: proc {
	element_factory_make_with_properties_c,
	element_factory_make_with_properties_strings,
}
object_get_g_value_array_slice :: proc(
	object: ^Object,
	property_name: cstring,
	timestamp: ClockTime,
	interval: ClockTime,
	values: []gobject.Value,
) -> b32 {
	return object_get_g_value_array_c(
		object,
		property_name,
		timestamp,
		interval,
		c.uint(len(values)),
		raw_data(values),
	)
}
object_get_g_value_array :: proc {
	object_get_g_value_array_c,
	object_get_g_value_array_slice,
}
object_default_deep_notify_strings :: proc(
	object: ^gobject.Object,
	orig: ^Object,
	pspec: ^gobject.ParamSpec,
	excluded_props: []string,
	allocator := context.allocator,
) {
	_cv_3 := glib.cstrv(excluded_props, allocator)
	defer glib.cstrv_free(_cv_3, allocator)
	object_default_deep_notify_c(object, orig, pspec, _cv_3)
}
object_default_deep_notify :: proc {
	object_default_deep_notify_c,
	object_default_deep_notify_strings,
}
pad_get_range_vals :: proc(pad: ^Pad, offset: u64, size: c.uint) -> (FlowReturn, ^Buffer) {
	out_buffer: ^Buffer
	res := pad_get_range_c(pad, offset, size, &out_buffer)
	return res, out_buffer
}
pad_get_range :: proc {
	pad_get_range_c,
	pad_get_range_vals,
}
pad_peer_query_convert_vals :: proc(
	pad: ^Pad,
	src_format: Format,
	src_val: i64,
	dest_format: Format,
) -> (
	i64,
	bool,
) {
	out_dest_val: i64
	res := pad_peer_query_convert_c(pad, src_format, src_val, dest_format, &out_dest_val)
	return out_dest_val, bool(res)
}
pad_peer_query_convert :: proc {
	pad_peer_query_convert_c,
	pad_peer_query_convert_vals,
}
pad_peer_query_duration_vals :: proc(pad: ^Pad, format: Format) -> (i64, bool) {
	out_duration: i64
	res := pad_peer_query_duration_c(pad, format, &out_duration)
	return out_duration, bool(res)
}
pad_peer_query_duration :: proc {
	pad_peer_query_duration_c,
	pad_peer_query_duration_vals,
}
pad_peer_query_position_vals :: proc(pad: ^Pad, format: Format) -> (i64, bool) {
	out_cur: i64
	res := pad_peer_query_position_c(pad, format, &out_cur)
	return out_cur, bool(res)
}
pad_peer_query_position :: proc {
	pad_peer_query_position_c,
	pad_peer_query_position_vals,
}
pad_pull_range_vals :: proc(pad: ^Pad, offset: u64, size: c.uint) -> (FlowReturn, ^Buffer) {
	out_buffer: ^Buffer
	res := pad_pull_range_c(pad, offset, size, &out_buffer)
	return res, out_buffer
}
pad_pull_range :: proc {
	pad_pull_range_c,
	pad_pull_range_vals,
}
pad_query_convert_vals :: proc(
	pad: ^Pad,
	src_format: Format,
	src_val: i64,
	dest_format: Format,
) -> (
	i64,
	bool,
) {
	out_dest_val: i64
	res := pad_query_convert_c(pad, src_format, src_val, dest_format, &out_dest_val)
	return out_dest_val, bool(res)
}
pad_query_convert :: proc {
	pad_query_convert_c,
	pad_query_convert_vals,
}
pad_query_duration_vals :: proc(pad: ^Pad, format: Format) -> (i64, bool) {
	out_duration: i64
	res := pad_query_duration_c(pad, format, &out_duration)
	return out_duration, bool(res)
}
pad_query_duration :: proc {
	pad_query_duration_c,
	pad_query_duration_vals,
}
pad_query_position_vals :: proc(pad: ^Pad, format: Format) -> (i64, bool) {
	out_cur: i64
	res := pad_query_position_c(pad, format, &out_cur)
	return out_cur, bool(res)
}
pad_query_position :: proc {
	pad_query_position_c,
	pad_query_position_vals,
}
plugin_add_dependency_strings :: proc(
	plugin: ^Plugin,
	env_vars: []string,
	paths: []string,
	names: []string,
	flags: PluginDependencyFlags,
	allocator := context.allocator,
) {
	_cv_0 := glib.cstrv(env_vars, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	_cv_1 := glib.cstrv(paths, allocator)
	defer glib.cstrv_free(_cv_1, allocator)
	_cv_2 := glib.cstrv(names, allocator)
	defer glib.cstrv_free(_cv_2, allocator)
	plugin_add_dependency_c(plugin, _cv_0, _cv_1, _cv_2, flags)
}
plugin_add_dependency :: proc {
	plugin_add_dependency_c,
	plugin_add_dependency_strings,
}
plugin_load_file_err :: proc(filename: cstring) -> (^Plugin, ^glib.Error) {
	err: ^glib.Error
	res := plugin_load_file_c(filename, &err)
	return res, err
}
plugin_load_file :: proc {
	plugin_load_file_c,
	plugin_load_file_err,
}
proxy_pad_getrange_default_vals :: proc(
	pad: ^Pad,
	parent: ^Object,
	offset: u64,
	size: c.uint,
) -> (
	FlowReturn,
	^Buffer,
) {
	out_buffer: ^Buffer
	res := proxy_pad_getrange_default_c(pad, parent, offset, size, &out_buffer)
	return res, out_buffer
}
proxy_pad_getrange_default :: proc {
	proxy_pad_getrange_default_c,
	proxy_pad_getrange_default_vals,
}
task_pool_prepare_err :: proc(pool: ^TaskPool) -> ^glib.Error {
	err: ^glib.Error
	task_pool_prepare_c(pool, &err)
	return err
}
task_pool_prepare :: proc {
	task_pool_prepare_c,
	task_pool_prepare_err,
}
task_pool_push_err :: proc(
	pool: ^TaskPool,
	func: TaskPoolFunction,
	user_data: rawptr,
) -> (
	rawptr,
	^glib.Error,
) {
	err: ^glib.Error
	res := task_pool_push_c(pool, func, user_data, &err)
	return res, err
}
task_pool_push :: proc {
	task_pool_push_c,
	task_pool_push_err,
}
value_list_concat_vals :: proc(value1: ^gobject.Value, value2: ^gobject.Value) -> gobject.Value {
	out_dest: gobject.Value
	value_list_concat_c(&out_dest, value1, value2)
	return out_dest
}
value_list_concat :: proc {
	value_list_concat_c,
	value_list_concat_vals,
}
value_list_merge_vals :: proc(value1: ^gobject.Value, value2: ^gobject.Value) -> gobject.Value {
	out_dest: gobject.Value
	value_list_merge_c(&out_dest, value1, value2)
	return out_dest
}
value_list_merge :: proc {
	value_list_merge_c,
	value_list_merge_vals,
}
value_unique_list_concat_vals :: proc(
	value1: ^gobject.Value,
	value2: ^gobject.Value,
) -> gobject.Value {
	out_dest: gobject.Value
	value_unique_list_concat_c(&out_dest, value1, value2)
	return out_dest
}
value_unique_list_concat :: proc {
	value_unique_list_concat_c,
	value_unique_list_concat_vals,
}
child_proxy_get_property_vals :: proc(object: ^ChildProxy, name: cstring) -> gobject.Value {
	out_value: gobject.Value
	child_proxy_get_property_c(object, name, &out_value)
	return out_value
}
child_proxy_get_property :: proc {
	child_proxy_get_property_c,
	child_proxy_get_property_vals,
}
child_proxy_lookup_vals :: proc(
	object: ^ChildProxy,
	name: cstring,
) -> (
	^gobject.Object,
	^gobject.ParamSpec,
	bool,
) {
	out_target: ^gobject.Object
	out_pspec: ^gobject.ParamSpec
	res := child_proxy_lookup_c(object, name, &out_target, &out_pspec)
	return out_target, out_pspec, bool(res)
}
child_proxy_lookup :: proc {
	child_proxy_lookup_c,
	child_proxy_lookup_vals,
}
preset_get_meta_vals :: proc(preset: ^Preset, name: cstring, tag: cstring) -> (cstring, bool) {
	out_value: cstring
	res := preset_get_meta_c(preset, name, tag, &out_value)
	return out_value, bool(res)
}
preset_get_meta :: proc {
	preset_get_meta_c,
	preset_get_meta_vals,
}
uri_handler_set_uri_err :: proc(handler: ^URIHandler, uri: cstring) -> (b32, ^glib.Error) {
	err: ^glib.Error
	res := uri_handler_set_uri_c(handler, uri, &err)
	return res, err
}
uri_handler_set_uri :: proc {
	uri_handler_set_uri_c,
	uri_handler_set_uri_err,
}

SIGNAL_BIN_DEEP_ELEMENT_ADDED :: "deep-element-added"
BinDeepElementAddedCallback :: #type proc "c" (
	self: ^Bin,
	sub_bin: ^Bin,
	element: ^Element,
	user_data: rawptr,
)
bin_on_deep_element_added :: #force_inline proc "c" (
	instance: ^Bin,
	c_handler: BinDeepElementAddedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_BIN_DEEP_ELEMENT_ADDED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_BIN_DEEP_ELEMENT_REMOVED :: "deep-element-removed"
BinDeepElementRemovedCallback :: #type proc "c" (
	self: ^Bin,
	sub_bin: ^Bin,
	element: ^Element,
	user_data: rawptr,
)
bin_on_deep_element_removed :: #force_inline proc "c" (
	instance: ^Bin,
	c_handler: BinDeepElementRemovedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_BIN_DEEP_ELEMENT_REMOVED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_BIN_DO_LATENCY :: "do-latency"
BinDoLatencyCallback :: #type proc "c" (self: ^Bin, user_data: rawptr) -> b32
bin_on_do_latency :: #force_inline proc "c" (
	instance: ^Bin,
	c_handler: BinDoLatencyCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_BIN_DO_LATENCY,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_BIN_ELEMENT_ADDED :: "element-added"
BinElementAddedCallback :: #type proc "c" (self: ^Bin, element: ^Element, user_data: rawptr)
bin_on_element_added :: #force_inline proc "c" (
	instance: ^Bin,
	c_handler: BinElementAddedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_BIN_ELEMENT_ADDED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_BIN_ELEMENT_REMOVED :: "element-removed"
BinElementRemovedCallback :: #type proc "c" (self: ^Bin, element: ^Element, user_data: rawptr)
bin_on_element_removed :: #force_inline proc "c" (
	instance: ^Bin,
	c_handler: BinElementRemovedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_BIN_ELEMENT_REMOVED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_BUS_MESSAGE :: "message"
BusMessageCallback :: #type proc "c" (self: ^Bus, message: ^Message, user_data: rawptr)
bus_on_message :: #force_inline proc "c" (
	instance: ^Bus,
	c_handler: BusMessageCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_BUS_MESSAGE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_BUS_SYNC_MESSAGE :: "sync-message"
BusSyncMessageCallback :: #type proc "c" (self: ^Bus, message: ^Message, user_data: rawptr)
bus_on_sync_message :: #force_inline proc "c" (
	instance: ^Bus,
	c_handler: BusSyncMessageCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_BUS_SYNC_MESSAGE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_CLOCK_SYNCED :: "synced"
ClockSyncedCallback :: #type proc "c" (self: ^Clock, synced: b32, user_data: rawptr)
clock_on_synced :: #force_inline proc "c" (
	instance: ^Clock,
	c_handler: ClockSyncedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_CLOCK_SYNCED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DEVICE_REMOVED :: "removed"
DeviceRemovedCallback :: #type proc "c" (self: ^Device, user_data: rawptr)
device_on_removed :: #force_inline proc "c" (
	instance: ^Device,
	c_handler: DeviceRemovedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DEVICE_REMOVED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DEVICEPROVIDER_PROVIDER_HIDDEN :: "provider-hidden"
DeviceProviderProviderHiddenCallback :: #type proc "c" (
	self: ^DeviceProvider,
	object: cstring,
	user_data: rawptr,
)
device_provider_on_provider_hidden :: #force_inline proc "c" (
	instance: ^DeviceProvider,
	c_handler: DeviceProviderProviderHiddenCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DEVICEPROVIDER_PROVIDER_HIDDEN,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DEVICEPROVIDER_PROVIDER_UNHIDDEN :: "provider-unhidden"
DeviceProviderProviderUnhiddenCallback :: #type proc "c" (
	self: ^DeviceProvider,
	object: cstring,
	user_data: rawptr,
)
device_provider_on_provider_unhidden :: #force_inline proc "c" (
	instance: ^DeviceProvider,
	c_handler: DeviceProviderProviderUnhiddenCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DEVICEPROVIDER_PROVIDER_UNHIDDEN,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_ELEMENT_NO_MORE_PADS :: "no-more-pads"
ElementNoMorePadsCallback :: #type proc "c" (self: ^Element, user_data: rawptr)
element_on_no_more_pads :: #force_inline proc "c" (
	instance: ^Element,
	c_handler: ElementNoMorePadsCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_ELEMENT_NO_MORE_PADS,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_ELEMENT_PAD_ADDED :: "pad-added"
ElementPadAddedCallback :: #type proc "c" (self: ^Element, new_pad: ^Pad, user_data: rawptr)
element_on_pad_added :: #force_inline proc "c" (
	instance: ^Element,
	c_handler: ElementPadAddedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_ELEMENT_PAD_ADDED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_ELEMENT_PAD_REMOVED :: "pad-removed"
ElementPadRemovedCallback :: #type proc "c" (self: ^Element, old_pad: ^Pad, user_data: rawptr)
element_on_pad_removed :: #force_inline proc "c" (
	instance: ^Element,
	c_handler: ElementPadRemovedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_ELEMENT_PAD_REMOVED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_OBJECT_DEEP_NOTIFY :: "deep-notify"
ObjectDeepNotifyCallback :: #type proc "c" (
	self: ^Object,
	prop_object: ^Object,
	prop: ^gobject.ParamSpec,
	user_data: rawptr,
)
object_on_deep_notify :: #force_inline proc "c" (
	instance: ^Object,
	c_handler: ObjectDeepNotifyCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_OBJECT_DEEP_NOTIFY,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_PAD_LINKED :: "linked"
PadLinkedCallback :: #type proc "c" (self: ^Pad, peer: ^Pad, user_data: rawptr)
pad_on_linked :: #force_inline proc "c" (
	instance: ^Pad,
	c_handler: PadLinkedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_PAD_LINKED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_PAD_UNLINKED :: "unlinked"
PadUnlinkedCallback :: #type proc "c" (self: ^Pad, peer: ^Pad, user_data: rawptr)
pad_on_unlinked :: #force_inline proc "c" (
	instance: ^Pad,
	c_handler: PadUnlinkedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_PAD_UNLINKED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_PADTEMPLATE_PAD_CREATED :: "pad-created"
PadTemplatePadCreatedCallback :: #type proc "c" (self: ^PadTemplate, pad: ^Pad, user_data: rawptr)
pad_template_on_pad_created :: #force_inline proc "c" (
	instance: ^PadTemplate,
	c_handler: PadTemplatePadCreatedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_PADTEMPLATE_PAD_CREATED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_REGISTRY_FEATURE_ADDED :: "feature-added"
RegistryFeatureAddedCallback :: #type proc "c" (
	self: ^Registry,
	feature: ^PluginFeature,
	user_data: rawptr,
)
registry_on_feature_added :: #force_inline proc "c" (
	instance: ^Registry,
	c_handler: RegistryFeatureAddedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_REGISTRY_FEATURE_ADDED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_REGISTRY_PLUGIN_ADDED :: "plugin-added"
RegistryPluginAddedCallback :: #type proc "c" (self: ^Registry, plugin: ^Plugin, user_data: rawptr)
registry_on_plugin_added :: #force_inline proc "c" (
	instance: ^Registry,
	c_handler: RegistryPluginAddedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_REGISTRY_PLUGIN_ADDED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_STREAMCOLLECTION_STREAM_NOTIFY :: "stream-notify"
StreamCollectionStreamNotifyCallback :: #type proc "c" (
	self: ^StreamCollection,
	prop_stream: ^Stream,
	prop: ^gobject.ParamSpec,
	user_data: rawptr,
)
stream_collection_on_stream_notify :: #force_inline proc "c" (
	instance: ^StreamCollection,
	c_handler: StreamCollectionStreamNotifyCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_STREAMCOLLECTION_STREAM_NOTIFY,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_CHILDPROXY_CHILD_ADDED :: "child-added"
ChildProxyChildAddedCallback :: #type proc "c" (
	self: ^ChildProxy,
	object: ^gobject.Object,
	name: cstring,
	user_data: rawptr,
)
child_proxy_on_child_added :: #force_inline proc "c" (
	instance: ^ChildProxy,
	c_handler: ChildProxyChildAddedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_CHILDPROXY_CHILD_ADDED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_CHILDPROXY_CHILD_REMOVED :: "child-removed"
ChildProxyChildRemovedCallback :: #type proc "c" (
	self: ^ChildProxy,
	object: ^gobject.Object,
	name: cstring,
	user_data: rawptr,
)
child_proxy_on_child_removed :: #force_inline proc "c" (
	instance: ^ChildProxy,
	c_handler: ChildProxyChildRemovedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_CHILDPROXY_CHILD_REMOVED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
PROP_BIN_ASYNC_HANDLING :: "async-handling"
PROP_BIN_MESSAGE_FORWARD :: "message-forward"
PROP_BUS_ENABLE_ASYNC :: "enable-async"
PROP_CLOCK_TIMEOUT :: "timeout"
PROP_CLOCK_WINDOW_SIZE :: "window-size"
PROP_CLOCK_WINDOW_THRESHOLD :: "window-threshold"
PROP_CONTROLBINDING_NAME :: "name"
PROP_CONTROLBINDING_OBJECT :: "object"
PROP_DEVICE_CAPS :: "caps"
PROP_DEVICE_DEVICE_CLASS :: "device-class"
PROP_DEVICE_DISPLAY_NAME :: "display-name"
PROP_DEVICE_PROPERTIES :: "properties"
PROP_DEVICEMONITOR_SHOW_ALL :: "show-all"
PROP_OBJECT_NAME :: "name"
PROP_OBJECT_PARENT :: "parent"
PROP_PAD_CAPS :: "caps"
PROP_PAD_DIRECTION :: "direction"
PROP_PAD_OFFSET :: "offset"
PROP_PAD_TEMPLATE :: "template"
PROP_PADTEMPLATE_CAPS :: "caps"
PROP_PADTEMPLATE_DIRECTION :: "direction"
PROP_PADTEMPLATE_GTYPE :: "gtype"
PROP_PADTEMPLATE_NAME_TEMPLATE :: "name-template"
PROP_PADTEMPLATE_PRESENCE :: "presence"
PROP_PIPELINE_AUTO_FLUSH_BUS :: "auto-flush-bus"
PROP_PIPELINE_DELAY :: "delay"
PROP_PIPELINE_LATENCY :: "latency"
PROP_STREAM_CAPS :: "caps"
PROP_STREAM_STREAM_FLAGS :: "stream-flags"
PROP_STREAM_STREAM_ID :: "stream-id"
PROP_STREAM_STREAM_TYPE :: "stream-type"
PROP_STREAM_TAGS :: "tags"
PROP_STREAMCOLLECTION_UPSTREAM_ID :: "upstream-id"
PROP_SYSTEMCLOCK_CLOCK_TYPE :: "clock-type"
PROP_TRACER_PARAMS :: "params"
as_allocator :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Allocator {return gobject.type_cast(Allocator, instance, allocator_get_type)}
as_bin :: #force_inline proc "contextless" (instance: rawptr) -> ^Bin {return gobject.type_cast(
		Bin,
		instance,
		bin_get_type,
	)}
as_bitmask :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Bitmask {return gobject.type_cast(Bitmask, instance, bitmask_get_type)}
as_buffer_pool :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^BufferPool {return gobject.type_cast(BufferPool, instance, buffer_pool_get_type)}
as_bus :: #force_inline proc "contextless" (instance: rawptr) -> ^Bus {return gobject.type_cast(
		Bus,
		instance,
		bus_get_type,
	)}
as_clock :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Clock {return gobject.type_cast(Clock, instance, clock_get_type)}
as_control_binding :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ControlBinding {return gobject.type_cast(ControlBinding, instance, control_binding_get_type)}
as_control_source :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ControlSource {return gobject.type_cast(ControlSource, instance, control_source_get_type)}
as_device :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Device {return gobject.type_cast(Device, instance, device_get_type)}
as_device_monitor :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DeviceMonitor {return gobject.type_cast(DeviceMonitor, instance, device_monitor_get_type)}
as_device_provider :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DeviceProvider {return gobject.type_cast(DeviceProvider, instance, device_provider_get_type)}
as_device_provider_factory :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DeviceProviderFactory {return gobject.type_cast(
		DeviceProviderFactory,
		instance,
		device_provider_factory_get_type,
	)}
as_double_range :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DoubleRange {return gobject.type_cast(DoubleRange, instance, double_range_get_type)}
as_dynamic_type_factory :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^DynamicTypeFactory {return gobject.type_cast(
		DynamicTypeFactory,
		instance,
		dynamic_type_factory_get_type,
	)}
as_element :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Element {return gobject.type_cast(Element, instance, element_get_type)}
as_element_factory :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ElementFactory {return gobject.type_cast(ElementFactory, instance, element_factory_get_type)}
as_flag_set :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^FlagSet {return gobject.type_cast(FlagSet, instance, flagset_get_type)}
as_fraction :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Fraction {return gobject.type_cast(Fraction, instance, fraction_get_type)}
as_fraction_range :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^FractionRange {return gobject.type_cast(FractionRange, instance, fraction_range_get_type)}
as_ghost_pad :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^GhostPad {return gobject.type_cast(GhostPad, instance, ghost_pad_get_type)}
as_int64_range :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Int64Range {return gobject.type_cast(Int64Range, instance, int64_range_get_type)}
as_int_range :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^IntRange {return gobject.type_cast(IntRange, instance, int_range_get_type)}
as_meta_factory :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^MetaFactory {return gobject.type_cast(MetaFactory, instance, meta_factory_get_type)}
as_object :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Object {return gobject.type_cast(Object, instance, object_get_type)}
as_pad :: #force_inline proc "contextless" (instance: rawptr) -> ^Pad {return gobject.type_cast(
		Pad,
		instance,
		pad_get_type,
	)}
as_pad_template :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PadTemplate {return gobject.type_cast(PadTemplate, instance, pad_template_get_type)}
as_param_array :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ParamArray {return gobject.type_cast(ParamArray, instance, param_spec_array_get_type)}
as_param_fraction :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ParamFraction {return gobject.type_cast(
		ParamFraction,
		instance,
		param_spec_fraction_get_type,
	)}
as_pipeline :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Pipeline {return gobject.type_cast(Pipeline, instance, pipeline_get_type)}
as_plugin :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Plugin {return gobject.type_cast(Plugin, instance, plugin_get_type)}
as_plugin_feature :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PluginFeature {return gobject.type_cast(PluginFeature, instance, plugin_feature_get_type)}
as_proxy_pad :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ProxyPad {return gobject.type_cast(ProxyPad, instance, proxy_pad_get_type)}
as_registry :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Registry {return gobject.type_cast(Registry, instance, registry_get_type)}
as_shared_task_pool :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^SharedTaskPool {return gobject.type_cast(
		SharedTaskPool,
		instance,
		shared_task_pool_get_type,
	)}
as_stream :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Stream {return gobject.type_cast(Stream, instance, stream_get_type)}
as_stream_collection :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^StreamCollection {return gobject.type_cast(
		StreamCollection,
		instance,
		stream_collection_get_type,
	)}
as_system_clock :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^SystemClock {return gobject.type_cast(SystemClock, instance, system_clock_get_type)}
as_task :: #force_inline proc "contextless" (instance: rawptr) -> ^Task {return gobject.type_cast(
		Task,
		instance,
		task_get_type,
	)}
as_task_pool :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TaskPool {return gobject.type_cast(TaskPool, instance, task_pool_get_type)}
as_tracer :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Tracer {return gobject.type_cast(Tracer, instance, tracer_get_type)}
as_tracer_factory :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TracerFactory {return gobject.type_cast(TracerFactory, instance, tracer_factory_get_type)}
as_tracer_record :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TracerRecord {return gobject.type_cast(TracerRecord, instance, tracer_record_get_type)}
as_type_find_factory :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TypeFindFactory {return gobject.type_cast(
		TypeFindFactory,
		instance,
		type_find_factory_get_type,
	)}
as_value_array :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ValueArray {return gobject.type_cast(ValueArray, instance, value_array_get_type)}
as_value_list :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ValueList {return gobject.type_cast(ValueList, instance, value_list_get_type)}
as_value_unique_list :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ValueUniqueList {return gobject.type_cast(
		ValueUniqueList,
		instance,
		value_unique_list_get_type,
	)}
as_child_proxy :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ChildProxy {return gobject.type_cast(ChildProxy, instance, child_proxy_get_type)}
as_preset :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Preset {return gobject.type_cast(Preset, instance, preset_get_type)}
as_tag_setter :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TagSetter {return gobject.type_cast(TagSetter, instance, tag_setter_get_type)}
as_toc_setter :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TocSetter {return gobject.type_cast(TocSetter, instance, toc_setter_get_type)}
as_uri_handler :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^URIHandler {return gobject.type_cast(URIHandler, instance, uri_handler_get_type)}
