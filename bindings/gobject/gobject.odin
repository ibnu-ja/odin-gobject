package gobject

import glib "../glib"
import "core:c"

// This is the signature of marshaller functions, required to marshall
// arrays of parameter values to signal emissions into C language callback
// invocations.
//
// It is merely an alias to #GClosureMarshal since the #GClosure mechanism
// takes over responsibility of actual function invocation for the signal
// system.
SignalCMarshaller :: ClosureMarshal

// This is the signature of va_list marshaller functions, an optional
// marshaller that can be used in some situations to avoid
// marshalling the signal argument into GValues.
SignalCVaMarshaller :: VaClosureMarshal

// A numerical value which represents the unique identifier of a registered
// type.
Type :: c.size_t

// Flags to be passed to g_object_bind_property() or
// g_object_bind_property_full().
//
// This enumeration can be extended at later date.
BindingFlags_Flag :: enum c.int {
	// Bidirectional binding; if either the
	//   property of the source or the property of the target changes,
	//   the other is updated.
	BIDIRECTIONAL  = 0,
	// Synchronize the values of the source and
	//   target properties when creating the binding; the direction of
	//   the synchronization is always from the source to the target.
	SYNC_CREATE    = 1,
	// If the two properties being bound are
	//   booleans, setting one to %TRUE will result in the other being
	//   set to %FALSE and vice versa. This flag will only work for
	//   boolean properties, and cannot be used when passing custom
	//   transformation functions to g_object_bind_property_full().
	INVERT_BOOLEAN = 2,
}
BindingFlags :: bit_set[BindingFlags_Flag;c.uint]
BindingFlags_DEFAULT :: BindingFlags{}

// The connection flags are used to specify the behaviour of a signal's
// connection.
ConnectFlags_Flag :: enum c.int {
	// If set, the handler should be called after the
	//  default handler of the signal. Normally, the handler is called before
	//  the default handler.
	AFTER   = 0,
	// If set, the instance and data should be swapped when
	//  calling the handler; see g_signal_connect_swapped() for an example.
	SWAPPED = 1,
}
ConnectFlags :: bit_set[ConnectFlags_Flag;c.uint]
ConnectFlags_DEFAULT :: ConnectFlags{}

IOCondition_Flag :: enum c.int {
	IN   = 0,
	OUT  = 2,
	PRI  = 1,
	ERR  = 3,
	HUP  = 4,
	NVAL = 5,
}
IOCondition :: bit_set[IOCondition_Flag;c.uint]

// Through the #GParamFlags flag values, certain aspects of parameters
// can be configured.
//
// See also: %G_PARAM_STATIC_STRINGS
ParamFlags_Flag :: enum c.int {
	// the parameter is readable
	READABLE        = 0,
	// the parameter is writable
	WRITABLE        = 1,
	// the parameter will be set upon object construction.
	//   See [vfunc@Object.constructed] for more details
	CONSTRUCT       = 2,
	// the parameter can only be set upon object construction.
	//   See [vfunc@Object.constructed] for more details
	CONSTRUCT_ONLY  = 3,
	// upon parameter conversion (see g_param_value_convert())
	//  strict validation is not required
	LAX_VALIDATION  = 4,
	// the string used as name when constructing the
	//  parameter is guaranteed to remain valid and
	//  unmodified for the lifetime of the parameter.
	//  Since 2.8
	STATIC_NAME     = 5,
	// the string used as nick when constructing the
	//  parameter is guaranteed to remain valid and
	//  unmmodified for the lifetime of the parameter.
	//  Since 2.8
	STATIC_NICK     = 6,
	// the string used as blurb when constructing the
	//  parameter is guaranteed to remain valid and
	//  unmodified for the lifetime of the parameter.
	//  Since 2.8
	STATIC_BLURB    = 7,
	// calls to g_object_set_property() for this
	//   property will not automatically result in a "notify" signal being
	//   emitted: the implementation must call g_object_notify() themselves
	//   in case the property actually changes.  Since: 2.42.
	EXPLICIT_NOTIFY = 30,
	// the parameter is deprecated and will be removed
	//  in a future version. A warning will be generated if it is used
	//  while running with G_ENABLE_DIAGNOSTIC=1.
	//  Since 2.26
	DEPRECATED      = 31,
}
ParamFlags :: bit_set[ParamFlags_Flag;c.uint]
ParamFlags_READWRITE :: ParamFlags{.READABLE, .WRITABLE}

// The signal flags are used to specify a signal's behaviour.
SignalFlags_Flag :: enum c.int {
	// Invoke the default signal handler in the first emission stage
	RUN_FIRST             = 0,
	// Invoke the default signal handler in the third emission stage
	RUN_LAST              = 1,
	// Invoke the default signal handler in the last emission stage
	RUN_CLEANUP           = 2,
	// Signals being emitted for an object while currently being in
	//  emission for this very object will not be emitted recursively,
	//  but instead cause the first emission to be restarted.
	NO_RECURSE            = 3,
	// This signal supports `::detail` appendices to the signal name
	//  upon handler connections and emissions.
	DETAILED              = 4,
	// Action signals are signals that may freely be emitted on alive
	//  objects from user code via [func@GObject.signal_emit] and friends, without
	//  the need of being embedded into extra code that performs pre or
	//  post emission adjustments on the object. They can also be thought
	//  of as object methods which can be called generically by
	//  third-party code.
	ACTION                = 5,
	// No emissions hooks are supported for this signal.
	NO_HOOKS              = 6,
	// Varargs signal emission will always collect the arguments, even if there
	// are no signal handlers connected.
	MUST_COLLECT          = 7,
	// The signal is deprecated and will be removed in a future version.
	//
	// A warning will be generated if it is connected while running with
	// `G_ENABLE_DIAGNOSTIC=1`.
	DEPRECATED            = 8,
	// The signal accumulator was invoked for the first time.
	//
	// This flag is only used in [callback@GObject.SignalAccumulator][accumulator functions]
	// for the `run_type` field of the [struct@GObject.SignalInvocationHint], to
	// mark the first call to the accumulator function for a signal emission.
	ACCUMULATOR_FIRST_RUN = 17,
}
SignalFlags :: bit_set[SignalFlags_Flag;c.uint]

// The match types specify what g_signal_handlers_block_matched(),
// g_signal_handlers_unblock_matched() and g_signal_handlers_disconnect_matched()
// match signals by.
SignalMatchType_Flag :: enum c.int {
	// The signal id must be equal.
	ID        = 0,
	// The signal detail must be equal.
	DETAIL    = 1,
	// The closure must be the same.
	CLOSURE   = 2,
	// The C closure callback must be the same.
	FUNC      = 3,
	// The closure data must be the same.
	DATA      = 4,
	// Only unblocked signals may be matched.
	UNBLOCKED = 5,
}
SignalMatchType :: bit_set[SignalMatchType_Flag;c.uint]

// These flags used to be passed to g_type_init_with_debug_flags() which
// is now deprecated.
//
// If you need to enable debugging features, use the `GOBJECT_DEBUG`
// environment variable.
TypeDebugFlags_Flag :: enum c.int {
	// Print messages about object bookkeeping
	OBJECTS        = 0,
	// Print messages about signal emissions
	SIGNALS        = 1,
	// Keep a count of instances of each type
	INSTANCE_COUNT = 2,
}
TypeDebugFlags :: bit_set[TypeDebugFlags_Flag;c.uint]
TypeDebugFlags_NONE :: TypeDebugFlags{}
TypeDebugFlags_MASK :: TypeDebugFlags{.OBJECTS, .SIGNALS, .INSTANCE_COUNT}

// Bit masks used to check or determine characteristics of a type.
TypeFlags_Flag :: enum c.int {
	// Indicates an abstract type. No instances can be
	//  created for an abstract type
	ABSTRACT       = 4,
	// Indicates an abstract value type, i.e. a type
	//  that introduces a value table, but can't be used for
	//  g_value_init()
	VALUE_ABSTRACT = 5,
	// Indicates a final type. A final type is a non-derivable
	//  leaf node in a deep derivable type hierarchy tree. Since: 2.70
	FINAL          = 6,
	// The type is deprecated and may be removed in a
	//  future version. A warning will be emitted if it is instantiated while
	//  running with `G_ENABLE_DIAGNOSTIC=1`. Since 2.76
	DEPRECATED     = 7,
}
TypeFlags :: bit_set[TypeFlags_Flag;c.uint]
TypeFlags_NONE :: TypeFlags{}

// Bit masks used to check or determine specific characteristics of a
// fundamental type.
TypeFundamentalFlags_Flag :: enum c.int {
	// Indicates a classed type
	CLASSED        = 0,
	// Indicates an instantiatable type (implies classed)
	INSTANTIATABLE = 1,
	// Indicates a flat derivable type
	DERIVABLE      = 2,
	// Indicates a deep derivable type (implies derivable)
	DEEP_DERIVABLE = 3,
}
TypeFundamentalFlags :: bit_set[TypeFundamentalFlags_Flag;c.uint]

// A callback function used by the type system to finalize those portions
// of a derived types class structure that were setup from the corresponding
// GBaseInitFunc() function.
//
// Class finalization basically works the inverse way in which class
// initialization is performed.
//
// See GClassInitFunc() for a discussion of the class initialization process.
BaseFinalizeFunc :: #type proc "c" (g_class: ^TypeClass)

// A callback function used by the type system to do base initialization
// of the class structures of derived types.
//
// This function is called as part of the initialization process of all derived
// classes and should reallocate or reset all dynamic class members copied over
// from the parent class.
//
// For example, class members (such as strings) that are not sufficiently
// handled by a plain memory copy of the parent class into the derived class
// have to be altered. See GClassInitFunc() for a discussion of the class
// initialization process.
BaseInitFunc :: #type proc "c" (g_class: ^TypeClass)

// A function to be called to transform @from_value to @to_value.
//
// If this is the @transform_to function of a binding, then @from_value
// is the @source_property on the @source object, and @to_value is the
// @target_property on the @target object. If this is the
// @transform_from function of a %G_BINDING_BIDIRECTIONAL binding,
// then those roles are reversed.
BindingTransformFunc :: #type proc "c" (
	binding: ^Binding,
	from_value: ^Value,
	to_value: ^Value,
	user_data: rawptr,
) -> b32

// This function is provided by the user and should produce a copy
// of the passed in boxed structure.
BoxedCopyFunc :: #type proc "c" (boxed: rawptr) -> rawptr

// This function is provided by the user and should free the boxed
// structure passed.
BoxedFreeFunc :: #type proc "c" (boxed: rawptr)

// The type used for callback functions in structure definitions and function
// signatures.
//
// This doesn't mean that all callback functions must take no  parameters and
// return void. The required signature of a callback function is determined by
// the context in which is used (e.g. the signal to which it is connected).
//
// Use G_CALLBACK() to cast the callback function to a #GCallback.
Callback :: #type proc "c" ()

// A callback function used by the type system to finalize a class.
//
// This function is rarely needed, as dynamically allocated class resources
// should be handled by GBaseInitFunc() and GBaseFinalizeFunc().
//
// Also, specification of a GClassFinalizeFunc() in the #GTypeInfo
// structure of a static type is invalid, because classes of static types
// will never be finalized (they are artificially kept alive when their
// reference count drops to zero).
ClassFinalizeFunc :: #type proc "c" (g_class: ^TypeClass, class_data: rawptr)

// A callback function used by the type system to initialize the class
// of a specific type.
//
// This function should initialize all static class members.
//
// The initialization process of a class involves:
//
// - Copying common members from the parent class over to the
//   derived class structure.
// - Zero initialization of the remaining members not copied
//   over from the parent class.
// - Invocation of the GBaseInitFunc() initializers of all parent
//   types and the class' type.
// - Invocation of the class' GClassInitFunc() initializer.
//
// Since derived classes are partially initialized through a memory copy
// of the parent class, the general rule is that GBaseInitFunc() and
// GBaseFinalizeFunc() should take care of necessary reinitialization
// and release of those class members that were introduced by the type
// that specified these GBaseInitFunc()/GBaseFinalizeFunc().
// GClassInitFunc() should only care about initializing static
// class members, while dynamic class members (such as allocated strings
// or reference counted resources) are better handled by a GBaseInitFunc()
// for this type, so proper initialization of the dynamic class members
// is performed for class initialization of derived types as well.
//
// An example may help to correspond the intend of the different class
// initializers:
//
// |[<!-- language="C" -->
// typedef struct {
//   GObjectClass parent_class;
//   gint         static_integer;
//   gchar       *dynamic_string;
// } TypeAClass;
// static void
// type_a_base_class_init (TypeAClass *class)
// {
//   class->dynamic_string = g_strdup ("some string");
// }
// static void
// type_a_base_class_finalize (TypeAClass *class)
// {
//   g_free (class->dynamic_string);
// }
// static void
// type_a_class_init (TypeAClass *class)
// {
//   class->static_integer = 42;
// }
//
// typedef struct {
//   TypeAClass   parent_class;
//   gfloat       static_float;
//   GString     *dynamic_gstring;
// } TypeBClass;
// static void
// type_b_base_class_init (TypeBClass *class)
// {
//   class->dynamic_gstring = g_string_new ("some other string");
// }
// static void
// type_b_base_class_finalize (TypeBClass *class)
// {
//   g_string_free (class->dynamic_gstring);
// }
// static void
// type_b_class_init (TypeBClass *class)
// {
//   class->static_float = 3.14159265358979323846;
// }
// ]|
//
// Initialization of TypeBClass will first cause initialization of
// TypeAClass (derived classes reference their parent classes, see
// g_type_class_ref() on this).
//
// Initialization of TypeAClass roughly involves zero-initializing its fields,
// then calling its GBaseInitFunc() type_a_base_class_init() to allocate
// its dynamic members (dynamic_string), and finally calling its GClassInitFunc()
// type_a_class_init() to initialize its static members (static_integer).
// The first step in the initialization process of TypeBClass is then
// a plain memory copy of the contents of TypeAClass into TypeBClass and
// zero-initialization of the remaining fields in TypeBClass.
// The dynamic members of TypeAClass within TypeBClass now need
// reinitialization which is performed by calling type_a_base_class_init()
// with an argument of TypeBClass.
//
// After that, the GBaseInitFunc() of TypeBClass, type_b_base_class_init()
// is called to allocate the dynamic members of TypeBClass (dynamic_gstring),
// and finally the GClassInitFunc() of TypeBClass, type_b_class_init(),
// is called to complete the initialization process with the static members
// (static_float).
//
// Corresponding finalization counter parts to the GBaseInitFunc() functions
// have to be provided to release allocated resources at class finalization
// time.
ClassInitFunc :: #type proc "c" (g_class: ^TypeClass, class_data: rawptr)

// The type used for marshaller functions.
ClosureMarshal :: #type proc "c" (
	closure: ^Closure,
	return_value: ^Value,
	n_param_values: c.uint,
	param_values: [^]Value,
	invocation_hint: rawptr,
	marshal_data: rawptr,
)

// The type used for the various notification callbacks which can be registered
// on closures.
ClosureNotify :: #type proc "c" (data: rawptr, closure: ^Closure)

// A callback function used by the type system to initialize a new
// instance of a type.
//
// This function initializes all instance members and allocates any resources
// required by it.
//
// Initialization of a derived instance involves calling all its parent
// types instance initializers, so the class member of the instance
// is altered during its initialization to always point to the class that
// belongs to the type the current initializer was introduced for.
//
// The extended members of @instance are guaranteed to have been filled with
// zeros before this function is called.
InstanceInitFunc :: #type proc "c" (instance: ^TypeInstance, g_class: ^TypeClass)

// A callback function used by the type system to finalize an interface.
//
// This function should destroy any internal data and release any resources
// allocated by the corresponding GInterfaceInitFunc() function.
InterfaceFinalizeFunc :: #type proc "c" (g_iface: ^TypeInterface, iface_data: rawptr)

// A callback function used by the type system to initialize a new
// interface.
//
// This function should initialize all internal data and* allocate any
// resources required by the interface.
//
// The members of @iface_data are guaranteed to have been filled with
// zeros before this function is called.
InterfaceInitFunc :: #type proc "c" (g_iface: ^TypeInterface, iface_data: rawptr)

// The type of the @finalize function of #GObjectClass.
ObjectFinalizeFunc :: #type proc "c" (object: ^Object)

// The type of the @get_property function of #GObjectClass.
ObjectGetPropertyFunc :: #type proc "c" (
	object: ^Object,
	property_id: c.uint,
	value: ^Value,
	pspec: ^ParamSpec,
)

// The type of the @set_property function of #GObjectClass.
ObjectSetPropertyFunc :: #type proc "c" (
	object: ^Object,
	property_id: c.uint,
	value: ^Value,
	pspec: ^ParamSpec,
)

// The signal accumulator is a special callback function that can be used
// to collect return values of the various callbacks that are called
// during a signal emission.
//
// The signal accumulator is specified at signal creation time, if it is
// left %NULL, no accumulation of callback return values is performed.
// The return value of signal emissions is then the value returned by the
// last callback.
SignalAccumulator :: #type proc "c" (
	ihint: ^SignalInvocationHint,
	return_accu: ^Value,
	handler_return: ^Value,
	data: rawptr,
) -> b32

// A simple function pointer to get invoked when the signal is emitted.
//
// Emission hooks allow you to tie a hook to the signal type, so that it will
// trap all emissions of that signal, from any object.
//
// You may not attach these to signals created with the %G_SIGNAL_NO_HOOKS flag.
SignalEmissionHook :: #type proc "c" (
	ihint: ^SignalInvocationHint,
	n_param_values: c.uint,
	param_values: [^]Value,
	data: rawptr,
) -> b32

// A callback function used for notification when the state
// of a toggle reference changes.
//
// See also: g_object_add_toggle_ref()
ToggleNotify :: #type proc "c" (data: rawptr, object: ^Object, is_last_ref: b32)

// A callback function which is called when the reference count of a class
// drops to zero.
//
// It may use g_type_class_ref() to prevent the class from being freed. You
// should not call g_type_class_unref() from a #GTypeClassCacheFunc function
// to prevent infinite recursion, use g_type_class_unref_uncached() instead.
//
// The functions have to check the class id passed in to figure
// whether they actually want to cache the class of this type, since all
// classes are routed through the same #GTypeClassCacheFunc chain.
TypeClassCacheFunc :: #type proc "c" (cache_data: rawptr, g_class: ^TypeClass) -> b32

// A callback called after an interface vtable is initialized.
//
// See g_type_add_interface_check().
TypeInterfaceCheckFunc :: #type proc "c" (check_data: rawptr, g_iface: ^TypeInterface)

// The type of the @complete_interface_info function of #GTypePluginClass.
TypePluginCompleteInterfaceInfo :: #type proc "c" (
	plugin: ^TypePlugin,
	instance_type: c.size_t,
	interface_type: c.size_t,
	info: ^InterfaceInfo,
)

// The type of the @complete_type_info function of #GTypePluginClass.
TypePluginCompleteTypeInfo :: #type proc "c" (
	plugin: ^TypePlugin,
	g_type: c.size_t,
	info: ^TypeInfo,
	value_table: ^TypeValueTable,
)

// The type of the @unuse_plugin function of #GTypePluginClass.
TypePluginUnuse :: #type proc "c" (plugin: ^TypePlugin)

// The type of the @use_plugin function of #GTypePluginClass, which gets called
// to increase the use count of @plugin.
TypePluginUse :: #type proc "c" (plugin: ^TypePlugin)

// This function is responsible for converting the values collected from
// a variadic argument list into contents suitable for storage in a #GValue.
//
// This function should setup @value similar to #GTypeValueInitFunc; e.g.
// for a string value that does not allow `NULL` pointers, it needs to either
// emit an error, or do an implicit conversion by storing an empty string.
//
// The @value passed in to this function has a zero-filled data array, so
// just like for #GTypeValueInitFunc it is guaranteed to not contain any old
// contents that might need freeing.
//
// The @n_collect_values argument is the string length of the `collect_format`
// field of #GTypeValueTable, and `collect_values` is an array of #GTypeCValue
// with length of @n_collect_values, containing the collected values according
// to `collect_format`.
//
// The @collect_flags argument provided as a hint by the caller. It may
// contain the flag %G_VALUE_NOCOPY_CONTENTS indicating that the collected
// value contents may be considered ‘static’ for the duration of the @value
// lifetime. Thus an extra copy of the contents stored in @collect_values is
// not required for assignment to @value.
//
// For our above string example, we continue with:
//
// |[<!-- language="C" -->
// if (!collect_values[0].v_pointer)
//   value->data[0].v_pointer = g_strdup ("");
// else if (collect_flags & G_VALUE_NOCOPY_CONTENTS)
//   {
//     value->data[0].v_pointer = collect_values[0].v_pointer;
//     // keep a flag for the value_free() implementation to not free this string
//     value->data[1].v_uint = G_VALUE_NOCOPY_CONTENTS;
//   }
// else
//   value->data[0].v_pointer = g_strdup (collect_values[0].v_pointer);
// return NULL;
// ]|
//
// It should be noted, that it is generally a bad idea to follow the
// %G_VALUE_NOCOPY_CONTENTS hint for reference counted types. Due to
// reentrancy requirements and reference count assertions performed
// by the signal emission code, reference counts should always be
// incremented for reference counted contents stored in the `value->data`
// array. To deviate from our string example for a moment, and taking
// a look at an exemplary implementation for `GTypeValueTable.collect_value()`
// of `GObject`:
//
// |[<!-- language="C" -->
// GObject *object = G_OBJECT (collect_values[0].v_pointer);
// g_return_val_if_fail (object != NULL,
//    g_strdup_printf ("Object %p passed as invalid NULL pointer", object));
// // never honour G_VALUE_NOCOPY_CONTENTS for ref-counted types
// value->data[0].v_pointer = g_object_ref (object);
// return NULL;
// ]|
//
// The reference count for valid objects is always incremented, regardless
// of `collect_flags`. For invalid objects, the example returns a newly
// allocated string without altering `value`.
//
// Upon success, `collect_value()` needs to return `NULL`. If, however,
// an error condition occurred, `collect_value()` should return a newly
// allocated string containing an error diagnostic.
//
// The calling code makes no assumptions about the `value` contents being
// valid upon error returns, `value` is simply thrown away without further
// freeing. As such, it is a good idea to not allocate `GValue` contents
// prior to returning an error; however, `collect_values()` is not obliged
// to return a correctly setup @value for error returns, simply because
// any non-`NULL` return is considered a fatal programming error, and
// further program behaviour is undefined.
TypeValueCollectFunc :: #type proc "c" (
	value: ^Value,
	n_collect_values: c.uint,
	collect_values: [^]TypeCValue,
	collect_flags: c.uint,
) -> cstring

// Copies the content of a #GValue into another.
//
// The @dest_value is a #GValue with zero-filled data section and @src_value
// is a properly initialized #GValue of same type, or derived type.
//
// The purpose of this function is to copy the contents of @src_value
// into @dest_value in a way, that even after @src_value has been freed, the
// contents of @dest_value remain valid. String type example:
//
// |[<!-- language="C" -->
// dest_value->data[0].v_pointer = g_strdup (src_value->data[0].v_pointer);
// ]|
TypeValueCopyFunc :: #type proc "c" (src_value: ^Value, dest_value: ^Value)

// Frees any old contents that might be left in the `value->data` array of
// the given value.
//
// No resources may remain allocated through the #GValue contents after this
// function returns. E.g. for our above string type:
//
// |[<!-- language="C" -->
// // only free strings without a specific flag for static storage
// if (!(value->data[1].v_uint & G_VALUE_NOCOPY_CONTENTS))
//   g_free (value->data[0].v_pointer);
// ]|
TypeValueFreeFunc :: #type proc "c" (value: ^Value)

// Initializes the value contents by setting the fields of the `value->data`
// array.
//
// The data array of the #GValue passed into this function was zero-filled
// with `memset()`, so no care has to be taken to free any old contents.
// For example, in the case of a string value that may never be %NULL, the
// implementation might look like:
//
// |[<!-- language="C" -->
// value->data[0].v_pointer = g_strdup ("");
// ]|
TypeValueInitFunc :: #type proc "c" (value: ^Value)

// This function is responsible for storing the `value`
// contents into arguments passed through a variadic argument list which
// got collected into `collect_values` according to `lcopy_format`.
//
// The `n_collect_values` argument equals the string length of
// `lcopy_format`, and `collect_flags` may contain %G_VALUE_NOCOPY_CONTENTS.
//
// In contrast to #GTypeValueCollectFunc, this function is obliged to always
// properly support %G_VALUE_NOCOPY_CONTENTS.
//
// Similar to #GTypeValueCollectFunc the function may prematurely abort by
// returning a newly allocated string describing an error condition. To
// complete the string example:
//
// |[<!-- language="C" -->
// gchar **string_p = collect_values[0].v_pointer;
// g_return_val_if_fail (string_p != NULL,
//   g_strdup ("string location passed as NULL"));
//
// if (collect_flags & G_VALUE_NOCOPY_CONTENTS)
//   *string_p = value->data[0].v_pointer;
// else
//   *string_p = g_strdup (value->data[0].v_pointer);
// ]|
//
// And an illustrative version of this function for reference-counted
// types:
//
// |[<!-- language="C" -->
// GObject **object_p = collect_values[0].v_pointer;
// g_return_val_if_fail (object_p != NULL,
//   g_strdup ("object location passed as NULL"));
//
// if (value->data[0].v_pointer == NULL)
//   *object_p = NULL;
// else if (collect_flags & G_VALUE_NOCOPY_CONTENTS) // always honour
//   *object_p = value->data[0].v_pointer;
// else
//   *object_p = g_object_ref (value->data[0].v_pointer);
//
// return NULL;
// ]|
TypeValueLCopyFunc :: #type proc "c" (
	value: ^Value,
	n_collect_values: c.uint,
	collect_values: [^]TypeCValue,
	collect_flags: c.uint,
) -> cstring

// If the value contents fit into a pointer, such as objects or strings,
// return this pointer, so the caller can peek at the current contents.
//
// To extend on our above string example:
//
// |[<!-- language="C" -->
// return value->data[0].v_pointer;
// ]|
TypeValuePeekPointerFunc :: #type proc "c" (value: ^Value) -> rawptr

// This is the signature of va_list marshaller functions, an optional
// marshaller that can be used in some situations to avoid
// marshalling the signal argument into GValues.
VaClosureMarshal :: #type proc "c" (
	closure: ^Closure,
	return_value: ^Value,
	instance: ^TypeInstance,
	args: rawptr,
	marshal_data: rawptr,
	n_params: c.int,
	param_types: [^]c.size_t,
)

// The type of value transformation functions which can be registered with
// [func@GObject.Value.register_transform_func].
//
// @dest_value will be initialized to the correct destination type.
ValueTransform :: #type proc "c" (src_value: ^Value, dest_value: ^Value)

// A #GWeakNotify function can be added to an object as a callback that gets
// triggered when the object is finalized.
//
// Since the object is already being disposed when the #GWeakNotify is called,
// there's not much you could do with the object, apart from e.g. using its
// address as hash-index or the like.
//
// In particular, this means it’s invalid to call g_object_ref(),
// g_weak_ref_init(), g_weak_ref_set(), g_object_add_toggle_ref(),
// g_object_weak_ref(), g_object_add_weak_pointer() or any function which calls
// them on the object from this callback.
WeakNotify :: #type proc "c" (data: rawptr, where_the_object_was: ^Object)

// A #GCClosure is a specialization of #GClosure for C function callbacks.
CClosure :: struct {
	// the #GClosure
	closure:  Closure,
	// the callback function
	callback: rawptr,
}

// A `GClosure` represents a callback supplied by the programmer.
//
// It will generally comprise a function of some kind and a marshaller
// used to call it. It is the responsibility of the marshaller to
// convert the arguments for the invocation from [GValues][struct@Value] into
// a suitable form, perform the callback on the converted arguments,
// and transform the return value back into a [struct@Value].
//
// In the case of C programs, a closure usually just holds a pointer
// to a function and maybe a data argument, and the marshaller
// converts between [struct@Value] and native C types. The GObject
// library provides the [struct@CClosure] type for this purpose. Bindings for
// other languages need marshallers which convert between [GValues][struct@Value]
// and suitable representations in the runtime of the language in
// order to use functions written in that language as callbacks. Use
// [method@Closure.set_marshal] to set the marshaller on such a custom
// closure implementation.
//
// Within GObject, closures play an important role in the
// implementation of signals. When a signal is registered, the
// @c_marshaller argument to [func@signal_new] specifies the default C
// marshaller for any closure which is connected to this
// signal. GObject provides a number of C marshallers for this
// purpose, see the `g_cclosure_marshal_*()` functions. Additional C
// marshallers can be generated with the [glib-genmarshal][glib-genmarshal]
// utility.  Closures can be explicitly connected to signals with
// [func@signal_connect_closure], but it usually more convenient to let
// GObject create a closure automatically by using one of the
// `g_signal_connect_*()` functions which take a callback function/user
// data pair.
//
// Using closures has a number of important advantages over a simple
// callback function/data pointer combination:
//
// - Closures allow the callee to get the types of the callback parameters,
//   which means that language bindings don't have to write individual glue
//   for each callback type.
//
// - The reference counting of [struct@Closure] makes it easy to handle reentrancy
//   right; if a callback is removed while it is being invoked, the closure
//   and its parameters won't be freed until the invocation finishes.
//
// - [method@Closure.invalidate] and invalidation notifiers allow callbacks to be
//   automatically removed when the objects they point to go away.
Closure :: struct {
	_bits_0:   bit_field u32 {
		ref_count:          u32 | 15,
		meta_marshal_nouse: u32 | 1,
		n_guards:           u32 | 1,
		n_fnotifiers:       u32 | 2,
		n_inotifiers:       u32 | 8,
		in_inotify:         u32 | 1,
		floating:           u32 | 1,
		derivative_flag:    u32 | 1,
		in_marshal:         u32 | 1,
		is_invalid:         u32 | 1,
	},
	marshal:   #type proc "c" (
		closure: ^Closure,
		return_value: ^Value,
		n_param_values: c.uint,
		param_values: ^Value,
		invocation_hint: rawptr,
		marshal_data: rawptr,
	),
	data:      rawptr,
	notifiers: ^ClosureNotifyData,
}

ClosureNotifyData :: struct {
	data:   rawptr,
	notify: ClosureNotify,
}

// The class of an enumeration type holds information about its
// possible values.
EnumClass :: struct {
	// the parent class
	g_type_class: TypeClass,
	// the smallest possible value.
	minimum:      c.int,
	// the largest possible value.
	maximum:      c.int,
	// the number of possible values.
	n_values:     c.uint,
	// an array of #GEnumValue structs describing the
	//  individual values.
	values:       [^]EnumValue,
}

// A structure which contains a single enum value, its name, and its
// nickname.
EnumValue :: struct {
	// the enum value
	value:      c.int,
	// the name of the value
	value_name: cstring,
	// the nickname of the value
	value_nick: cstring,
}

// The class of a flags type holds information about its
// possible values.
FlagsClass :: struct {
	// the parent class
	g_type_class: TypeClass,
	// a mask covering all possible values.
	mask:         c.uint,
	// the number of possible values.
	n_values:     c.uint,
	// an array of #GFlagsValue structs describing the
	//  individual values.
	values:       [^]FlagsValue,
}

// A structure which contains a single flags value, its name, and its
// nickname.
FlagsValue :: struct {
	// the flags value
	value:      c.uint,
	// the name of the value
	value_name: cstring,
	// the nickname of the value
	value_nick: cstring,
}

// The class structure for the GInitiallyUnowned type.
InitiallyUnownedClass :: struct {
	// the parent class
	g_type_class:                TypeClass,
	construct_properties:        ^glib.SList,
	// the @constructor function is called by g_object_new () to
	//  complete the object initialization after all the construction properties are
	//  set. The first thing a @constructor implementation must do is chain up to the
	//  @constructor of the parent class. Overriding @constructor should be rarely
	//  needed, e.g. to handle construct properties, or to implement singletons.
	constructor:                 #type proc "c" (
		type_: c.size_t,
		n_construct_properties: c.uint,
		construct_properties: ^ObjectConstructParam,
	) -> ^Object,
	// the generic setter for all properties of this type. Should be
	//  overridden for every type with properties. If implementations of
	//  @set_property don't emit property change notification explicitly, this will
	//  be done implicitly by the type system. However, if the notify signal is
	//  emitted explicitly, the type system will not emit it a second time.
	set_property:                #type proc "c" (
		object: ^Object,
		property_id: c.uint,
		value: ^Value,
		pspec: ^ParamSpec,
	),
	// the generic getter for all properties of this type. Should be
	//  overridden for every type with properties.
	get_property:                #type proc "c" (
		object: ^Object,
		property_id: c.uint,
		value: ^Value,
		pspec: ^ParamSpec,
	),
	// the @dispose function is supposed to drop all references to other
	//  objects, but keep the instance otherwise intact, so that client method
	//  invocations still work. It may be run multiple times (due to reference
	//  loops). Before returning, @dispose should chain up to the @dispose method
	//  of the parent class.
	dispose:                     #type proc "c" (object: ^Object),
	// instance finalization function, should finish the finalization of
	//  the instance begun in @dispose and chain up to the @finalize method of the
	//  parent class.
	finalize:                    #type proc "c" (object: ^Object),
	// emits property change notification for a bunch
	//  of properties. Overriding @dispatch_properties_changed should be rarely
	//  needed.
	dispatch_properties_changed: #type proc "c" (
		object: ^Object,
		n_pspecs: c.uint,
		pspecs: ^^ParamSpec,
	),
	// the class closure for the notify signal
	notify:                      #type proc "c" (object: ^Object, pspec: ^ParamSpec),
	// the @constructed function is called by g_object_new() as the
	//  final step of the object creation process.  At the point of the call, all
	//  construction properties have been set on the object.  The purpose of this
	//  call is to allow for object initialisation steps that can only be performed
	//  after construction properties have been set.  @constructed implementors
	//  should chain up to the @constructed call of their parent class to allow it
	//  to complete its initialisation.
	constructed:                 #type proc "c" (object: ^Object),
	flags:                       c.size_t,
	n_construct_properties:      c.size_t,
	pspecs:                      rawptr,
	n_pspecs:                    c.size_t,
	pdummy:                      [3]rawptr,
}

// A structure that provides information to the type system which is
// used specifically for managing interface types.
InterfaceInfo :: struct {
	// location of the interface initialization function
	interface_init:     InterfaceInitFunc,
	// location of the interface finalization function
	interface_finalize: InterfaceFinalizeFunc,
	// user-supplied data passed to the interface init/finalize functions
	interface_data:     rawptr,
}

// The class structure for the GObject type.
//
// |[<!-- language="C" -->
// // Example of implementing a singleton using a constructor.
// static MySingleton *the_singleton = NULL;
//
// static GObject*
// my_singleton_constructor (GType                  type,
//                           guint                  n_construct_params,
//                           GObjectConstructParam *construct_params)
// {
//   GObject *object;
//
//   if (!the_singleton)
//     {
//       object = G_OBJECT_CLASS (parent_class)->constructor (type,
//                                                            n_construct_params,
//                                                            construct_params);
//       the_singleton = MY_SINGLETON (object);
//     }
//   else
//     object = g_object_ref (G_OBJECT (the_singleton));
//
//   return object;
// }
// ]|
ObjectClass :: struct {
	// the parent class
	g_type_class:                TypeClass,
	construct_properties:        ^glib.SList,
	// the @constructor function is called by g_object_new () to
	//  complete the object initialization after all the construction properties are
	//  set. The first thing a @constructor implementation must do is chain up to the
	//  @constructor of the parent class. Overriding @constructor should be rarely
	//  needed, e.g. to handle construct properties, or to implement singletons.
	constructor:                 #type proc "c" (
		type_: c.size_t,
		n_construct_properties: c.uint,
		construct_properties: ^ObjectConstructParam,
	) -> ^Object,
	// the generic setter for all properties of this type. Should be
	//  overridden for every type with properties. If implementations of
	//  @set_property don't emit property change notification explicitly, this will
	//  be done implicitly by the type system. However, if the notify signal is
	//  emitted explicitly, the type system will not emit it a second time.
	set_property:                #type proc "c" (
		object: ^Object,
		property_id: c.uint,
		value: ^Value,
		pspec: ^ParamSpec,
	),
	// the generic getter for all properties of this type. Should be
	//  overridden for every type with properties.
	get_property:                #type proc "c" (
		object: ^Object,
		property_id: c.uint,
		value: ^Value,
		pspec: ^ParamSpec,
	),
	// the @dispose function is supposed to drop all references to other
	//  objects, but keep the instance otherwise intact, so that client method
	//  invocations still work. It may be run multiple times (due to reference
	//  loops). Before returning, @dispose should chain up to the @dispose method
	//  of the parent class.
	dispose:                     #type proc "c" (object: ^Object),
	// instance finalization function, should finish the finalization of
	//  the instance begun in @dispose and chain up to the @finalize method of the
	//  parent class.
	finalize:                    #type proc "c" (object: ^Object),
	// emits property change notification for a bunch
	//  of properties. Overriding @dispatch_properties_changed should be rarely
	//  needed.
	dispatch_properties_changed: #type proc "c" (
		object: ^Object,
		n_pspecs: c.uint,
		pspecs: ^^ParamSpec,
	),
	// the class closure for the notify signal
	notify:                      #type proc "c" (object: ^Object, pspec: ^ParamSpec),
	// the @constructed function is called by g_object_new() as the
	//  final step of the object creation process.  At the point of the call, all
	//  construction properties have been set on the object.  The purpose of this
	//  call is to allow for object initialisation steps that can only be performed
	//  after construction properties have been set.  @constructed implementors
	//  should chain up to the @constructed call of their parent class to allow it
	//  to complete its initialisation.
	constructed:                 #type proc "c" (object: ^Object),
	flags:                       c.size_t,
	n_construct_properties:      c.size_t,
	pspecs:                      rawptr,
	n_pspecs:                    c.size_t,
	pdummy:                      [3]rawptr,
}

// The GObjectConstructParam struct is an auxiliary structure used to hand
// #GParamSpec/#GValue pairs to the @constructor of a #GObjectClass.
ObjectConstructParam :: struct {
	// the #GParamSpec of the construct parameter
	pspec: ^ParamSpec,
	// the value to set the parameter to
	value: ^Value,
}

// The class structure for the GParamSpec type.
// Normally, GParamSpec classes are filled by
// g_param_type_register_static().
ParamSpecClass :: struct {
	// the parent class
	g_type_class:      TypeClass,
	// the #GValue type for this parameter
	value_type:        c.size_t,
	// The instance finalization function (optional), should chain
	//  up to the finalize method of the parent class.
	finalize:          #type proc "c" (pspec: ^ParamSpec),
	// Resets a @value to the default value for this type
	//  (recommended, the default is g_value_reset()), see
	//  g_param_value_set_default().
	value_set_default: #type proc "c" (pspec: ^ParamSpec, value: ^Value),
	// Ensures that the contents of @value comply with the
	//  specifications set out by this type (optional), see
	//  g_param_value_validate().
	value_validate:    #type proc "c" (pspec: ^ParamSpec, value: ^Value) -> b32,
	// Compares @value1 with @value2 according to this type
	//  (recommended, the default is memcmp()), see g_param_values_cmp().
	values_cmp:        #type proc "c" (pspec: ^ParamSpec, value1: ^Value, value2: ^Value) -> c.int,
	// Checks if contents of @value comply with the specifications
	//   set out by this type, without modifying the value. This vfunc is optional.
	//   If it isn't set, GObject will use @value_validate. Since 2.74
	value_is_valid:    #type proc "c" (pspec: ^ParamSpec, value: ^Value) -> b32,
	dummy:             [3]rawptr,
}

// A #GParamSpecPool maintains a collection of #GParamSpecs which can be
// quickly accessed by owner and name.
//
// The implementation of the #GObject property system uses such a pool to
// store the #GParamSpecs of the properties all object types.
ParamSpecPool :: struct {}

// This structure is used to provide the type system with the information
// required to initialize and destruct (finalize) a parameter's class and
// instances thereof.
//
// The initialized structure is passed to the g_param_type_register_static()
// The type system will perform a deep copy of this structure, so its memory
// does not need to be persistent across invocation of
// g_param_type_register_static().
ParamSpecTypeInfo :: struct {
	// Size of the instance (object) structure.
	instance_size:     u16,
	// Prior to GLib 2.10, it specified the number of pre-allocated (cached) instances to reserve memory for (0 indicates no caching). Since GLib 2.10, it is ignored, since instances are allocated with the [slice allocator][glib-Memory-Slices] now.
	n_preallocs:       u16,
	// Location of the instance initialization function (optional).
	instance_init:     #type proc "c" (pspec: ^ParamSpec),
	// The #GType of values conforming to this #GParamSpec
	value_type:        c.size_t,
	// The instance finalization function (optional).
	finalize:          #type proc "c" (pspec: ^ParamSpec),
	// Resets a @value to the default value for @pspec
	//  (recommended, the default is g_value_reset()), see
	//  g_param_value_set_default().
	value_set_default: #type proc "c" (pspec: ^ParamSpec, value: ^Value),
	// Ensures that the contents of @value comply with the
	//  specifications set out by @pspec (optional), see
	//  g_param_value_validate().
	value_validate:    #type proc "c" (pspec: ^ParamSpec, value: ^Value) -> b32,
	// Compares @value1 with @value2 according to @pspec
	//  (recommended, the default is memcmp()), see g_param_values_cmp().
	values_cmp:        #type proc "c" (pspec: ^ParamSpec, value1: ^Value, value2: ^Value) -> c.int,
}

// The GParameter struct is an auxiliary structure used
// to hand parameter name/value pairs to g_object_newv().
Parameter :: struct {
	// the parameter name
	name:  cstring,
	// the parameter value
	value: Value,
}

// The #GSignalInvocationHint structure is used to pass on additional information
// to callbacks during a signal emission.
SignalInvocationHint :: struct {
	// The signal id of the signal invoking the callback
	signal_id: c.uint,
	// The detail passed on for this emission
	detail:    glib.Quark,
	// The stage the signal emission is currently in, this
	//  field will contain one of %G_SIGNAL_RUN_FIRST,
	//  %G_SIGNAL_RUN_LAST or %G_SIGNAL_RUN_CLEANUP and %G_SIGNAL_ACCUMULATOR_FIRST_RUN.
	//  %G_SIGNAL_ACCUMULATOR_FIRST_RUN is only set for the first run of the accumulator
	//  function for a signal emission.
	run_type:  SignalFlags,
}

// A structure holding in-depth information for a specific signal.
//
// See also: g_signal_query()
SignalQuery :: struct {
	// The signal id of the signal being queried, or 0 if the
	//  signal to be queried was unknown.
	signal_id:    c.uint,
	// The signal name.
	signal_name:  cstring,
	// The interface/instance type that this signal can be emitted for.
	itype:        c.size_t,
	// The signal flags as passed in to g_signal_new().
	signal_flags: SignalFlags,
	// The return type for user callbacks.
	return_type:  c.size_t,
	// The number of parameters that user callbacks take.
	n_params:     c.uint,
	// The individual parameter types for
	//  user callbacks, note that the effective callback signature is:
	//  |[<!-- language="C" -->
	//  @return_type callback (#gpointer     data1,
	//  [param_types param_names,]
	//  gpointer     data2);
	//  ]|
	param_types:  [^]c.size_t,
}

// An opaque structure used as the base of all classes.
TypeClass :: struct {
	g_type: c.size_t,
}

// A structure that provides information to the type system which is
// used specifically for managing fundamental types.
TypeFundamentalInfo :: struct {
	// #GTypeFundamentalFlags describing the characteristics of the fundamental type
	type_flags: TypeFundamentalFlags,
}

// This structure is used to provide the type system with the information
// required to initialize and destruct (finalize) a type's class and
// its instances.
//
// The initialized structure is passed to the g_type_register_static() function
// (or is copied into the provided #GTypeInfo structure in the
// g_type_plugin_complete_type_info()). The type system will perform a deep
// copy of this structure, so its memory does not need to be persistent
// across invocation of g_type_register_static().
TypeInfo :: struct {
	// Size of the class structure (required for interface, classed and instantiatable types)
	class_size:     u16,
	// Location of the base initialization function (optional)
	base_init:      BaseInitFunc,
	// Location of the base finalization function (optional)
	base_finalize:  BaseFinalizeFunc,
	// Location of the class initialization function for
	//  classed and instantiatable types. Location of the default vtable
	//  initialization function for interface types. (optional) This function
	//  is used both to fill in virtual functions in the class or default vtable,
	//  and to do type-specific setup such as registering signals and object
	//  properties.
	class_init:     ClassInitFunc,
	// Location of the class finalization function for
	//  classed and instantiatable types. Location of the default vtable
	//  finalization function for interface types. (optional)
	class_finalize: ClassFinalizeFunc,
	// User-supplied data passed to the class init/finalize functions
	class_data:     rawptr,
	// Size of the instance (object) structure (required for instantiatable types only)
	instance_size:  u16,
	// Prior to GLib 2.10, it specified the number of pre-allocated (cached) instances to reserve memory for (0 indicates no caching). Since GLib 2.10 this field is ignored.
	n_preallocs:    u16,
	// Location of the instance initialization function (optional, for instantiatable types only)
	instance_init:  InstanceInitFunc,
	// A #GTypeValueTable function table for generic handling of GValues
	//  of this type (usually only useful for fundamental types)
	value_table:    ^TypeValueTable,
}

// An opaque structure used as the base of all type instances.
TypeInstance :: struct {
	g_class: ^TypeClass,
}

// An opaque structure used as the base of all interface types.
TypeInterface :: struct {
	g_type:          c.size_t,
	g_instance_type: c.size_t,
}

// In order to implement dynamic loading of types based on #GTypeModule,
// the @load and @unload functions in #GTypeModuleClass must be implemented.
TypeModuleClass :: struct {
	// the parent class
	parent_class: ObjectClass,
	// loads the module and registers one or more types using
	//  g_type_module_register_type().
	load:         #type proc "c" (module: ^TypeModule) -> b32,
	// unloads the module
	unload:       #type proc "c" (module: ^TypeModule),
	reserved1:    #type proc "c" (),
	reserved2:    #type proc "c" (),
	reserved3:    #type proc "c" (),
	reserved4:    #type proc "c" (),
}

// The #GTypePlugin interface is used by the type system in order to handle
// the lifecycle of dynamically loaded types.
TypePluginClass :: struct {
	base_iface:              TypeInterface,
	// Increases the use count of the plugin.
	use_plugin:              TypePluginUse,
	// Decreases the use count of the plugin.
	unuse_plugin:            TypePluginUnuse,
	// Fills in the #GTypeInfo and
	//  #GTypeValueTable structs for the type. The structs are initialized
	//  with `memset(s, 0, sizeof (s))` before calling this function.
	complete_type_info:      TypePluginCompleteTypeInfo,
	// Fills in missing parts of the #GInterfaceInfo
	//  for the interface. The structs is initialized with
	//  `memset(s, 0, sizeof (s))` before calling this function.
	complete_interface_info: TypePluginCompleteInterfaceInfo,
}

// A structure holding information for a specific type.
//
// See also: g_type_query()
TypeQuery :: struct {
	// the #GType value of the type
	type_:         c.size_t,
	// the name of the type
	type_name:     cstring,
	// the size of the class structure
	class_size:    c.uint,
	// the size of the instance structure
	instance_size: c.uint,
}

// - `'i'`: Integers, passed as `collect_values[].v_int`
//   - `'l'`: Longs, passed as `collect_values[].v_long`
//   - `'d'`: Doubles, passed as `collect_values[].v_double`
//   - `'p'`: Pointers, passed as `collect_values[].v_pointer`
//
//   It should be noted that for variable argument list construction,
//   ANSI C promotes every type smaller than an integer to an int, and
//   floats to doubles. So for collection of short int or char, `'i'`
//   needs to be used, and for collection of floats `'d'`.
// The #GTypeValueTable provides the functions required by the #GValue
// implementation, to serve as a container for values of a type.
TypeValueTable :: struct {
	// Function to initialize a GValue
	value_init:         TypeValueInitFunc,
	// Function to free a GValue
	value_free:         TypeValueFreeFunc,
	// Function to copy a GValue
	value_copy:         TypeValueCopyFunc,
	// Function to peek the contents of a GValue if they fit
	//   into a pointer
	value_peek_pointer: TypeValuePeekPointerFunc,
	// A string format describing how to collect the contents of
	//   this value bit-by-bit. Each character in the format represents
	//   an argument to be collected, and the characters themselves indicate
	//   the type of the argument. Currently supported arguments are:
	collect_format:     cstring,
	// Function to initialize a GValue from the values
	//   collected from variadic arguments
	collect_value:      TypeValueCollectFunc,
	// Format description of the arguments to collect for @lcopy_value,
	//   analogous to @collect_format. Usually, @lcopy_format string consists
	//   only of `'p'`s to provide lcopy_value() with pointers to storage locations.
	lcopy_format:       cstring,
	// Function to store the contents of a value into the
	//   locations collected from variadic arguments
	lcopy_value:        TypeValueLCopyFunc,
}

// An opaque structure used to hold different types of values.
//
// Before it can be used, a `GValue` has to be initialized to a specific type by
// calling [method@GObject.Value.init] on it.
//
// Many types which are stored within a `GValue` need to allocate data on the
// heap, so [method@GObject.Value.unset] must always be called on a `GValue` to
// free any such data once you’re finished with the `GValue`, even if the
// `GValue` itself is stored on the stack.
//
// The data within the structure has protected scope: it is accessible only
// to functions within a [struct@GObject.TypeValueTable] structure, or
// implementations of the `g_value_*()` API. That is, code which implements new
// fundamental types.
//
// `GValue` users cannot make any assumptions about how data is stored
// within the 2 element @data union, and the @g_type member should
// only be accessed through the [func@GObject.VALUE_TYPE] macro and related
// macros.
Value :: struct {
	g_type: c.size_t,
	data:   [2]_Value__data__union,
}

// A `GValueArray` is a container structure to hold an array of generic values.
//
// The prime purpose of a `GValueArray` is for it to be used as an
// object property that holds an array of values. A `GValueArray` wraps
// an array of `GValue` elements in order for it to be used as a boxed
// type through `G_TYPE_VALUE_ARRAY`.
//
// `GValueArray` is deprecated in favour of `GArray` since GLib 2.32.
// It is possible to create a `GArray` that behaves like a `GValueArray`
// by using the size of `GValue` as the element size, and by setting
// [method@GObject.Value.unset] as the clear function using
// [func@GLib.Array.set_clear_func], for instance, the following code:
//
// ```c
//   GValueArray *array = g_value_array_new (10);
// ```
//
// can be replaced by:
//
// ```c
//   GArray *array = g_array_sized_new (FALSE, TRUE, sizeof (GValue), 10);
//   g_array_set_clear_func (array, (GDestroyNotify) g_value_unset);
// ```
ValueArray :: struct {
	// number of values contained in the array
	n_values:     c.uint,
	// array of values
	values:       ^Value,
	n_prealloced: c.uint,
}

// A structure containing a weak reference to a #GObject.
//
// A `GWeakRef` can either be empty (i.e. point to %NULL), or point to an
// object for as long as at least one "strong" reference to that object
// exists. Before the object's #GObjectClass.dispose method is called,
// every #GWeakRef associated with becomes empty (i.e. points to %NULL).
//
// Like #GValue, #GWeakRef can be statically allocated, stack- or
// heap-allocated, or embedded in larger structures.
//
// Unlike g_object_weak_ref() and g_object_add_weak_pointer(), this weak
// reference is thread-safe: converting a weak pointer to a reference is
// atomic with respect to invalidation of weak pointers to destroyed
// objects.
//
// If the object's #GObjectClass.dispose method results in additional
// references to the object being held (‘re-referencing’), any #GWeakRefs taken
// before it was disposed will continue to point to %NULL.  Any #GWeakRefs taken
// during disposal and after re-referencing, or after disposal has returned due
// to the re-referencing, will continue to point to the object until its refcount
// goes back to zero, at which point they too will be invalidated.
//
// It is invalid to take a #GWeakRef on an object during #GObjectClass.dispose
// without first having or creating a strong reference to the object.
WeakRef :: struct {
	priv: struct #raw_union {
		p: rawptr,
	},
}

// A union holding one collected value.
TypeCValue :: struct #raw_union {
	// the field for holding integer values
	v_int:     c.int,
	// the field for holding long integer values
	v_long:    c.long,
	// the field for holding 64 bit integer values
	v_int64:   i64,
	// the field for holding floating point values
	v_double:  c.double,
	// the field for holding pointers
	v_pointer: rawptr,
}

_Value__data__union :: struct #raw_union {
	v_int:     c.int,
	v_uint:    c.uint,
	v_long:    c.long,
	v_ulong:   c.ulong,
	v_int64:   i64,
	v_uint64:  u64,
	v_float:   c.float,
	v_double:  c.double,
	v_pointer: rawptr,
}

// `GObject` instance (or source) and another property on another `GObject`
// instance (or target).
//
// Whenever the source property changes, the same value is applied to the
// target property; for instance, the following binding:
//
// ```c
//   g_object_bind_property (object1, "property-a",
//                           object2, "property-b",
//                           G_BINDING_DEFAULT);
// ```
//
// will cause the property named "property-b" of @object2 to be updated
// every time [method@GObject.set] or the specific accessor changes the value of
// the property "property-a" of @object1.
//
// It is possible to create a bidirectional binding between two properties
// of two `GObject` instances, so that if either property changes, the
// other is updated as well, for instance:
//
// ```c
//   g_object_bind_property (object1, "property-a",
//                           object2, "property-b",
//                           G_BINDING_BIDIRECTIONAL);
// ```
//
// will keep the two properties in sync.
//
// It is also possible to set a custom transformation function (in both
// directions, in case of a bidirectional binding) to apply a custom
// transformation from the source value to the target value before
// applying it; for instance, the following binding:
//
// ```c
//   g_object_bind_property_full (adjustment1, "value",
//                                adjustment2, "value",
//                                G_BINDING_BIDIRECTIONAL,
//                                celsius_to_fahrenheit,
//                                fahrenheit_to_celsius,
//                                NULL, NULL);
// ```
//
// will keep the "value" property of the two adjustments in sync; the
// @celsius_to_fahrenheit function will be called whenever the "value"
// property of @adjustment1 changes and will transform the current value
// of the property before applying it to the "value" property of @adjustment2.
//
// Vice versa, the @fahrenheit_to_celsius function will be called whenever
// the "value" property of @adjustment2 changes, and will transform the
// current value of the property before applying it to the "value" property
// of @adjustment1.
//
// Note that #GBinding does not resolve cycles by itself; a cycle like
//
// ```
//   object1:propertyA -> object2:propertyB
//   object2:propertyB -> object3:propertyC
//   object3:propertyC -> object1:propertyA
// ```
//
// might lead to an infinite loop. The loop, in this particular case,
// can be avoided if the objects emit the `GObject::notify` signal only
// if the value has effectively been changed. A binding is implemented
// using the `GObject::notify` signal, so it is susceptible to all the
// various ways of blocking a signal emission, like [func@GObject.signal_stop_emission]
// or [func@GObject.signal_handler_block].
//
// A binding will be severed, and the resources it allocates freed, whenever
// either one of the `GObject` instances it refers to are finalized, or when
// the #GBinding instance loses its last reference.
//
// Bindings for languages with garbage collection can use
// [method@GObject.Binding.unbind] to explicitly release a binding between the source
// and target properties, instead of relying on the last reference on the
// binding, source, and target instances to drop.
// parent: Object
Binding :: struct {}

// `GBindingGroup` can be used to bind multiple properties
// from an object collectively.
//
// Use the various methods to bind properties from a single source
// object to multiple destination objects. Properties can be bound
// bidirectionally and are connected when the source object is set
// with [method@GObject.BindingGroup.set_source].
// parent: Object
BindingGroup :: struct {}

// A type for objects that have an initially floating reference.
//
// All the fields in the `GInitiallyUnowned` structure are private to the
// implementation and should never be accessed directly.
// parent: Object
InitiallyUnowned :: struct {
	g_type_instance: TypeInstance,
	ref_count:       c.uint,
	qdata:           ^glib.Data,
}

// The base object type.
//
// `GObject` is the fundamental type providing the common attributes and
// methods for all object types in GTK, Pango and other libraries
// based on GObject. The `GObject` class provides methods for object
// construction and destruction, property access methods, and signal
// support. Signals are described in detail [here](signals.html).
//
// For a tutorial on implementing a new `GObject` class, see [How to define and
// implement a new GObject](tutorial.html#how-to-define-and-implement-a-new-gobject).
// For a list of naming conventions for GObjects and their methods, see the
// [GType conventions](concepts.html#conventions). For the high-level concepts
// behind GObject, read
// [Instantiatable classed types: Objects](concepts.html#instantiatable-classed-types-objects).
//
// Since GLib 2.72, all `GObject`s are guaranteed to be aligned to at least the
// alignment of the largest basic GLib type (typically this is `guint64` or
// `gdouble`). If you need larger alignment for an element in a `GObject`, you
// should allocate it on the heap (aligned), or arrange for your `GObject` to be
// appropriately padded. This guarantee applies to the `GObject` (or derived)
// struct, the `GObjectClass` (or derived) struct, and any private data allocated
// by `G_ADD_PRIVATE()`.
Object :: struct {
	g_type_instance: TypeInstance,
	ref_count:       c.uint,
	qdata:           ^glib.Data,
}

// `GParamSpec` encapsulates the metadata required to specify parameters, such as `GObject` properties.
//
// ## Parameter names
//
// A property name consists of one or more segments consisting of ASCII letters
// and digits, separated by either the `-` or `_` character. The first
// character of a property name must be a letter. These are the same rules as
// for signal naming (see [func@GObject.signal_new]).
//
// When creating and looking up a `GParamSpec`, either separator can be
// used, but they cannot be mixed. Using `-` is considerably more
// efficient, and is the ‘canonical form’. Using `_` is discouraged.
ParamSpec :: struct {
	// private `GTypeInstance` portion
	g_type_instance: TypeInstance,
	// name of this parameter: always an interned string
	name:            cstring,
	// `GParamFlags` flags for this parameter
	flags:           ParamFlags,
	// the `GValue` type for this parameter
	value_type:      c.size_t,
	// `GType` type that uses (introduces) this parameter
	owner_type:      c.size_t,
	_nick:           cstring,
	_blurb:          cstring,
	qdata:           ^glib.Data,
	ref_count:       c.uint,
	param_id:        c.uint,
}

// A #GParamSpec derived structure that contains the meta data for boolean properties.
// parent: ParamSpec
ParamSpecBoolean :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// default value for the property specified
	default_value:   b32,
}

// A #GParamSpec derived structure that contains the meta data for boxed properties.
// parent: ParamSpec
ParamSpecBoxed :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
}

// A #GParamSpec derived structure that contains the meta data for character properties.
// parent: ParamSpec
ParamSpecChar :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// minimum value for the property specified
	minimum:         i8,
	// maximum value for the property specified
	maximum:         i8,
	// default value for the property specified
	default_value:   i8,
}

// A #GParamSpec derived structure that contains the meta data for double properties.
// parent: ParamSpec
ParamSpecDouble :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// minimum value for the property specified
	minimum:         c.double,
	// maximum value for the property specified
	maximum:         c.double,
	// default value for the property specified
	default_value:   c.double,
	// values closer than @epsilon will be considered identical
	//  by g_param_values_cmp(); the default value is 1e-90.
	epsilon:         c.double,
}

// A #GParamSpec derived structure that contains the meta data for enum
// properties.
// parent: ParamSpec
ParamSpecEnum :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// the #GEnumClass for the enum
	enum_class:      ^EnumClass,
	// default value for the property specified
	default_value:   c.int,
}

// A #GParamSpec derived structure that contains the meta data for flags
// properties.
// parent: ParamSpec
ParamSpecFlags :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// the #GFlagsClass for the flags
	flags_class:     ^FlagsClass,
	// default value for the property specified
	default_value:   c.uint,
}

// A #GParamSpec derived structure that contains the meta data for float properties.
// parent: ParamSpec
ParamSpecFloat :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// minimum value for the property specified
	minimum:         c.float,
	// maximum value for the property specified
	maximum:         c.float,
	// default value for the property specified
	default_value:   c.float,
	// values closer than @epsilon will be considered identical
	//  by g_param_values_cmp(); the default value is 1e-30.
	epsilon:         c.float,
}

// A #GParamSpec derived structure that contains the meta data for #GType properties.
// parent: ParamSpec
ParamSpecGType :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// a #GType whose subtypes can occur as values
	is_a_type:       c.size_t,
}

// A #GParamSpec derived structure that contains the meta data for integer properties.
// parent: ParamSpec
ParamSpecInt :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// minimum value for the property specified
	minimum:         c.int,
	// maximum value for the property specified
	maximum:         c.int,
	// default value for the property specified
	default_value:   c.int,
}

// A #GParamSpec derived structure that contains the meta data for 64bit integer properties.
// parent: ParamSpec
ParamSpecInt64 :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// minimum value for the property specified
	minimum:         i64,
	// maximum value for the property specified
	maximum:         i64,
	// default value for the property specified
	default_value:   i64,
}

// A #GParamSpec derived structure that contains the meta data for long integer properties.
// parent: ParamSpec
ParamSpecLong :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// minimum value for the property specified
	minimum:         c.long,
	// maximum value for the property specified
	maximum:         c.long,
	// default value for the property specified
	default_value:   c.long,
}

// A #GParamSpec derived structure that contains the meta data for object properties.
// parent: ParamSpec
ParamSpecObject :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
}

// A #GParamSpec derived structure that redirects operations to
// other types of #GParamSpec.
//
// All operations other than getting or setting the value are redirected,
// including accessing the nick and blurb, validating a value, and so
// forth.
//
// See g_param_spec_get_redirect_target() for retrieving the overridden
// property. #GParamSpecOverride is used in implementing
// g_object_class_override_property(), and will not be directly useful
// unless you are implementing a new base type similar to GObject.
// parent: ParamSpec
ParamSpecOverride :: struct {
	parent_instance: ParamSpec,
	overridden:      ^ParamSpec,
}

// A #GParamSpec derived structure that contains the meta data for %G_TYPE_PARAM
// properties.
// parent: ParamSpec
ParamSpecParam :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
}

// A #GParamSpec derived structure that contains the meta data for pointer properties.
// parent: ParamSpec
ParamSpecPointer :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
}

// A #GParamSpec derived structure that contains the meta data for string
// properties.
// parent: ParamSpec
ParamSpecString :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// default value for the property specified
	default_value:   cstring,
	// a string containing the allowed values for the first byte
	cset_first:      cstring,
	// a string containing the allowed values for the subsequent bytes
	cset_nth:        cstring,
	// the replacement byte for bytes which don't match @cset_first or @cset_nth.
	substitutor:     c.char,
	_bits_0:         bit_field u32 {
		null_fold_if_empty: u32 | 1,
		ensure_non_null:    u32 | 1,
	},
}

// A #GParamSpec derived structure that contains the meta data for unsigned character properties.
// parent: ParamSpec
ParamSpecUChar :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// minimum value for the property specified
	minimum:         u8,
	// maximum value for the property specified
	maximum:         u8,
	// default value for the property specified
	default_value:   u8,
}

// A #GParamSpec derived structure that contains the meta data for unsigned integer properties.
// parent: ParamSpec
ParamSpecUInt :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// minimum value for the property specified
	minimum:         c.uint,
	// maximum value for the property specified
	maximum:         c.uint,
	// default value for the property specified
	default_value:   c.uint,
}

// A #GParamSpec derived structure that contains the meta data for unsigned 64bit integer properties.
// parent: ParamSpec
ParamSpecUInt64 :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// minimum value for the property specified
	minimum:         u64,
	// maximum value for the property specified
	maximum:         u64,
	// default value for the property specified
	default_value:   u64,
}

// A #GParamSpec derived structure that contains the meta data for unsigned long integer properties.
// parent: ParamSpec
ParamSpecULong :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// minimum value for the property specified
	minimum:         c.ulong,
	// maximum value for the property specified
	maximum:         c.ulong,
	// default value for the property specified
	default_value:   c.ulong,
}

// A #GParamSpec derived structure that contains the meta data for unichar (unsigned integer) properties.
// parent: ParamSpec
ParamSpecUnichar :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// default value for the property specified
	default_value:   rune,
}

// A #GParamSpec derived structure that contains the meta data for #GValueArray properties.
// parent: ParamSpec
ParamSpecValueArray :: struct {
	// private #GParamSpec portion
	parent_instance:  ParamSpec,
	// a #GParamSpec describing the elements contained in arrays of this property, may be %NULL
	element_spec:     ^ParamSpec,
	// if greater than 0, arrays of this property will always have this many elements
	fixed_n_elements: c.uint,
}

// A #GParamSpec derived structure that contains the meta data for #GVariant properties.
//
// When comparing values with g_param_values_cmp(), scalar values with the same
// type will be compared with g_variant_compare(). Other non-%NULL variants will
// be checked for equality with g_variant_equal(), and their sort order is
// otherwise undefined. %NULL is ordered before non-%NULL variants. Two %NULL
// values compare equal.
// parent: ParamSpec
ParamSpecVariant :: struct {
	// private #GParamSpec portion
	parent_instance: ParamSpec,
	// a #GVariantType, or %NULL
	type_:           ^glib.VariantType,
	// a #GVariant, or %NULL
	default_value:   ^glib.Variant,
	padding:         [4]rawptr,
}

// `GSignalGroup` manages a collection of signals on a `GObject`.
//
// `GSignalGroup` simplifies the process of connecting  many signals to a `GObject`
// as a group. As such there is no API to disconnect a signal from the group.
//
// In particular, this allows you to:
//
//  - Change the target instance, which automatically causes disconnection
//    of the signals from the old instance and connecting to the new instance.
//  - Block and unblock signals as a group
//  - Ensuring that blocked state transfers across target instances.
//
// One place you might want to use such a structure is with `GtkTextView` and
// `GtkTextBuffer`. Often times, you'll need to connect to many signals on
// `GtkTextBuffer` from a `GtkTextView` subclass. This allows you to create a
// signal group during instance construction, simply bind the
// `GtkTextView:buffer` property to `GSignalGroup:target` and connect
// all the signals you need. When the `GtkTextView:buffer` property changes
// all of the signals will be transitioned correctly.
// parent: Object
SignalGroup :: struct {}

// `GTypeModule` provides a simple implementation of the `GTypePlugin`
// interface.
//
// The model of `GTypeModule` is a dynamically loaded module which
// implements some number of types and interface implementations.
//
// When the module is loaded, it registers its types and interfaces
// using [method@GObject.TypeModule.register_type] and
// [method@GObject.TypeModule.add_interface].
// As long as any instances of these types and interface implementations
// are in use, the module is kept loaded. When the types and interfaces
// are gone, the module may be unloaded. If the types and interfaces
// become used again, the module will be reloaded. Note that the last
// reference cannot be released from within the module code, since that
// would lead to the caller's code being unloaded before `g_object_unref()`
// returns to it.
//
// Keeping track of whether the module should be loaded or not is done by
// using a use count - it starts at zero, and whenever it is greater than
// zero, the module is loaded. The use count is maintained internally by
// the type system, but also can be explicitly controlled by
// [method@GObject.TypeModule.use] and [method@GObject.TypeModule.unuse].
// Typically, when loading a module for the first type, `g_type_module_use()`
// will be used to load it so that it can initialize its types. At some later
// point, when the module no longer needs to be loaded except for the type
// implementations it contains, `g_type_module_unuse()` is called.
//
// `GTypeModule` does not actually provide any implementation of module
// loading and unloading. To create a particular module type you must
// derive from `GTypeModule` and implement the load and unload functions
// in `GTypeModuleClass`.
// parent: Object
TypeModule :: struct {
	parent_instance: Object,
	use_count:       c.uint,
	type_infos:      ^glib.SList,
	interface_infos: ^glib.SList,
	// the name of the module
	name:            cstring,
}

// An interface that handles the lifecycle of dynamically loaded types.
//
// The GObject type system supports dynamic loading of types.
// It goes as follows:
//
// 1. The type is initially introduced (usually upon loading the module
//    the first time, or by your main application that knows what modules
//    introduces what types), like this:
//    ```c
//    new_type_id = g_type_register_dynamic (parent_type_id,
//                                           "TypeName",
//                                           new_type_plugin,
//                                           type_flags);
//    ```
//    where `new_type_plugin` is an implementation of the
//    `GTypePlugin` interface.
//
// 2. The type's implementation is referenced, e.g. through
//    [func@GObject.TypeClass.ref] or through [func@GObject.type_create_instance]
//    (this is being called by [ctor@GObject.Object.new]) or through one of the above
//    done on a type derived from `new_type_id`.
//
// 3. This causes the type system to load the type's implementation by calling
//    [method@GObject.TypePlugin.use] and [method@GObject.TypePlugin.complete_type_info]
//    on `new_type_plugin`.
//
// 4. At some point the type's implementation isn't required anymore, e.g. after
//    [method@GObject.TypeClass.unref] or [func@GObject.type_free_instance]
//    (called when the reference count of an instance drops to zero).
//
// 5. This causes the type system to throw away the information retrieved
//    from [method@GObject.TypePlugin.complete_type_info] and then it calls
//    [method@GObject.TypePlugin.unuse] on `new_type_plugin`.
//
// 6. Things may repeat from the second step.
//
// So basically, you need to implement a `GTypePlugin` type that
// carries a use_count, once use_count goes from zero to one, you need
// to load the implementation to successfully handle the upcoming
// [method@GObject.TypePlugin.complete_type_info] call. Later, maybe after
// succeeding use/unuse calls, once use_count drops to zero, you can
// unload the implementation again. The type system makes sure to call
// [method@GObject.TypePlugin.use] and [method@GObject.TypePlugin.complete_type_info]
// again when the type is needed again.
//
// [class@GObject.TypeModule] is an implementation of `GTypePlugin` that
// already implements most of this except for the actual module loading and
// unloading. It even handles multiple registered types per module.
TypePlugin :: struct {}

// Mask containing the bits of #GParamSpec.flags which are reserved for GLib.
PARAM_MASK :: 255
// #GParamFlags value alias for %G_PARAM_STATIC_NAME | %G_PARAM_STATIC_NICK | %G_PARAM_STATIC_BLURB.
//
// It is recommended to use this for all properties by default, as it allows for
// internal performance improvements in GObject.
//
// It is very rare that a property would have a dynamically constructed name,
// nickname or blurb.
//
// Since 2.13.0
PARAM_STATIC_STRINGS :: 224
// Minimum shift count to be used for user defined flags, to be stored in
// #GParamSpec.flags. The maximum allowed is 10.
PARAM_USER_SHIFT :: 8
// A mask for all #GSignalFlags bits.
SIGNAL_FLAGS_MASK :: 511
// A mask for all #GSignalMatchType bits.
SIGNAL_MATCH_MASK :: 63
// A bit in the type number that's supposed to be left untouched.
TYPE_FLAG_RESERVED_ID_BIT :: 1
// An integer constant that represents the number of identifiers reserved
// for types that are assigned at compile-time.
TYPE_FUNDAMENTAL_MAX :: 1020
// Shift value used in converting numbers to type IDs.
TYPE_FUNDAMENTAL_SHIFT :: 2
// First fundamental type number to create a new fundamental type id with
// G_TYPE_MAKE_FUNDAMENTAL() reserved for BSE.
TYPE_RESERVED_BSE_FIRST :: 32
// Last fundamental type number reserved for BSE.
TYPE_RESERVED_BSE_LAST :: 48
// First fundamental type number to create a new fundamental type id with
// G_TYPE_MAKE_FUNDAMENTAL() reserved for GLib.
TYPE_RESERVED_GLIB_FIRST :: 22
// Last fundamental type number reserved for GLib.
TYPE_RESERVED_GLIB_LAST :: 31
// First available fundamental type number to create new fundamental
// type id with G_TYPE_MAKE_FUNDAMENTAL().
TYPE_RESERVED_USER_FIRST :: 49
// The maximal number of #GTypeCValues which can be collected for a
// single #GValue.
VALUE_COLLECT_FORMAT_MAX_LENGTH :: 8
// Flag to indicate that a string in a [struct@GObject.Value] is canonical and
// will exist for the duration of the process.
//
// See [method@GObject.Value.set_interned_string].
//
// This flag should be checked by implementations of
// [callback@GObject.TypeValueFreeFunc], [callback@GObject.TypeValueCollectFunc]
// and [callback@GObject.TypeValueLCopyFunc].
VALUE_INTERNED_STRING :: 268435456
// Flag to indicate that allocated data in a [struct@GObject.Value] shouldn’t be
// copied.
//
// If passed to [func@GObject.VALUE_COLLECT], allocated data won’t be copied
// but used verbatim. This does not affect ref-counted types like objects.
//
// This does not affect usage of [method@GObject.Value.copy]: the data will
// be copied if it is not ref-counted.
//
// This flag should be checked by implementations of
// [callback@GObject.TypeValueFreeFunc], [callback@GObject.TypeValueCollectFunc]
// and [callback@GObject.TypeValueLCopyFunc].
VALUE_NOCOPY_CONTENTS :: 134217728

foreign import lib "system:gobject-2.0"

foreign lib {
	// Provide a copy of a boxed structure @src_boxed which is of type @boxed_type.
	// return transfer: full, nullable: false
	@(link_name = "g_boxed_copy")
	boxed_copy :: proc(boxed_type: c.size_t, src_boxed: rawptr) -> rawptr ---
	// Free the boxed structure @boxed which is of type @boxed_type.
	@(link_name = "g_boxed_free")
	boxed_free :: proc(boxed_type: c.size_t, boxed: rawptr) ---
	// This function creates a new %G_TYPE_BOXED derived type id for a new
	// boxed type with name @name.
	//
	// Boxed type handling functions have to be provided to copy and free
	// opaque boxed structures of this type.
	//
	// For the general case, it is recommended to use G_DEFINE_BOXED_TYPE()
	// instead of calling g_boxed_type_register_static() directly. The macro
	// will create the appropriate `*_get_type()` function for the boxed type.
	@(link_name = "g_boxed_type_register_static")
	boxed_type_register_static :: proc(name: cstring, boxed_copy: BoxedCopyFunc, boxed_free: BoxedFreeFunc) -> c.size_t ---
	// A #GClosureMarshal function for use with signals with handlers that
	// take two boxed pointers as arguments and return a boolean.  If you
	// have such a signal, you will probably also need to use an
	// accumulator, such as g_signal_accumulator_true_handled().
	@(link_name = "g_cclosure_marshal_BOOLEAN__BOXED_BOXED")
	cclosure_marshal_BOOLEAN__BOXED_BOXED :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with handlers that
	// take a flags type as an argument and return a boolean.  If you have
	// such a signal, you will probably also need to use an accumulator,
	// such as g_signal_accumulator_true_handled().
	@(link_name = "g_cclosure_marshal_BOOLEAN__FLAGS")
	cclosure_marshal_BOOLEAN__FLAGS :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with handlers that
	// take a #GObject and a pointer and produce a string.  It is highly
	// unlikely that your signal handler fits this description.
	@(link_name = "g_cclosure_marshal_STRING__OBJECT_POINTER")
	cclosure_marshal_STRING__OBJECT_POINTER :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// boolean argument.
	@(link_name = "g_cclosure_marshal_VOID__BOOLEAN")
	cclosure_marshal_VOID__BOOLEAN :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// argument which is any boxed pointer type.
	@(link_name = "g_cclosure_marshal_VOID__BOXED")
	cclosure_marshal_VOID__BOXED :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// character argument.
	@(link_name = "g_cclosure_marshal_VOID__CHAR")
	cclosure_marshal_VOID__CHAR :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with one
	// double-precision floating point argument.
	@(link_name = "g_cclosure_marshal_VOID__DOUBLE")
	cclosure_marshal_VOID__DOUBLE :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// argument with an enumerated type.
	@(link_name = "g_cclosure_marshal_VOID__ENUM")
	cclosure_marshal_VOID__ENUM :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// argument with a flags types.
	@(link_name = "g_cclosure_marshal_VOID__FLAGS")
	cclosure_marshal_VOID__FLAGS :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with one
	// single-precision floating point argument.
	@(link_name = "g_cclosure_marshal_VOID__FLOAT")
	cclosure_marshal_VOID__FLOAT :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// integer argument.
	@(link_name = "g_cclosure_marshal_VOID__INT")
	cclosure_marshal_VOID__INT :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with with a single
	// long integer argument.
	@(link_name = "g_cclosure_marshal_VOID__LONG")
	cclosure_marshal_VOID__LONG :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// #GObject argument.
	@(link_name = "g_cclosure_marshal_VOID__OBJECT")
	cclosure_marshal_VOID__OBJECT :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// argument of type #GParamSpec.
	@(link_name = "g_cclosure_marshal_VOID__PARAM")
	cclosure_marshal_VOID__PARAM :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single raw
	// pointer argument type.
	//
	// If it is possible, it is better to use one of the more specific
	// functions such as g_cclosure_marshal_VOID__OBJECT() or
	// g_cclosure_marshal_VOID__OBJECT().
	@(link_name = "g_cclosure_marshal_VOID__POINTER")
	cclosure_marshal_VOID__POINTER :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single string
	// argument.
	@(link_name = "g_cclosure_marshal_VOID__STRING")
	cclosure_marshal_VOID__STRING :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// unsigned character argument.
	@(link_name = "g_cclosure_marshal_VOID__UCHAR")
	cclosure_marshal_VOID__UCHAR :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with with a single
	// unsigned integer argument.
	@(link_name = "g_cclosure_marshal_VOID__UINT")
	cclosure_marshal_VOID__UINT :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with an unsigned int
	// and a pointer as arguments.
	@(link_name = "g_cclosure_marshal_VOID__UINT_POINTER")
	cclosure_marshal_VOID__UINT_POINTER :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// unsigned long integer argument.
	@(link_name = "g_cclosure_marshal_VOID__ULONG")
	cclosure_marshal_VOID__ULONG :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// #GVariant argument.
	@(link_name = "g_cclosure_marshal_VOID__VARIANT")
	cclosure_marshal_VOID__VARIANT :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with no arguments.
	@(link_name = "g_cclosure_marshal_VOID__VOID")
	cclosure_marshal_VOID__VOID :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A generic marshaller function implemented via
	// [libffi](http://sourceware.org/libffi/).
	//
	// Normally this function is not passed explicitly to g_signal_new(),
	// but used automatically by GLib when specifying a %NULL marshaller.
	@(link_name = "g_cclosure_marshal_generic")
	cclosure_marshal_generic :: proc(closure: ^Closure, return_gvalue: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// Disconnects a handler from @instance so it will not be called during
	// any future or currently ongoing emissions of the signal it has been
	// connected to. The @handler_id_ptr is then set to zero, which is never a valid handler ID value (see g_signal_connect()).
	//
	// If the handler ID is 0 then this function does nothing.
	//
	// There is also a macro version of this function so that the code
	// will be inlined.
	@(link_name = "g_clear_signal_handler")
	clear_signal_handler :: proc(handler_id_ptr: ^c.ulong, instance: ^Object) ---
	// This function is meant to be called from the `complete_type_info`
	// function of a #GTypePlugin implementation, as in the following
	// example:
	//
	// |[<!-- language="C" -->
	// static void
	// my_enum_complete_type_info (GTypePlugin     *plugin,
	//                             GType            g_type,
	//                             GTypeInfo       *info,
	//                             GTypeValueTable *value_table)
	// {
	//   static const GEnumValue values[] = {
	//     { MY_ENUM_FOO, "MY_ENUM_FOO", "foo" },
	//     { MY_ENUM_BAR, "MY_ENUM_BAR", "bar" },
	//     { 0, NULL, NULL }
	//   };
	//
	//   g_enum_complete_type_info (type, info, values);
	// }
	// ]|
	@(link_name = "g_enum_complete_type_info")
	enum_complete_type_info :: proc(g_enum_type: c.size_t, info: ^TypeInfo, const_values: [^]EnumValue) ---
	// Returns the #GEnumValue for a value.
	// return transfer: none, nullable: true
	@(link_name = "g_enum_get_value")
	enum_get_value :: proc(enum_class: ^EnumClass, value: c.int) -> ^EnumValue ---
	// Looks up a #GEnumValue by name.
	// return transfer: none, nullable: true
	@(link_name = "g_enum_get_value_by_name")
	enum_get_value_by_name :: proc(enum_class: ^EnumClass, name: cstring) -> ^EnumValue ---
	// Looks up a #GEnumValue by nickname.
	// return transfer: none, nullable: true
	@(link_name = "g_enum_get_value_by_nick")
	enum_get_value_by_nick :: proc(enum_class: ^EnumClass, nick: cstring) -> ^EnumValue ---
	// Registers a new static enumeration type with the name @name.
	//
	// It is normally more convenient to let [glib-mkenums][glib-mkenums],
	// generate a my_enum_get_type() function from a usual C enumeration
	// definition  than to write one yourself using g_enum_register_static().
	@(link_name = "g_enum_register_static")
	enum_register_static :: proc(name: cstring, const_static_values: [^]EnumValue) -> c.size_t ---
	// Pretty-prints @value in the form of the enum’s name.
	//
	// This is intended to be used for debugging purposes. The format of the output
	// may change in the future.
	// return transfer: full, nullable: false
	@(link_name = "g_enum_to_string")
	enum_to_string :: proc(g_enum_type: c.size_t, value: c.int) -> cstring ---
	// This function is meant to be called from the complete_type_info()
	// function of a #GTypePlugin implementation, see the example for
	// g_enum_complete_type_info() above.
	@(link_name = "g_flags_complete_type_info")
	flags_complete_type_info :: proc(g_flags_type: c.size_t, info: ^TypeInfo, const_values: [^]FlagsValue) ---
	// Returns the first #GFlagsValue which is set in @value.
	// return transfer: none, nullable: true
	@(link_name = "g_flags_get_first_value")
	flags_get_first_value :: proc(flags_class: ^FlagsClass, value: c.uint) -> ^FlagsValue ---
	// Looks up a #GFlagsValue by name.
	// return transfer: none, nullable: true
	@(link_name = "g_flags_get_value_by_name")
	flags_get_value_by_name :: proc(flags_class: ^FlagsClass, name: cstring) -> ^FlagsValue ---
	// Looks up a #GFlagsValue by nickname.
	// return transfer: none, nullable: true
	@(link_name = "g_flags_get_value_by_nick")
	flags_get_value_by_nick :: proc(flags_class: ^FlagsClass, nick: cstring) -> ^FlagsValue ---
	// Registers a new static flags type with the name @name.
	//
	// It is normally more convenient to let [glib-mkenums][glib-mkenums]
	// generate a my_flags_get_type() function from a usual C enumeration
	// definition than to write one yourself using g_flags_register_static().
	@(link_name = "g_flags_register_static")
	flags_register_static :: proc(name: cstring, const_static_values: [^]FlagsValue) -> c.size_t ---
	// Pretty-prints @value in the form of the flag names separated by ` | ` and
	// sorted. Any extra bits will be shown at the end as a hexadecimal number.
	//
	// This is intended to be used for debugging purposes. The format of the output
	// may change in the future.
	// return transfer: full, nullable: false
	@(link_name = "g_flags_to_string")
	flags_to_string :: proc(flags_type: c.size_t, value: c.uint) -> cstring ---
	@(link_name = "g_gtype_get_type")
	gtype_get_type :: proc() -> c.size_t ---
	// Creates a new #GParamSpecBoolean instance specifying a %G_TYPE_BOOLEAN
	// property. In many cases, it may be more appropriate to use an enum with
	// g_param_spec_enum(), both to improve code clarity by using explicitly named
	// values, and to allow for more values to be added in future without breaking
	// API.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_boolean")
	param_spec_boolean :: proc(name: cstring, nick: cstring, blurb: cstring, default_value: b32, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecBoxed instance specifying a %G_TYPE_BOXED
	// derived property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_boxed")
	param_spec_boxed :: proc(name: cstring, nick: cstring, blurb: cstring, boxed_type: c.size_t, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecChar instance specifying a %G_TYPE_CHAR property.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_char")
	param_spec_char :: proc(name: cstring, nick: cstring, blurb: cstring, minimum: i8, maximum: i8, default_value: i8, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecDouble instance specifying a %G_TYPE_DOUBLE
	// property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_double")
	param_spec_double :: proc(name: cstring, nick: cstring, blurb: cstring, minimum: c.double, maximum: c.double, default_value: c.double, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecEnum instance specifying a %G_TYPE_ENUM
	// property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_enum")
	param_spec_enum :: proc(name: cstring, nick: cstring, blurb: cstring, enum_type: c.size_t, default_value: c.int, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecFlags instance specifying a %G_TYPE_FLAGS
	// property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_flags")
	param_spec_flags :: proc(name: cstring, nick: cstring, blurb: cstring, flags_type: c.size_t, default_value: c.uint, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecFloat instance specifying a %G_TYPE_FLOAT property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_float")
	param_spec_float :: proc(name: cstring, nick: cstring, blurb: cstring, minimum: c.float, maximum: c.float, default_value: c.float, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecGType instance specifying a
	// %G_TYPE_GTYPE property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_gtype")
	param_spec_gtype :: proc(name: cstring, nick: cstring, blurb: cstring, is_a_type: c.size_t, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecInt instance specifying a %G_TYPE_INT property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_int")
	param_spec_int :: proc(name: cstring, nick: cstring, blurb: cstring, minimum: c.int, maximum: c.int, default_value: c.int, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecInt64 instance specifying a %G_TYPE_INT64 property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_int64")
	param_spec_int64 :: proc(name: cstring, nick: cstring, blurb: cstring, minimum: i64, maximum: i64, default_value: i64, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecLong instance specifying a %G_TYPE_LONG property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_long")
	param_spec_long :: proc(name: cstring, nick: cstring, blurb: cstring, minimum: c.long, maximum: c.long, default_value: c.long, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecBoxed instance specifying a %G_TYPE_OBJECT
	// derived property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_object")
	param_spec_object :: proc(name: cstring, nick: cstring, blurb: cstring, object_type: c.size_t, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecParam instance specifying a %G_TYPE_PARAM
	// property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_param")
	param_spec_param :: proc(name: cstring, nick: cstring, blurb: cstring, param_type: c.size_t, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecPointer instance specifying a pointer property.
	// Where possible, it is better to use g_param_spec_object() or
	// g_param_spec_boxed() to expose memory management information.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_pointer")
	param_spec_pointer :: proc(name: cstring, nick: cstring, blurb: cstring, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecString instance.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_string")
	param_spec_string :: proc(name: cstring, nick: cstring, blurb: cstring, default_value: cstring, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecUChar instance specifying a %G_TYPE_UCHAR property.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_uchar")
	param_spec_uchar :: proc(name: cstring, nick: cstring, blurb: cstring, minimum: u8, maximum: u8, default_value: u8, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecUInt instance specifying a %G_TYPE_UINT property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_uint")
	param_spec_uint :: proc(name: cstring, nick: cstring, blurb: cstring, minimum: c.uint, maximum: c.uint, default_value: c.uint, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecUInt64 instance specifying a %G_TYPE_UINT64
	// property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_uint64")
	param_spec_uint64 :: proc(name: cstring, nick: cstring, blurb: cstring, minimum: u64, maximum: u64, default_value: u64, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecULong instance specifying a %G_TYPE_ULONG
	// property.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_ulong")
	param_spec_ulong :: proc(name: cstring, nick: cstring, blurb: cstring, minimum: c.ulong, maximum: c.ulong, default_value: c.ulong, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecUnichar instance specifying a %G_TYPE_UINT
	// property. #GValue structures for this property can be accessed with
	// g_value_set_uint() and g_value_get_uint().
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_unichar")
	param_spec_unichar :: proc(name: cstring, nick: cstring, blurb: cstring, default_value: rune, flags: ParamFlags) -> ^ParamSpec ---
	// Creates a new #GParamSpecVariant instance specifying a #GVariant
	// property.
	//
	// If @default_value is floating, it is consumed.
	//
	// See g_param_spec_internal() for details on property names.
	// return transfer: full, nullable: false
	@(link_name = "g_param_spec_variant")
	param_spec_variant :: proc(name: cstring, nick: cstring, blurb: cstring, type_: ^glib.VariantType, default_value: ^glib.Variant, flags: ParamFlags) -> ^ParamSpec ---
	// Registers @name as the name of a new static type derived
	// from %G_TYPE_PARAM.
	//
	// The type system uses the information contained in the #GParamSpecTypeInfo
	// structure pointed to by @info to manage the #GParamSpec type and its
	// instances.
	@(link_name = "g_param_type_register_static")
	param_type_register_static :: proc(name: cstring, pspec_info: ^ParamSpecTypeInfo) -> c.size_t ---
	// Transforms @src_value into @dest_value if possible, and then
	// validates @dest_value, in order for it to conform to @pspec.  If
	// @strict_validation is %TRUE this function will only succeed if the
	// transformed @dest_value complied to @pspec without modifications.
	//
	// See also g_value_type_transformable(), g_value_transform() and
	// g_param_value_validate().
	@(link_name = "g_param_value_convert")
	param_value_convert :: proc(pspec: ^ParamSpec, src_value: ^Value, dest_value: ^Value, strict_validation: b32) -> b32 ---
	// Checks whether @value contains the default value as specified in @pspec.
	@(link_name = "g_param_value_defaults")
	param_value_defaults :: proc(pspec: ^ParamSpec, value: ^Value) -> b32 ---
	// Return whether the contents of @value comply with the specifications
	// set out by @pspec.
	@(link_name = "g_param_value_is_valid")
	param_value_is_valid :: proc(pspec: ^ParamSpec, value: ^Value) -> b32 ---
	// Sets @value to its default value as specified in @pspec.
	@(link_name = "g_param_value_set_default")
	param_value_set_default :: proc(pspec: ^ParamSpec, value: ^Value) ---
	// Ensures that the contents of @value comply with the specifications
	// set out by @pspec. For example, a #GParamSpecInt might require
	// that integers stored in @value may not be smaller than -42 and not be
	// greater than +42. If @value contains an integer outside of this range,
	// it is modified accordingly, so the resulting value will fit into the
	// range -42 .. +42.
	@(link_name = "g_param_value_validate")
	param_value_validate :: proc(pspec: ^ParamSpec, value: ^Value) -> b32 ---
	// Compares @value1 with @value2 according to @pspec, and return -1, 0 or +1,
	// if @value1 is found to be less than, equal to or greater than @value2,
	// respectively.
	@(link_name = "g_param_values_cmp")
	param_values_cmp :: proc(pspec: ^ParamSpec, value1: ^Value, value2: ^Value) -> c.int ---
	// Creates a new %G_TYPE_POINTER derived type id for a new
	// pointer type with name @name.
	@(link_name = "g_pointer_type_register_static")
	pointer_type_register_static :: proc(name: cstring) -> c.size_t ---
	// A predefined #GSignalAccumulator for signals intended to be used as a
	// hook for application code to provide a particular value.  Usually
	// only one such value is desired and multiple handlers for the same
	// signal don't make much sense (except for the case of the default
	// handler defined in the class structure, in which case you will
	// usually want the signal connection to override the class handler).
	//
	// This accumulator will use the return value from the first signal
	// handler that is run as the return value for the signal and not run
	// any further handlers (ie: the first handler "wins").
	@(link_name = "g_signal_accumulator_first_wins")
	signal_accumulator_first_wins :: proc(ihint: ^SignalInvocationHint, return_accu: ^Value, handler_return: ^Value, dummy: rawptr) -> b32 ---
	// A predefined #GSignalAccumulator for signals that return a
	// boolean values. The behavior that this accumulator gives is
	// that a return of %TRUE stops the signal emission: no further
	// callbacks will be invoked, while a return of %FALSE allows
	// the emission to continue. The idea here is that a %TRUE return
	// indicates that the callback handled the signal, and no further
	// handling is needed.
	@(link_name = "g_signal_accumulator_true_handled")
	signal_accumulator_true_handled :: proc(ihint: ^SignalInvocationHint, return_accu: ^Value, handler_return: ^Value, dummy: rawptr) -> b32 ---
	// Adds an emission hook for a signal, which will get called for any emission
	// of that signal, independent of the instance. This is possible only
	// for signals which don't have %G_SIGNAL_NO_HOOKS flag set.
	@(link_name = "g_signal_add_emission_hook")
	signal_add_emission_hook :: proc(signal_id: c.uint, detail: glib.Quark, hook_func: SignalEmissionHook, hook_data: rawptr, data_destroy: glib.DestroyNotify) -> c.ulong ---
	// Calls the original class closure of a signal. This function should only
	// be called from an overridden class closure; see
	// g_signal_override_class_closure() and
	// g_signal_override_class_handler().
	@(link_name = "g_signal_chain_from_overridden")
	signal_chain_from_overridden :: proc(instance_and_params: [^]Value, return_value: ^Value) ---
	// Connects a closure to a signal for a particular object.
	//
	// If @closure is a floating reference (see g_closure_sink()), this function
	// takes ownership of @closure.
	//
	// This function cannot fail. If the given signal name doesn’t exist,
	// a critical warning is emitted. No validation is performed on the
	// ‘detail’ string when specified in @detailed_signal, other than a
	// non-empty check.
	//
	// Refer to the [signals documentation](signals.html) for more
	// details.
	@(link_name = "g_signal_connect_closure")
	signal_connect_closure :: proc(instance: ^Object, detailed_signal: cstring, closure: ^Closure, after: b32) -> c.ulong ---
	// Connects a closure to a signal for a particular object.
	//
	// If @closure is a floating reference (see g_closure_sink()), this function
	// takes ownership of @closure.
	//
	// This function cannot fail. If the given signal name doesn’t exist,
	// a critical warning is emitted. No validation is performed on the
	// ‘detail’ string when specified in @detailed_signal, other than a
	// non-empty check.
	//
	// Refer to the [signals documentation](signals.html) for more
	// details.
	@(link_name = "g_signal_connect_closure_by_id")
	signal_connect_closure_by_id :: proc(instance: ^Object, signal_id: c.uint, detail: glib.Quark, closure: ^Closure, after: b32) -> c.ulong ---
	// Emits a signal. Signal emission is done synchronously.
	// The method will only return control after all handlers are called or signal emission was stopped.
	//
	// Note that g_signal_emitv() doesn't change @return_value if no handlers are
	// connected, in contrast to g_signal_emit() and g_signal_emit_valist().
	@(link_name = "g_signal_emitv")
	signal_emitv :: proc(instance_and_params: [^]Value, signal_id: c.uint, detail: glib.Quark, return_value: ^Value) ---
	// Returns the invocation hint of the innermost signal emission of instance.
	// return transfer: none, nullable: true
	@(link_name = "g_signal_get_invocation_hint")
	signal_get_invocation_hint :: proc(instance: ^Object) -> ^SignalInvocationHint ---
	// Blocks a handler of an instance so it will not be called during any
	// signal emissions unless it is unblocked again. Thus "blocking" a
	// signal handler means to temporarily deactivate it, a signal handler
	// has to be unblocked exactly the same amount of times it has been
	// blocked before to become active again.
	//
	// The @handler_id has to be a valid signal handler id, connected to a
	// signal of @instance.
	@(link_name = "g_signal_handler_block")
	signal_handler_block :: proc(instance: ^Object, handler_id: c.ulong) ---
	// Disconnects a handler from an instance so it will not be called during
	// any future or currently ongoing emissions of the signal it has been
	// connected to. The @handler_id becomes invalid and may be reused.
	//
	// The @handler_id has to be a valid signal handler id, connected to a
	// signal of @instance.
	@(link_name = "g_signal_handler_disconnect")
	signal_handler_disconnect :: proc(instance: ^Object, handler_id: c.ulong) ---
	// Finds the first signal handler that matches certain selection criteria.
	// The criteria mask is passed as an OR-ed combination of #GSignalMatchType
	// flags, and the criteria values are passed as arguments.
	// The match @mask has to be non-0 for successful matches.
	// If no handler was found, 0 is returned.
	@(link_name = "g_signal_handler_find")
	signal_handler_find :: proc(instance: ^Object, mask: SignalMatchType, signal_id: c.uint, detail: glib.Quark, closure: ^Closure, func: rawptr, data: rawptr) -> c.ulong ---
	// Returns whether @handler_id is the ID of a handler connected to @instance.
	@(link_name = "g_signal_handler_is_connected")
	signal_handler_is_connected :: proc(instance: ^Object, handler_id: c.ulong) -> b32 ---
	// Undoes the effect of a previous g_signal_handler_block() call.  A
	// blocked handler is skipped during signal emissions and will not be
	// invoked, unblocking it (for exactly the amount of times it has been
	// blocked before) reverts its "blocked" state, so the handler will be
	// recognized by the signal system and is called upon future or
	// currently ongoing signal emissions (since the order in which
	// handlers are called during signal emissions is deterministic,
	// whether the unblocked handler in question is called as part of a
	// currently ongoing emission depends on how far that emission has
	// proceeded yet).
	//
	// The @handler_id has to be a valid id of a signal handler that is
	// connected to a signal of @instance and is currently blocked.
	@(link_name = "g_signal_handler_unblock")
	signal_handler_unblock :: proc(instance: ^Object, handler_id: c.ulong) ---
	// Blocks all handlers on an instance that match a certain selection criteria.
	//
	// The criteria mask is passed as a combination of #GSignalMatchType flags, and
	// the criteria values are passed as arguments. A handler must match on all
	// flags set in @mask to be blocked (i.e. the match is conjunctive).
	//
	// Passing at least one of the %G_SIGNAL_MATCH_ID, %G_SIGNAL_MATCH_CLOSURE,
	// %G_SIGNAL_MATCH_FUNC
	// or %G_SIGNAL_MATCH_DATA match flags is required for successful matches.
	// If no handlers were found, 0 is returned, the number of blocked handlers
	// otherwise.
	//
	// Support for %G_SIGNAL_MATCH_ID was added in GLib 2.78.
	@(link_name = "g_signal_handlers_block_matched")
	signal_handlers_block_matched :: proc(instance: ^Object, mask: SignalMatchType, signal_id: c.uint, detail: glib.Quark, closure: ^Closure, func: rawptr, data: rawptr) -> c.uint ---
	// Destroy all signal handlers of a type instance. This function is
	// an implementation detail of the #GObject dispose implementation,
	// and should not be used outside of the type system.
	@(link_name = "g_signal_handlers_destroy")
	signal_handlers_destroy :: proc(instance: ^Object) ---
	// Disconnects all handlers on an instance that match a certain
	// selection criteria.
	//
	// The criteria mask is passed as a combination of #GSignalMatchType flags, and
	// the criteria values are passed as arguments. A handler must match on all
	// flags set in @mask to be disconnected (i.e. the match is conjunctive).
	//
	// Passing at least one of the %G_SIGNAL_MATCH_ID, %G_SIGNAL_MATCH_CLOSURE,
	// %G_SIGNAL_MATCH_FUNC or
	// %G_SIGNAL_MATCH_DATA match flags is required for successful
	// matches.  If no handlers were found, 0 is returned, the number of
	// disconnected handlers otherwise.
	//
	// Support for %G_SIGNAL_MATCH_ID was added in GLib 2.78.
	@(link_name = "g_signal_handlers_disconnect_matched")
	signal_handlers_disconnect_matched :: proc(instance: ^Object, mask: SignalMatchType, signal_id: c.uint, detail: glib.Quark, closure: ^Closure, func: rawptr, data: rawptr) -> c.uint ---
	// Unblocks all handlers on an instance that match a certain selection
	// criteria.
	//
	// The criteria mask is passed as a combination of #GSignalMatchType flags, and
	// the criteria values are passed as arguments. A handler must match on all
	// flags set in @mask to be unblocked (i.e. the match is conjunctive).
	//
	// Passing at least one of the %G_SIGNAL_MATCH_ID, %G_SIGNAL_MATCH_CLOSURE,
	// %G_SIGNAL_MATCH_FUNC
	// or %G_SIGNAL_MATCH_DATA match flags is required for successful matches.
	// If no handlers were found, 0 is returned, the number of unblocked handlers
	// otherwise. The match criteria should not apply to any handlers that are
	// not currently blocked.
	//
	// Support for %G_SIGNAL_MATCH_ID was added in GLib 2.78.
	@(link_name = "g_signal_handlers_unblock_matched")
	signal_handlers_unblock_matched :: proc(instance: ^Object, mask: SignalMatchType, signal_id: c.uint, detail: glib.Quark, closure: ^Closure, func: rawptr, data: rawptr) -> c.uint ---
	// Returns whether there are any handlers connected to @instance for the
	// given signal id and detail.
	//
	// If @detail is 0 then it will only match handlers that were connected
	// without detail.  If @detail is non-zero then it will match handlers
	// connected both without detail and with the given detail.  This is
	// consistent with how a signal emitted with @detail would be delivered
	// to those handlers.
	//
	// Since 2.46 this also checks for a non-default class closure being
	// installed, as this is basically always what you want.
	//
	// One example of when you might use this is when the arguments to the
	// signal are difficult to compute. A class implementor may opt to not
	// emit the signal if no one is attached anyway, thus saving the cost
	// of building the arguments.
	@(link_name = "g_signal_has_handler_pending")
	signal_has_handler_pending :: proc(instance: ^Object, signal_id: c.uint, detail: glib.Quark, may_be_blocked: b32) -> b32 ---
	// Validate a signal name. This can be useful for dynamically-generated signals
	// which need to be validated at run-time before actually trying to create them.
	//
	// See [func@GObject.signal_new] for details of the rules for valid names.
	// The rules for signal names are the same as those for property names.
	@(link_name = "g_signal_is_valid_name")
	signal_is_valid_name :: proc(name: cstring) -> b32 ---
	// Lists the signals by id that a certain instance or interface type
	// created. Further information about the signals can be acquired through
	// g_signal_query().
	// return transfer: full, nullable: false
	@(link_name = "g_signal_list_ids")
	signal_list_ids :: proc(itype: c.size_t, n_ids: ^c.uint) -> [^]c.uint ---
	// Given the name of the signal and the type of object it connects to, gets
	// the signal's identifying integer. Emitting the signal by number is
	// somewhat faster than using the name each time.
	//
	// Also tries the ancestors of the given type.
	//
	// The type class passed as @itype must already have been instantiated (for
	// example, using g_type_class_ref()) for this function to work, as signals are
	// always installed during class initialization.
	//
	// See g_signal_new() for details on allowed signal names.
	@(link_name = "g_signal_lookup")
	signal_lookup :: proc(name: cstring, itype: c.size_t) -> c.uint ---
	// Given the signal's identifier, finds its name.
	//
	// Two different signals may have the same name, if they have differing types.
	// return transfer: none, nullable: true
	@(link_name = "g_signal_name")
	signal_name :: proc(signal_id: c.uint) -> cstring ---
	// Overrides the class closure (i.e. the default handler) for the given signal
	// for emissions on instances of @instance_type. @instance_type must be derived
	// from the type to which the signal belongs.
	//
	// See g_signal_chain_from_overridden() and
	// g_signal_chain_from_overridden_handler() for how to chain up to the
	// parent class closure from inside the overridden one.
	@(link_name = "g_signal_override_class_closure")
	signal_override_class_closure :: proc(signal_id: c.uint, instance_type: c.size_t, class_closure: ^Closure) ---
	// Overrides the class closure (i.e. the default handler) for the
	// given signal for emissions on instances of @instance_type with
	// callback @class_handler. @instance_type must be derived from the
	// type to which the signal belongs.
	//
	// See g_signal_chain_from_overridden() and
	// g_signal_chain_from_overridden_handler() for how to chain up to the
	// parent class closure from inside the overridden one.
	@(link_name = "g_signal_override_class_handler")
	signal_override_class_handler :: proc(signal_name: cstring, instance_type: c.size_t, class_handler: Callback) ---
	// Internal function to parse a signal name into its @signal_id
	// and @detail quark.
	@(link_name = "g_signal_parse_name")
	signal_parse_name :: proc(detailed_signal: cstring, itype: c.size_t, signal_id_p: ^c.uint, detail_p: ^glib.Quark, force_detail_quark: b32) -> b32 ---
	// Queries the signal system for in-depth information about a
	// specific signal. This function will fill in a user-provided
	// structure to hold signal-specific information. If an invalid
	// signal id is passed in, the @signal_id member of the #GSignalQuery
	// is 0. All members filled into the #GSignalQuery structure should
	// be considered constant and have to be left untouched.
	@(link_name = "g_signal_query")
	signal_query :: proc(signal_id: c.uint, query: ^SignalQuery) ---
	// Deletes an emission hook.
	@(link_name = "g_signal_remove_emission_hook")
	signal_remove_emission_hook :: proc(signal_id: c.uint, hook_id: c.ulong) ---
	// Stops a signal's current emission.
	//
	// This will prevent the default method from running, if the signal was
	// %G_SIGNAL_RUN_LAST and you connected normally (i.e. without the "after"
	// flag).
	//
	// Prints a warning if used on a signal which isn't being emitted.
	@(link_name = "g_signal_stop_emission")
	signal_stop_emission :: proc(instance: ^Object, signal_id: c.uint, detail: glib.Quark) ---
	// Stops a signal's current emission.
	//
	// This is just like g_signal_stop_emission() except it will look up the
	// signal id for you.
	@(link_name = "g_signal_stop_emission_by_name")
	signal_stop_emission_by_name :: proc(instance: ^Object, detailed_signal: cstring) ---
	// Creates a new closure which invokes the function found at the offset
	// @struct_offset in the class structure of the interface or classed type
	// identified by @itype.
	@(link_name = "g_signal_type_cclosure_new")
	signal_type_cclosure_new :: proc(itype: c.size_t, struct_offset: c.uint) -> ^Closure ---
	// Set the callback for a source as a #GClosure.
	//
	// If the source is not one of the standard GLib types, the @closure_callback
	// and @closure_marshal fields of the #GSourceFuncs structure must have been
	// filled in with pointers to appropriate functions.
	@(link_name = "g_source_set_closure")
	source_set_closure :: proc(source: ^glib.Source, closure: ^Closure) ---
	// Sets a dummy callback for @source. The callback will do nothing, and
	// if the source expects a #gboolean return value, it will return %TRUE.
	// (If the source expects any other type of return value, it will return
	// a 0/%NULL value; whatever g_value_init() initializes a #GValue to for
	// that type.)
	//
	// If the source is not one of the standard GLib types, the
	// @closure_callback and @closure_marshal fields of the #GSourceFuncs
	// structure must have been filled in with pointers to appropriate
	// functions.
	@(link_name = "g_source_set_dummy_callback")
	source_set_dummy_callback :: proc(source: ^glib.Source) ---
	// Return a newly allocated string, which describes the contents of a
	// #GValue.  The main purpose of this function is to describe #GValue
	// contents for debugging output, the way in which the contents are
	// described may change between different GLib versions.
	// return transfer: full, nullable: false
	@(link_name = "g_strdup_value_contents")
	strdup_value_contents :: proc(value: ^Value) -> cstring ---
	// Registers a private class structure for a classed type;
	// when the class is allocated, the private structures for
	// the class and all of its parent types are allocated
	// sequentially in the same memory block as the public
	// structures, and are zero-filled.
	//
	// This function should be called in the
	// type's get_type() function after the type is registered.
	// The private structure can be retrieved using the
	// G_TYPE_CLASS_GET_PRIVATE() macro.
	@(link_name = "g_type_add_class_private")
	type_add_class_private :: proc(class_type: c.size_t, private_size: c.size_t) ---
	@(link_name = "g_type_add_instance_private")
	type_add_instance_private :: proc(class_type: c.size_t, private_size: c.size_t) -> c.int ---
	// Adds @interface_type to the dynamic @instance_type. The information
	// contained in the #GTypePlugin structure pointed to by @plugin
	// is used to manage the relationship.
	@(link_name = "g_type_add_interface_dynamic")
	type_add_interface_dynamic :: proc(instance_type: c.size_t, interface_type: c.size_t, plugin: ^TypePlugin) ---
	// Adds @interface_type to the static @instance_type.
	// The information contained in the #GInterfaceInfo structure
	// pointed to by @info is used to manage the relationship.
	@(link_name = "g_type_add_interface_static")
	type_add_interface_static :: proc(instance_type: c.size_t, interface_type: c.size_t, info: ^InterfaceInfo) ---
	@(link_name = "g_type_check_class_is_a")
	type_check_class_is_a :: proc(g_class: ^TypeClass, is_a_type: c.size_t) -> b32 ---
	// Private helper function to aid implementation of the
	// G_TYPE_CHECK_INSTANCE() macro.
	@(link_name = "g_type_check_instance")
	type_check_instance :: proc(instance: ^TypeInstance) -> b32 ---
	@(link_name = "g_type_check_instance_is_a")
	type_check_instance_is_a :: proc(instance: ^TypeInstance, iface_type: c.size_t) -> b32 ---
	@(link_name = "g_type_check_instance_is_fundamentally_a")
	type_check_instance_is_fundamentally_a :: proc(instance: ^TypeInstance, fundamental_type: c.size_t) -> b32 ---
	@(link_name = "g_type_check_is_value_type")
	type_check_is_value_type :: proc(type_: c.size_t) -> b32 ---
	@(link_name = "g_type_check_value")
	type_check_value :: proc(value: ^Value) -> b32 ---
	@(link_name = "g_type_check_value_holds")
	type_check_value_holds :: proc(value: ^Value, type_: c.size_t) -> b32 ---
	// Return a newly allocated and 0-terminated array of type IDs, listing
	// the child types of @type.
	// return transfer: full, nullable: false
	@(link_name = "g_type_children")
	type_children :: proc(type_: c.size_t, n_children: ^c.uint) -> [^]c.size_t ---
	@(link_name = "g_type_class_adjust_private_offset")
	type_class_adjust_private_offset :: proc(g_class: rawptr, private_size_or_offset: ^c.int) ---
	// Retrieves the type class of the given @type.
	//
	// This function will create the class on demand if it does not exist
	// already.
	//
	// If you don't want to create the class, use g_type_class_peek() instead.
	@(link_name = "g_type_class_get")
	type_class_get :: proc(type_: c.size_t) -> ^TypeClass ---
	// Retrieves the class for a give type.
	//
	// This function is essentially the same as g_type_class_get(),
	// except that the class may have not been instantiated yet.
	//
	// As a consequence, this function may return %NULL if the class
	// of the type passed in does not currently exist (hasn't been
	// referenced before).
	// return transfer: none, nullable: true
	@(link_name = "g_type_class_peek")
	type_class_peek :: proc(type_: c.size_t) -> ^TypeClass ---
	// A more efficient version of g_type_class_peek() which works only for
	// static types.
	// return transfer: none, nullable: true
	@(link_name = "g_type_class_peek_static")
	type_class_peek_static :: proc(type_: c.size_t) -> ^TypeClass ---
	// Increments the reference count of the class structure belonging to
	// @type.
	//
	// This function will demand-create the class if it doesn't exist already.
	@(link_name = "g_type_class_ref")
	type_class_ref :: proc(type_: c.size_t) -> ^TypeClass ---
	// Returns the default interface vtable for the given @g_type.
	//
	// If the type is not currently in use, then the default vtable
	// for the type will be created and initialized by calling
	// the base interface init and default vtable init functions for
	// the type (the @base_init and @class_init members of #GTypeInfo).
	//
	// If you don't want to create the interface vtable, you should use
	// g_type_default_interface_peek() instead.
	//
	// Calling g_type_default_interface_get() is useful when you
	// want to make sure that signals and properties for an interface
	// have been installed.
	@(link_name = "g_type_default_interface_get")
	type_default_interface_get :: proc(g_type: c.size_t) -> ^TypeInterface ---
	// If the interface type @g_type is currently in use, returns its
	// default interface vtable.
	@(link_name = "g_type_default_interface_peek")
	type_default_interface_peek :: proc(g_type: c.size_t) -> ^TypeInterface ---
	// Increments the reference count for the interface type @g_type,
	// and returns the default interface vtable for the type.
	//
	// If the type is not currently in use, then the default vtable
	// for the type will be created and initialized by calling
	// the base interface init and default vtable init functions for
	// the type (the @base_init and @class_init members of #GTypeInfo).
	// Calling g_type_default_interface_ref() is useful when you
	// want to make sure that signals and properties for an interface
	// have been installed.
	@(link_name = "g_type_default_interface_ref")
	type_default_interface_ref :: proc(g_type: c.size_t) -> ^TypeInterface ---
	// Decrements the reference count for the type corresponding to the
	// interface default vtable @g_iface.
	//
	// If the type is dynamic, then when no one is using the interface and all
	// references have been released, the finalize function for the interface's
	// default vtable (the @class_finalize member of #GTypeInfo) will be called.
	@(link_name = "g_type_default_interface_unref")
	type_default_interface_unref :: proc(g_iface: ^TypeInterface) ---
	// Returns the length of the ancestry of the passed in type. This
	// includes the type itself, so that e.g. a fundamental type has depth 1.
	@(link_name = "g_type_depth")
	type_depth :: proc(type_: c.size_t) -> c.uint ---
	// Ensures that the indicated @type has been registered with the
	// type system, and its _class_init() method has been run.
	//
	// Typically, calling the type’s `_get_type()` method (or using the
	// corresponding macro) will take care of this. In situations where a
	// type is looked up dynamically, however, you may need to explicitly call
	// `g_type_ensure()` to ensure expected types are registered before the
	// first lookup. This can happen when using custom widgets from a GTK
	// `.ui` file, for example.
	//
	// Historically, `_get_type()` methods have sometimes been marked as
	// [`G_GNUC_CONST`](macros.html#compiler). This is incorrect, as the
	// first call to a `_get_type()` method has side-effects. These
	// annotations should be removed, as they can cause code to be optimized
	// out in unexpected ways by the compiler.
	@(link_name = "g_type_ensure")
	type_ensure :: proc(type_: c.size_t) ---
	// Frees an instance of a type, returning it to the instance pool for
	// the type, if there is one.
	//
	// Like g_type_create_instance(), this function is reserved for
	// implementors of fundamental types.
	@(link_name = "g_type_free_instance")
	type_free_instance :: proc(instance: ^TypeInstance) ---
	// Look up the type ID from a given type name, returning 0 if no type
	// has been registered under this name (this is the preferred method
	// to find out by name whether a specific type has been registered
	// yet).
	@(link_name = "g_type_from_name")
	type_from_name :: proc(name: cstring) -> c.size_t ---
	// Internal function, used to extract the fundamental type ID portion.
	// Use G_TYPE_FUNDAMENTAL() instead.
	@(link_name = "g_type_fundamental")
	type_fundamental :: proc(type_id: c.size_t) -> c.size_t ---
	// Returns the next free fundamental type id which can be used to
	// register a new fundamental type with g_type_register_fundamental().
	// The returned type ID represents the highest currently registered
	// fundamental type identifier.
	@(link_name = "g_type_fundamental_next")
	type_fundamental_next :: proc() -> c.size_t ---
	// Returns the number of instances allocated of the particular type;
	// this is only available if GLib is built with debugging support and
	// the `instance-count` debug flag is set (by setting the `GOBJECT_DEBUG`
	// variable to include `instance-count`).
	@(link_name = "g_type_get_instance_count")
	type_get_instance_count :: proc(type_: c.size_t) -> c.int ---
	// Returns the #GTypePlugin structure for @type.
	@(link_name = "g_type_get_plugin")
	type_get_plugin :: proc(type_: c.size_t) -> ^TypePlugin ---
	// Obtains data which has previously been attached to @type
	// with g_type_set_qdata().
	//
	// Note that this does not take subtyping into account; data
	// attached to one type with g_type_set_qdata() cannot
	// be retrieved from a subtype using g_type_get_qdata().
	// return transfer: none, nullable: true
	@(link_name = "g_type_get_qdata")
	type_get_qdata :: proc(type_: c.size_t, quark: glib.Quark) -> rawptr ---
	// Returns an opaque serial number that represents the state of the set
	// of registered types. Any time a type is registered this serial changes,
	// which means you can cache information based on type lookups (such as
	// g_type_from_name()) and know if the cache is still valid at a later
	// time by comparing the current serial with the one at the type lookup.
	@(link_name = "g_type_get_type_registration_serial")
	type_get_type_registration_serial :: proc() -> c.uint ---
	// This function used to initialise the type system.  Since GLib 2.36,
	// the type system is initialised automatically and this function does
	// nothing.
	@(link_name = "g_type_init")
	type_init :: proc() ---
	// This function used to initialise the type system with debugging
	// flags.  Since GLib 2.36, the type system is initialised automatically
	// and this function does nothing.
	//
	// If you need to enable debugging features, use the `GOBJECT_DEBUG`
	// environment variable.
	@(link_name = "g_type_init_with_debug_flags")
	type_init_with_debug_flags :: proc(debug_flags: TypeDebugFlags) ---
	// Adds @prerequisite_type to the list of prerequisites of @interface_type.
	// This means that any type implementing @interface_type must also implement
	// @prerequisite_type. Prerequisites can be thought of as an alternative to
	// interface derivation (which GType doesn't support). An interface can have
	// at most one instantiatable prerequisite type.
	@(link_name = "g_type_interface_add_prerequisite")
	type_interface_add_prerequisite :: proc(interface_type: c.size_t, prerequisite_type: c.size_t) ---
	// Returns the #GTypePlugin structure for the dynamic interface
	// @interface_type which has been added to @instance_type, or %NULL
	// if @interface_type has not been added to @instance_type or does
	// not have a #GTypePlugin structure. See g_type_add_interface_dynamic().
	@(link_name = "g_type_interface_get_plugin")
	type_interface_get_plugin :: proc(instance_type: c.size_t, interface_type: c.size_t) -> ^TypePlugin ---
	// Returns the most specific instantiatable prerequisite of an
	// interface type. If the interface type has no instantiatable
	// prerequisite, %G_TYPE_INVALID is returned.
	//
	// See g_type_interface_add_prerequisite() for more information
	// about prerequisites.
	@(link_name = "g_type_interface_instantiatable_prerequisite")
	type_interface_instantiatable_prerequisite :: proc(interface_type: c.size_t) -> c.size_t ---
	// Returns the #GTypeInterface structure of an interface to which the
	// passed in class conforms.
	// return transfer: none, nullable: true
	@(link_name = "g_type_interface_peek")
	type_interface_peek :: proc(instance_class: ^TypeClass, iface_type: c.size_t) -> ^TypeInterface ---
	// Returns the prerequisites of an interfaces type.
	// return transfer: full, nullable: false
	@(link_name = "g_type_interface_prerequisites")
	type_interface_prerequisites :: proc(interface_type: c.size_t, n_prerequisites: ^c.uint) -> [^]c.size_t ---
	// Return a newly allocated and 0-terminated array of type IDs, listing
	// the interface types that @type conforms to.
	// return transfer: full, nullable: false
	@(link_name = "g_type_interfaces")
	type_interfaces :: proc(type_: c.size_t, n_interfaces: ^c.uint) -> [^]c.size_t ---
	// If @is_a_type is a derivable type, check whether @type is a
	// descendant of @is_a_type. If @is_a_type is an interface, check
	// whether @type conforms to it.
	@(link_name = "g_type_is_a")
	type_is_a :: proc(type_: c.size_t, is_a_type: c.size_t) -> b32 ---
	// Get the unique name that is assigned to a type ID.
	//
	// Note that this function (like all other GType API) cannot cope with
	// invalid type IDs. %G_TYPE_INVALID may be passed to this function, as
	// may be any other validly registered type ID, but randomized type IDs
	// should not be passed in and will most likely lead to a crash.
	// return transfer: none, nullable: true
	@(link_name = "g_type_name")
	type_name :: proc(type_: c.size_t) -> cstring ---
	@(link_name = "g_type_name_from_class")
	type_name_from_class :: proc(g_class: ^TypeClass) -> cstring ---
	@(link_name = "g_type_name_from_instance")
	type_name_from_instance :: proc(instance: ^TypeInstance) -> cstring ---
	// Given a @leaf_type and a @root_type which is contained in its
	// ancestry, return the type that @root_type is the immediate parent
	// of. In other words, this function determines the type that is
	// derived directly from @root_type which is also a base class of
	// @leaf_type.  Given a root type and a leaf type, this function can
	// be used to determine the types and order in which the leaf type is
	// descended from the root type.
	@(link_name = "g_type_next_base")
	type_next_base :: proc(leaf_type: c.size_t, root_type: c.size_t) -> c.size_t ---
	// Return the direct parent type of the passed in type. If the passed
	// in type has no parent, i.e. is a fundamental type, 0 is returned.
	@(link_name = "g_type_parent")
	type_parent :: proc(type_: c.size_t) -> c.size_t ---
	// Get the corresponding quark of the type IDs name.
	@(link_name = "g_type_qname")
	type_qname :: proc(type_: c.size_t) -> glib.Quark ---
	// Queries the type system for information about a specific type.
	//
	// This function will fill in a user-provided structure to hold
	// type-specific information. If an invalid #GType is passed in, the
	// @type member of the #GTypeQuery is 0. All members filled into the
	// #GTypeQuery structure should be considered constant and have to be
	// left untouched.
	//
	// Since GLib 2.78, this function allows queries on dynamic types. Previously
	// it only supported static types.
	@(link_name = "g_type_query")
	type_query :: proc(type_: c.size_t, query: ^TypeQuery) ---
	// Registers @type_name as the name of a new dynamic type derived from
	// @parent_type.  The type system uses the information contained in the
	// #GTypePlugin structure pointed to by @plugin to manage the type and its
	// instances (if not abstract).  The value of @flags determines the nature
	// (e.g. abstract or not) of the type.
	@(link_name = "g_type_register_dynamic")
	type_register_dynamic :: proc(parent_type: c.size_t, type_name: cstring, plugin: ^TypePlugin, flags: TypeFlags) -> c.size_t ---
	// Registers @type_id as the predefined identifier and @type_name as the
	// name of a fundamental type. If @type_id is already registered, or a
	// type named @type_name is already registered, the behaviour is undefined.
	// The type system uses the information contained in the #GTypeInfo structure
	// pointed to by @info and the #GTypeFundamentalInfo structure pointed to by
	// @finfo to manage the type and its instances. The value of @flags determines
	// additional characteristics of the fundamental type.
	@(link_name = "g_type_register_fundamental")
	type_register_fundamental :: proc(type_id: c.size_t, type_name: cstring, info: ^TypeInfo, finfo: ^TypeFundamentalInfo, flags: TypeFlags) -> c.size_t ---
	// Registers @type_name as the name of a new static type derived from
	// @parent_type. The type system uses the information contained in the
	// #GTypeInfo structure pointed to by @info to manage the type and its
	// instances (if not abstract). The value of @flags determines the nature
	// (e.g. abstract or not) of the type.
	@(link_name = "g_type_register_static")
	type_register_static :: proc(parent_type: c.size_t, type_name: cstring, info: ^TypeInfo, flags: TypeFlags) -> c.size_t ---
	// Attaches arbitrary data to a type.
	@(link_name = "g_type_set_qdata")
	type_set_qdata :: proc(type_: c.size_t, quark: glib.Quark, data: rawptr) ---
	@(link_name = "g_type_test_flags")
	type_test_flags :: proc(type_: c.size_t, flags: c.uint) -> b32 ---
	// Checks whether a [method@GObject.Value.copy] is able to copy values of type
	// @src_type into values of type @dest_type.
	@(link_name = "g_value_type_compatible")
	value_type_compatible :: proc(src_type: c.size_t, dest_type: c.size_t) -> b32 ---
	// Checks whether [method@GObject.Value.transform] is able to transform values
	// of type @src_type into values of type @dest_type.
	//
	// Note that for the types to be transformable, they must be compatible or a
	// transformation function must be registered using
	// [func@GObject.Value.register_transform_func].
	@(link_name = "g_value_type_transformable")
	value_type_transformable :: proc(src_type: c.size_t, dest_type: c.size_t) -> b32 ---
	@(link_name = "g_variant_get_gtype")
	variant_get_gtype :: proc() -> c.size_t ---
	@(link_name = "g_binding_flags_get_type")
	binding_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "g_io_condition_get_type")
	io_condition_get_type :: proc() -> c.size_t ---
	// A #GClosureMarshal function for use with signals with handlers that
	// take two boxed pointers as arguments and return a boolean.  If you
	// have such a signal, you will probably also need to use an
	// accumulator, such as g_signal_accumulator_true_handled().
	@(link_name = "g_cclosure_marshal_BOOLEAN__BOXED_BOXED")
	g_cclosure_marshal_BOOLEAN__BOXED_BOXED :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with handlers that
	// take a flags type as an argument and return a boolean.  If you have
	// such a signal, you will probably also need to use an accumulator,
	// such as g_signal_accumulator_true_handled().
	@(link_name = "g_cclosure_marshal_BOOLEAN__FLAGS")
	g_cclosure_marshal_BOOLEAN__FLAGS :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with handlers that
	// take a #GObject and a pointer and produce a string.  It is highly
	// unlikely that your signal handler fits this description.
	@(link_name = "g_cclosure_marshal_STRING__OBJECT_POINTER")
	g_cclosure_marshal_STRING__OBJECT_POINTER :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// boolean argument.
	@(link_name = "g_cclosure_marshal_VOID__BOOLEAN")
	g_cclosure_marshal_VOID__BOOLEAN :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// argument which is any boxed pointer type.
	@(link_name = "g_cclosure_marshal_VOID__BOXED")
	g_cclosure_marshal_VOID__BOXED :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// character argument.
	@(link_name = "g_cclosure_marshal_VOID__CHAR")
	g_cclosure_marshal_VOID__CHAR :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with one
	// double-precision floating point argument.
	@(link_name = "g_cclosure_marshal_VOID__DOUBLE")
	g_cclosure_marshal_VOID__DOUBLE :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// argument with an enumerated type.
	@(link_name = "g_cclosure_marshal_VOID__ENUM")
	g_cclosure_marshal_VOID__ENUM :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// argument with a flags types.
	@(link_name = "g_cclosure_marshal_VOID__FLAGS")
	g_cclosure_marshal_VOID__FLAGS :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with one
	// single-precision floating point argument.
	@(link_name = "g_cclosure_marshal_VOID__FLOAT")
	g_cclosure_marshal_VOID__FLOAT :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// integer argument.
	@(link_name = "g_cclosure_marshal_VOID__INT")
	g_cclosure_marshal_VOID__INT :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with with a single
	// long integer argument.
	@(link_name = "g_cclosure_marshal_VOID__LONG")
	g_cclosure_marshal_VOID__LONG :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// #GObject argument.
	@(link_name = "g_cclosure_marshal_VOID__OBJECT")
	g_cclosure_marshal_VOID__OBJECT :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// argument of type #GParamSpec.
	@(link_name = "g_cclosure_marshal_VOID__PARAM")
	g_cclosure_marshal_VOID__PARAM :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single raw
	// pointer argument type.
	//
	// If it is possible, it is better to use one of the more specific
	// functions such as g_cclosure_marshal_VOID__OBJECT() or
	// g_cclosure_marshal_VOID__OBJECT().
	@(link_name = "g_cclosure_marshal_VOID__POINTER")
	g_cclosure_marshal_VOID__POINTER :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single string
	// argument.
	@(link_name = "g_cclosure_marshal_VOID__STRING")
	g_cclosure_marshal_VOID__STRING :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// unsigned character argument.
	@(link_name = "g_cclosure_marshal_VOID__UCHAR")
	g_cclosure_marshal_VOID__UCHAR :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with with a single
	// unsigned integer argument.
	@(link_name = "g_cclosure_marshal_VOID__UINT")
	g_cclosure_marshal_VOID__UINT :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with an unsigned int
	// and a pointer as arguments.
	@(link_name = "g_cclosure_marshal_VOID__UINT_POINTER")
	g_cclosure_marshal_VOID__UINT_POINTER :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// unsigned long integer argument.
	@(link_name = "g_cclosure_marshal_VOID__ULONG")
	g_cclosure_marshal_VOID__ULONG :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with a single
	// #GVariant argument.
	@(link_name = "g_cclosure_marshal_VOID__VARIANT")
	g_cclosure_marshal_VOID__VARIANT :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A #GClosureMarshal function for use with signals with no arguments.
	@(link_name = "g_cclosure_marshal_VOID__VOID")
	g_cclosure_marshal_VOID__VOID :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	// A generic marshaller function implemented via
	// [libffi](http://sourceware.org/libffi/).
	//
	// Normally this function is not passed explicitly to g_signal_new(),
	// but used automatically by GLib when specifying a %NULL marshaller.
	@(link_name = "g_cclosure_marshal_generic")
	g_cclosure_marshal_generic :: proc(closure: ^Closure, return_gvalue: ^Value, n_param_values: c.uint, param_values: ^Value, invocation_hint: rawptr, marshal_data: rawptr) ---
	@(link_name = "g_closure_get_type")
	closure_get_type :: proc() -> c.size_t ---
	// A variant of g_closure_new_simple() which stores @object in the
	// @data field of the closure and calls g_object_watch_closure() on
	// @object and the created closure. This function is mainly useful
	// when implementing new types of closures.
	@(link_name = "g_closure_new_object")
	closure_new_object :: proc(sizeof_closure: c.uint, object: ^Object) -> ^Closure ---
	// Allocates a struct of the given size and initializes the initial
	// part as a #GClosure.
	//
	// This function is mainly useful when implementing new types of closures:
	//
	// |[<!-- language="C" -->
	// typedef struct _MyClosure MyClosure;
	// struct _MyClosure
	// {
	//   GClosure closure;
	//   // extra data goes here
	// };
	//
	// static void
	// my_closure_finalize (gpointer  notify_data,
	//                      GClosure *closure)
	// {
	//   MyClosure *my_closure = (MyClosure *)closure;
	//
	//   // free extra data here
	// }
	//
	// MyClosure *my_closure_new (gpointer data)
	// {
	//   GClosure *closure;
	//   MyClosure *my_closure;
	//
	//   closure = g_closure_new_simple (sizeof (MyClosure), data);
	//   my_closure = (MyClosure *) closure;
	//
	//   // initialize extra data here
	//
	//   g_closure_add_finalize_notifier (closure, notify_data,
	//                                    my_closure_finalize);
	//   return my_closure;
	// }
	// ]|
	@(link_name = "g_closure_new_simple")
	closure_new_simple :: proc(sizeof_closure: c.uint, data: rawptr) -> ^Closure ---
	// Sets a flag on the closure to indicate that its calling
	// environment has become invalid, and thus causes any future
	// invocations of g_closure_invoke() on this @closure to be
	// ignored.
	//
	// Also, invalidation notifiers installed on the closure will
	// be called at this point. Note that unless you are holding a
	// reference to the closure yourself, the invalidation notifiers may
	// unref the closure and cause it to be destroyed, so if you need to
	// access the closure after calling g_closure_invalidate(), make sure
	// that you've previously called g_closure_ref().
	//
	// Note that g_closure_invalidate() will also be called when the
	// reference count of a closure drops to zero (unless it has already
	// been invalidated before).
	@(link_name = "g_closure_invalidate")
	closure_invalidate :: proc(closure: ^Closure) ---
	// Invokes the closure, i.e. executes the callback represented by the @closure.
	@(link_name = "g_closure_invoke")
	closure_invoke :: proc(closure: ^Closure, return_value: ^Value, n_param_values: c.uint, param_values: [^]Value, invocation_hint: rawptr) ---
	// Increments the reference count on a closure to force it staying
	// alive while the caller holds a pointer to it.
	// return transfer: full, nullable: false
	@(link_name = "g_closure_ref")
	closure_ref :: proc(closure: ^Closure) -> ^Closure ---
	// Takes over the initial ownership of a closure.
	//
	// Each closure is initially created in a "floating" state, which means
	// that the initial reference count is not owned by any caller.
	//
	// This function checks to see if the object is still floating, and if so,
	// unsets the floating state and decreases the reference count. If the
	// closure is not floating, g_closure_sink() does nothing.
	//
	// The reason for the existence of the floating state is to prevent
	// cumbersome code sequences like:
	//
	// |[<!-- language="C" -->
	// closure = g_cclosure_new (cb_func, cb_data);
	// g_source_set_closure (source, closure);
	// g_closure_unref (closure); // GObject doesn't really need this
	// ]|
	//
	// Because g_source_set_closure() (and similar functions) take ownership of the
	// initial reference count, if it is unowned, we instead can write:
	//
	// |[<!-- language="C" -->
	// g_source_set_closure (source, g_cclosure_new (cb_func, cb_data));
	// ]|
	//
	// Generally, this function is used together with g_closure_ref(). An example
	// of storing a closure for later notification looks like:
	//
	// |[<!-- language="C" -->
	// static GClosure *notify_closure = NULL;
	// void
	// foo_notify_set_closure (GClosure *closure)
	// {
	//   if (notify_closure)
	//     g_closure_unref (notify_closure);
	//   notify_closure = closure;
	//   if (notify_closure)
	//     {
	//       g_closure_ref (notify_closure);
	//       g_closure_sink (notify_closure);
	//     }
	// }
	// ]|
	//
	// Because g_closure_sink() may decrement the reference count of a closure
	// (if it hasn't been called on @closure yet) just like g_closure_unref(),
	// g_closure_ref() should be called prior to this function.
	@(link_name = "g_closure_sink")
	closure_sink :: proc(closure: ^Closure) ---
	// Decrements the reference count of a closure after it was previously
	// incremented by the same caller.
	//
	// If no other callers are using the closure, then the closure will be
	// destroyed and freed.
	@(link_name = "g_closure_unref")
	closure_unref :: proc(closure: ^Closure) ---
	// Looks up the #GParamSpec for a property of a class.
	@(link_name = "g_object_class_find_property")
	object_class_find_property :: proc(oclass: ^ObjectClass, property_name: cstring) -> ^ParamSpec ---
	// Installs new properties from an array of #GParamSpecs.
	//
	// All properties should be installed during the class initializer.  It
	// is possible to install properties after that, but doing so is not
	// recommend, and specifically, is not guaranteed to be thread-safe vs.
	// use of properties on the same type on other threads.
	//
	// The property id of each property is the index of each #GParamSpec in
	// the @pspecs array.
	//
	// The property id of 0 is treated specially by #GObject and it should not
	// be used to store a #GParamSpec.
	//
	// This function should be used if you plan to use a static array of
	// #GParamSpecs and g_object_notify_by_pspec(). For instance, this
	// class initialization:
	//
	// |[<!-- language="C" -->
	// typedef enum {
	//   PROP_FOO = 1,
	//   PROP_BAR,
	//   N_PROPERTIES
	// } MyObjectProperty;
	//
	// static GParamSpec *obj_properties[N_PROPERTIES] = { NULL, };
	//
	// static void
	// my_object_class_init (MyObjectClass *klass)
	// {
	//   GObjectClass *gobject_class = G_OBJECT_CLASS (klass);
	//
	//   obj_properties[PROP_FOO] =
	//     g_param_spec_int ("foo", NULL, NULL,
	//                       -1, G_MAXINT,
	//                       0,
	//                       G_PARAM_READWRITE | G_PARAM_STATIC_STRINGS);
	//
	//   obj_properties[PROP_BAR] =
	//     g_param_spec_string ("bar", NULL, NULL,
	//                          NULL,
	//                          G_PARAM_READWRITE | G_PARAM_STATIC_STRINGS);
	//
	//   gobject_class->set_property = my_object_set_property;
	//   gobject_class->get_property = my_object_get_property;
	//   g_object_class_install_properties (gobject_class,
	//                                      G_N_ELEMENTS (obj_properties),
	//                                      obj_properties);
	// }
	// ]|
	//
	// allows calling g_object_notify_by_pspec() to notify of property changes:
	//
	// |[<!-- language="C" -->
	// void
	// my_object_set_foo (MyObject *self, gint foo)
	// {
	//   if (self->foo != foo)
	//     {
	//       self->foo = foo;
	//       g_object_notify_by_pspec (G_OBJECT (self), obj_properties[PROP_FOO]);
	//     }
	//  }
	// ]|
	@(link_name = "g_object_class_install_properties")
	object_class_install_properties :: proc(oclass: ^ObjectClass, n_pspecs: c.uint, pspecs: [^]^ParamSpec) ---
	// Installs a new property.
	//
	// All properties should be installed during the class initializer.  It
	// is possible to install properties after that, but doing so is not
	// recommend, and specifically, is not guaranteed to be thread-safe vs.
	// use of properties on the same type on other threads.
	//
	// Note that it is possible to redefine a property in a derived class,
	// by installing a property with the same name. This can be useful at times,
	// e.g. to change the range of allowed values or the default value.
	@(link_name = "g_object_class_install_property")
	object_class_install_property :: proc(oclass: ^ObjectClass, property_id: c.uint, pspec: ^ParamSpec) ---
	// Get an array of #GParamSpec* for all properties of a class.
	// return transfer: container, nullable: false
	@(link_name = "g_object_class_list_properties")
	object_class_list_properties :: proc(oclass: ^ObjectClass, n_properties: ^c.uint) -> [^]^ParamSpec ---
	// Registers @property_id as referring to a property with the name
	// @name in a parent class or in an interface implemented by @oclass.
	// This allows this class to "override" a property implementation in
	// a parent class or to provide the implementation of a property from
	// an interface.
	//
	// Internally, overriding is implemented by creating a property of type
	// #GParamSpecOverride; generally operations that query the properties of
	// the object class, such as g_object_class_find_property() or
	// g_object_class_list_properties() will return the overridden
	// property. However, in one case, the @construct_properties argument of
	// the @constructor virtual function, the #GParamSpecOverride is passed
	// instead, so that the @param_id field of the #GParamSpec will be
	// correct.  For virtually all uses, this makes no difference. If you
	// need to get the overridden property, you can call
	// g_param_spec_get_redirect_target().
	@(link_name = "g_object_class_override_property")
	object_class_override_property :: proc(oclass: ^ObjectClass, property_id: c.uint, name: cstring) ---
	// Frees the resources allocated by a #GParamSpecPool.
	@(link_name = "g_param_spec_pool_free")
	param_spec_pool_free :: proc(pool: ^ParamSpecPool) ---
	// Inserts a #GParamSpec in the pool.
	@(link_name = "g_param_spec_pool_insert")
	param_spec_pool_insert :: proc(pool: ^ParamSpecPool, pspec: ^ParamSpec, owner_type: c.size_t) ---
	// Gets an array of all #GParamSpecs owned by @owner_type in
	// the pool.
	// return transfer: container, nullable: false
	@(link_name = "g_param_spec_pool_list")
	param_spec_pool_list :: proc(pool: ^ParamSpecPool, owner_type: c.size_t, n_pspecs_p: ^c.uint) -> [^]^ParamSpec ---
	// Gets an #GList of all #GParamSpecs owned by @owner_type in
	// the pool.
	// return transfer: container, nullable: false
	@(link_name = "g_param_spec_pool_list_owned")
	param_spec_pool_list_owned :: proc(pool: ^ParamSpecPool, owner_type: c.size_t) -> ^glib.List ---
	// Looks up a #GParamSpec in the pool.
	// return transfer: none, nullable: true
	@(link_name = "g_param_spec_pool_lookup")
	param_spec_pool_lookup :: proc(pool: ^ParamSpecPool, param_name: cstring, owner_type: c.size_t, walk_ancestors: b32) -> ^ParamSpec ---
	// Removes a #GParamSpec from the pool.
	@(link_name = "g_param_spec_pool_remove")
	param_spec_pool_remove :: proc(pool: ^ParamSpecPool, pspec: ^ParamSpec) ---
	// Registers a private structure for an instantiatable type.
	//
	// When an object is allocated, the private structures for
	// the type and all of its parent types are allocated
	// sequentially in the same memory block as the public
	// structures, and are zero-filled.
	//
	// Note that the accumulated size of the private structures of
	// a type and all its parent types cannot exceed 64 KiB.
	//
	// This function should be called in the type's class_init() function.
	// The private structure can be retrieved using the
	// G_TYPE_INSTANCE_GET_PRIVATE() macro.
	//
	// The following example shows attaching a private structure
	// MyObjectPrivate to an object MyObject defined in the standard
	// GObject fashion in the type's class_init() function.
	//
	// Note the use of a structure member "priv" to avoid the overhead
	// of repeatedly calling MY_OBJECT_GET_PRIVATE().
	//
	// |[<!-- language="C" -->
	// typedef struct _MyObject        MyObject;
	// typedef struct _MyObjectPrivate MyObjectPrivate;
	//
	// struct _MyObject {
	//  GObject parent;
	//
	//  MyObjectPrivate *priv;
	// };
	//
	// struct _MyObjectPrivate {
	//   int some_field;
	// };
	//
	// static void
	// my_object_class_init (MyObjectClass *klass)
	// {
	//   g_type_class_add_private (klass, sizeof (MyObjectPrivate));
	// }
	//
	// static void
	// my_object_init (MyObject *my_object)
	// {
	//   my_object->priv = G_TYPE_INSTANCE_GET_PRIVATE (my_object,
	//                                                  MY_TYPE_OBJECT,
	//                                                  MyObjectPrivate);
	//   // my_object->priv->some_field will be automatically initialised to 0
	// }
	//
	// static int
	// my_object_get_some_field (MyObject *my_object)
	// {
	//   MyObjectPrivate *priv;
	//
	//   g_return_val_if_fail (MY_IS_OBJECT (my_object), 0);
	//
	//   priv = my_object->priv;
	//
	//   return priv->some_field;
	// }
	// ]|
	@(link_name = "g_type_class_add_private")
	type_class_add_private :: proc(g_class: ^TypeClass, private_size: c.size_t) ---
	// return transfer: none, nullable: true
	@(link_name = "g_type_class_get_private")
	type_class_get_private :: proc(klass: ^TypeClass, private_type: c.size_t) -> rawptr ---
	// Retrieves the class structure of the immediate parent type of the
	// class passed in.
	//
	// This is a convenience function often needed in class initializers.
	//
	// Since derived classes hold a reference on their parent classes as
	// long as they are instantiated, the returned class will always exist.
	//
	// This function is essentially equivalent to:
	// g_type_class_peek (g_type_parent (G_TYPE_FROM_CLASS (g_class)))
	@(link_name = "g_type_class_peek_parent")
	type_class_peek_parent :: proc(g_class: ^TypeClass) -> ^TypeClass ---
	// Decrements the reference count of the class structure being passed in.
	//
	// Once the last reference count of a class has been released, classes
	// may be finalized by the type system, so further dereferencing of a
	// class pointer after g_type_class_unref() are invalid.
	@(link_name = "g_type_class_unref")
	type_class_unref :: proc(g_class: ^TypeClass) ---
	@(link_name = "g_type_class_adjust_private_offset")
	g_type_class_adjust_private_offset :: proc(g_class: rawptr, private_size_or_offset: ^c.int) ---
	// Retrieves the type class of the given @type.
	//
	// This function will create the class on demand if it does not exist
	// already.
	//
	// If you don't want to create the class, use g_type_class_peek() instead.
	@(link_name = "g_type_class_get")
	g_type_class_get :: proc(type_: c.size_t) -> ^TypeClass ---
	// Retrieves the class for a give type.
	//
	// This function is essentially the same as g_type_class_get(),
	// except that the class may have not been instantiated yet.
	//
	// As a consequence, this function may return %NULL if the class
	// of the type passed in does not currently exist (hasn't been
	// referenced before).
	// return transfer: none, nullable: true
	@(link_name = "g_type_class_peek")
	g_type_class_peek :: proc(type_: c.size_t) -> ^TypeClass ---
	// A more efficient version of g_type_class_peek() which works only for
	// static types.
	// return transfer: none, nullable: true
	@(link_name = "g_type_class_peek_static")
	g_type_class_peek_static :: proc(type_: c.size_t) -> ^TypeClass ---
	// Increments the reference count of the class structure belonging to
	// @type.
	//
	// This function will demand-create the class if it doesn't exist already.
	@(link_name = "g_type_class_ref")
	g_type_class_ref :: proc(type_: c.size_t) -> ^TypeClass ---
	// return transfer: none, nullable: true
	@(link_name = "g_type_instance_get_private")
	type_instance_get_private :: proc(instance: ^TypeInstance, private_type: c.size_t) -> rawptr ---
	// Returns the corresponding #GTypeInterface structure of the parent type
	// of the instance type to which @g_iface belongs.
	//
	// This is useful when deriving the implementation of an interface from the
	// parent type and then possibly overriding some methods.
	// return transfer: none, nullable: true
	@(link_name = "g_type_interface_peek_parent")
	type_interface_peek_parent :: proc(g_iface: ^TypeInterface) -> ^TypeInterface ---
	// Adds @prerequisite_type to the list of prerequisites of @interface_type.
	// This means that any type implementing @interface_type must also implement
	// @prerequisite_type. Prerequisites can be thought of as an alternative to
	// interface derivation (which GType doesn't support). An interface can have
	// at most one instantiatable prerequisite type.
	@(link_name = "g_type_interface_add_prerequisite")
	g_type_interface_add_prerequisite :: proc(interface_type: c.size_t, prerequisite_type: c.size_t) ---
	// Returns the #GTypePlugin structure for the dynamic interface
	// @interface_type which has been added to @instance_type, or %NULL
	// if @interface_type has not been added to @instance_type or does
	// not have a #GTypePlugin structure. See g_type_add_interface_dynamic().
	@(link_name = "g_type_interface_get_plugin")
	g_type_interface_get_plugin :: proc(instance_type: c.size_t, interface_type: c.size_t) -> ^TypePlugin ---
	// Returns the most specific instantiatable prerequisite of an
	// interface type. If the interface type has no instantiatable
	// prerequisite, %G_TYPE_INVALID is returned.
	//
	// See g_type_interface_add_prerequisite() for more information
	// about prerequisites.
	@(link_name = "g_type_interface_instantiatable_prerequisite")
	g_type_interface_instantiatable_prerequisite :: proc(interface_type: c.size_t) -> c.size_t ---
	// Returns the #GTypeInterface structure of an interface to which the
	// passed in class conforms.
	// return transfer: none, nullable: true
	@(link_name = "g_type_interface_peek")
	g_type_interface_peek :: proc(instance_class: ^TypeClass, iface_type: c.size_t) -> ^TypeInterface ---
	// Returns the prerequisites of an interfaces type.
	// return transfer: full, nullable: false
	@(link_name = "g_type_interface_prerequisites")
	g_type_interface_prerequisites :: proc(interface_type: c.size_t, n_prerequisites: ^c.uint) -> [^]c.size_t ---
	@(link_name = "g_value_get_type")
	value_get_type :: proc() -> c.size_t ---
	// Copies the value of @src_value into @dest_value.
	@(link_name = "g_value_copy")
	value_copy :: proc(src_value: ^Value, dest_value: ^Value) ---
	// Get the contents of a %G_TYPE_OBJECT derived #GValue, increasing
	// its reference count. If the contents of the #GValue are %NULL, then
	// %NULL will be returned.
	// return transfer: full, nullable: true
	@(link_name = "g_value_dup_object")
	value_dup_object :: proc(value: ^Value) -> ^Object ---
	// Get a copy the contents of a %G_TYPE_STRING #GValue.
	// return transfer: full, nullable: true
	@(link_name = "g_value_dup_string")
	value_dup_string :: proc(value: ^Value) -> cstring ---
	// Get the contents of a variant #GValue, increasing its refcount. The returned
	// #GVariant is never floating.
	// return transfer: full, nullable: true
	@(link_name = "g_value_dup_variant")
	value_dup_variant :: proc(value: ^Value) -> ^glib.Variant ---
	// Determines if @value will fit inside the size of a pointer value.
	//
	// This is an internal function introduced mainly for C marshallers.
	@(link_name = "g_value_fits_pointer")
	value_fits_pointer :: proc(value: ^Value) -> b32 ---
	// Get the contents of a %G_TYPE_BOOLEAN #GValue.
	@(link_name = "g_value_get_boolean")
	value_get_boolean :: proc(value: ^Value) -> b32 ---
	// Get the contents of a %G_TYPE_BOXED derived #GValue.
	// return transfer: none, nullable: true
	@(link_name = "g_value_get_boxed")
	value_get_boxed :: proc(value: ^Value) -> rawptr ---
	// Do not use this function; it is broken on platforms where the %char
	// type is unsigned, such as ARM and PowerPC.  See g_value_get_schar().
	//
	// Get the contents of a %G_TYPE_CHAR #GValue.
	@(link_name = "g_value_get_char")
	value_get_char :: proc(value: ^Value) -> c.char ---
	// Get the contents of a %G_TYPE_DOUBLE #GValue.
	@(link_name = "g_value_get_double")
	value_get_double :: proc(value: ^Value) -> c.double ---
	// Get the contents of a %G_TYPE_ENUM #GValue.
	@(link_name = "g_value_get_enum")
	value_get_enum :: proc(value: ^Value) -> c.int ---
	// Get the contents of a %G_TYPE_FLAGS #GValue.
	@(link_name = "g_value_get_flags")
	value_get_flags :: proc(value: ^Value) -> c.uint ---
	// Get the contents of a %G_TYPE_FLOAT #GValue.
	@(link_name = "g_value_get_float")
	value_get_float :: proc(value: ^Value) -> c.float ---
	// Get the contents of a %G_TYPE_GTYPE #GValue.
	@(link_name = "g_value_get_gtype")
	value_get_gtype :: proc(value: ^Value) -> c.size_t ---
	// Get the contents of a %G_TYPE_INT #GValue.
	@(link_name = "g_value_get_int")
	value_get_int :: proc(value: ^Value) -> c.int ---
	// Get the contents of a %G_TYPE_INT64 #GValue.
	@(link_name = "g_value_get_int64")
	value_get_int64 :: proc(value: ^Value) -> i64 ---
	// Get the contents of a %G_TYPE_LONG #GValue.
	@(link_name = "g_value_get_long")
	value_get_long :: proc(value: ^Value) -> c.long ---
	// Get the contents of a %G_TYPE_OBJECT derived #GValue.
	// return transfer: none, nullable: true
	@(link_name = "g_value_get_object")
	value_get_object :: proc(value: ^Value) -> ^Object ---
	// Get the contents of a %G_TYPE_PARAM #GValue.
	@(link_name = "g_value_get_param")
	value_get_param :: proc(value: ^Value) -> ^ParamSpec ---
	// Get the contents of a pointer #GValue.
	// return transfer: none, nullable: true
	@(link_name = "g_value_get_pointer")
	value_get_pointer :: proc(value: ^Value) -> rawptr ---
	// Get the contents of a %G_TYPE_CHAR #GValue.
	@(link_name = "g_value_get_schar")
	value_get_schar :: proc(value: ^Value) -> i8 ---
	// Get the contents of a %G_TYPE_STRING #GValue.
	// return transfer: none, nullable: true
	@(link_name = "g_value_get_string")
	value_get_string :: proc(value: ^Value) -> cstring ---
	// Get the contents of a %G_TYPE_UCHAR #GValue.
	@(link_name = "g_value_get_uchar")
	value_get_uchar :: proc(value: ^Value) -> u8 ---
	// Get the contents of a %G_TYPE_UINT #GValue.
	@(link_name = "g_value_get_uint")
	value_get_uint :: proc(value: ^Value) -> c.uint ---
	// Get the contents of a %G_TYPE_UINT64 #GValue.
	@(link_name = "g_value_get_uint64")
	value_get_uint64 :: proc(value: ^Value) -> u64 ---
	// Get the contents of a %G_TYPE_ULONG #GValue.
	@(link_name = "g_value_get_ulong")
	value_get_ulong :: proc(value: ^Value) -> c.ulong ---
	// Get the contents of a variant #GValue.
	// return transfer: none, nullable: true
	@(link_name = "g_value_get_variant")
	value_get_variant :: proc(value: ^Value) -> ^glib.Variant ---
	// Initializes @value to store values of the given @type, and sets its value
	// to the initial value for @type.
	//
	// This must be called before any other methods on a [struct@GObject.Value], so
	// the value knows what type it’s meant to store.
	//
	// ```c
	//   GValue value = G_VALUE_INIT;
	//
	//   g_value_init (&value, SOME_G_TYPE);
	//   …
	//   g_value_unset (&value);
	// ```
	@(link_name = "g_value_init")
	value_init :: proc(value: ^Value, g_type: c.size_t) -> ^Value ---
	// Initializes and sets @value from an instantiatable type.
	//
	// This calls the [callback@GObject.TypeValueCollectFunc] function for the type
	// the [struct@GObject.Value] contains.
	//
	// Note: The @value will be initialised with the exact type of
	// @instance.  If you wish to set the @value’s type to a different
	// [type@GObject.Type] (such as a parent class type), you need to manually call
	// [method@GObject.Value.init] and [method@GObject.Value.set_instance].
	@(link_name = "g_value_init_from_instance")
	value_init_from_instance :: proc(value: ^Value, instance: ^TypeInstance) ---
	// Returns the value contents as a pointer.
	//
	// This function asserts that [method@GObject.Value.fits_pointer] returned true
	// for the passed in value.
	//
	// This is an internal function introduced mainly for C marshallers.
	// return transfer: none, nullable: true
	@(link_name = "g_value_peek_pointer")
	value_peek_pointer :: proc(value: ^Value) -> rawptr ---
	// Clears the current value in @value and resets it to the initial value
	// (as if the value had just been initialized using
	// [method@GObject.Value.init]).
	// return transfer: full, nullable: false
	@(link_name = "g_value_reset")
	value_reset :: proc(value: ^Value) -> ^Value ---
	// Set the contents of a %G_TYPE_BOOLEAN #GValue to @v_boolean.
	@(link_name = "g_value_set_boolean")
	value_set_boolean :: proc(value: ^Value, v_boolean: b32) ---
	// Set the contents of a %G_TYPE_BOXED derived #GValue to @v_boxed.
	@(link_name = "g_value_set_boxed")
	value_set_boxed :: proc(value: ^Value, v_boxed: rawptr) ---
	// This is an internal function introduced mainly for C marshallers.
	@(link_name = "g_value_set_boxed_take_ownership")
	value_set_boxed_take_ownership :: proc(value: ^Value, v_boxed: rawptr) ---
	// Set the contents of a %G_TYPE_CHAR #GValue to @v_char.
	@(link_name = "g_value_set_char")
	value_set_char :: proc(value: ^Value, v_char: c.char) ---
	// Set the contents of a %G_TYPE_DOUBLE #GValue to @v_double.
	@(link_name = "g_value_set_double")
	value_set_double :: proc(value: ^Value, v_double: c.double) ---
	// Set the contents of a %G_TYPE_ENUM #GValue to @v_enum.
	@(link_name = "g_value_set_enum")
	value_set_enum :: proc(value: ^Value, v_enum: c.int) ---
	// Set the contents of a %G_TYPE_FLAGS #GValue to @v_flags.
	@(link_name = "g_value_set_flags")
	value_set_flags :: proc(value: ^Value, v_flags: c.uint) ---
	// Set the contents of a %G_TYPE_FLOAT #GValue to @v_float.
	@(link_name = "g_value_set_float")
	value_set_float :: proc(value: ^Value, v_float: c.float) ---
	// Set the contents of a %G_TYPE_GTYPE #GValue to @v_gtype.
	@(link_name = "g_value_set_gtype")
	value_set_gtype :: proc(value: ^Value, v_gtype: c.size_t) ---
	// Sets @value from an instantiatable type.
	//
	// This calls the [callback@GObject.TypeValueCollectFunc] function for the type
	// the [struct@GObject.Value] contains.
	@(link_name = "g_value_set_instance")
	value_set_instance :: proc(value: ^Value, instance: rawptr) ---
	// Set the contents of a %G_TYPE_INT #GValue to @v_int.
	@(link_name = "g_value_set_int")
	value_set_int :: proc(value: ^Value, v_int: c.int) ---
	// Set the contents of a %G_TYPE_INT64 #GValue to @v_int64.
	@(link_name = "g_value_set_int64")
	value_set_int64 :: proc(value: ^Value, v_int64: i64) ---
	// Set the contents of a %G_TYPE_STRING #GValue to @v_string.  The string is
	// assumed to be static and interned (canonical, for example from
	// g_intern_string()), and is thus not duplicated when setting the #GValue.
	@(link_name = "g_value_set_interned_string")
	value_set_interned_string :: proc(value: ^Value, v_string: cstring) ---
	// Set the contents of a %G_TYPE_LONG #GValue to @v_long.
	@(link_name = "g_value_set_long")
	value_set_long :: proc(value: ^Value, v_long: c.long) ---
	// Set the contents of a %G_TYPE_OBJECT derived #GValue to @v_object.
	//
	// g_value_set_object() increases the reference count of @v_object
	// (the #GValue holds a reference to @v_object).  If you do not wish
	// to increase the reference count of the object (i.e. you wish to
	// pass your current reference to the #GValue because you no longer
	// need it), use g_value_take_object() instead.
	//
	// It is important that your #GValue holds a reference to @v_object (either its
	// own, or one it has taken) to ensure that the object won't be destroyed while
	// the #GValue still exists).
	@(link_name = "g_value_set_object")
	value_set_object :: proc(value: ^Value, v_object: ^Object) ---
	// Set the contents of a %G_TYPE_PARAM #GValue to @param.
	@(link_name = "g_value_set_param")
	value_set_param :: proc(value: ^Value, param: ^ParamSpec) ---
	// Set the contents of a pointer #GValue to @v_pointer.
	@(link_name = "g_value_set_pointer")
	value_set_pointer :: proc(value: ^Value, v_pointer: rawptr) ---
	// Set the contents of a %G_TYPE_CHAR #GValue to @v_char.
	@(link_name = "g_value_set_schar")
	value_set_schar :: proc(value: ^Value, v_char: i8) ---
	// Set the contents of a %G_TYPE_BOXED derived #GValue to @v_boxed.
	//
	// The boxed value is assumed to be static, and is thus not duplicated
	// when setting the #GValue.
	@(link_name = "g_value_set_static_boxed")
	value_set_static_boxed :: proc(value: ^Value, v_boxed: rawptr) ---
	// Set the contents of a %G_TYPE_STRING #GValue to @v_string.
	// The string is assumed to be static, and is thus not duplicated
	// when setting the #GValue.
	//
	// If the the string is a canonical string, using g_value_set_interned_string()
	// is more appropriate.
	@(link_name = "g_value_set_static_string")
	value_set_static_string :: proc(value: ^Value, v_string: cstring) ---
	// Set the contents of a %G_TYPE_STRING #GValue to a copy of @v_string.
	@(link_name = "g_value_set_string")
	value_set_string :: proc(value: ^Value, v_string: cstring) ---
	// This is an internal function introduced mainly for C marshallers.
	@(link_name = "g_value_set_string_take_ownership")
	value_set_string_take_ownership :: proc(value: ^Value, v_string: cstring) ---
	// Set the contents of a %G_TYPE_UCHAR #GValue to @v_uchar.
	@(link_name = "g_value_set_uchar")
	value_set_uchar :: proc(value: ^Value, v_uchar: u8) ---
	// Set the contents of a %G_TYPE_UINT #GValue to @v_uint.
	@(link_name = "g_value_set_uint")
	value_set_uint :: proc(value: ^Value, v_uint: c.uint) ---
	// Set the contents of a %G_TYPE_UINT64 #GValue to @v_uint64.
	@(link_name = "g_value_set_uint64")
	value_set_uint64 :: proc(value: ^Value, v_uint64: u64) ---
	// Set the contents of a %G_TYPE_ULONG #GValue to @v_ulong.
	@(link_name = "g_value_set_ulong")
	value_set_ulong :: proc(value: ^Value, v_ulong: c.ulong) ---
	// Set the contents of a variant #GValue to @variant.
	// If the variant is floating, it is consumed.
	@(link_name = "g_value_set_variant")
	value_set_variant :: proc(value: ^Value, variant: ^glib.Variant) ---
	// Steal ownership on contents of a %G_TYPE_STRING #GValue.
	// As a result of this operation the value's contents will be reset to %NULL.
	//
	// The purpose of this call is to provide a way to avoid an extra copy
	// when some object have been serialized into string through #GValue API.
	//
	// NOTE: for safety and compatibility purposes, if #GValue contains
	// static string, or an interned one, this function will return a copy
	// of the string. Otherwise the transfer notation would be ambiguous.
	// return transfer: full, nullable: true
	@(link_name = "g_value_steal_string")
	value_steal_string :: proc(value: ^Value) -> cstring ---
	// Sets the contents of a %G_TYPE_BOXED derived #GValue to @v_boxed
	// and takes over the ownership of the caller’s reference to @v_boxed;
	// the caller doesn’t have to unref it any more.
	@(link_name = "g_value_take_boxed")
	value_take_boxed :: proc(value: ^Value, v_boxed: rawptr) ---
	// Sets the contents of a %G_TYPE_STRING #GValue to @v_string.
	@(link_name = "g_value_take_string")
	value_take_string :: proc(value: ^Value, v_string: cstring) ---
	// Set the contents of a variant #GValue to @variant, and takes over
	// the ownership of the caller's reference to @variant;
	// the caller doesn't have to unref it any more (i.e. the reference
	// count of the variant is not increased).
	//
	// If @variant was floating then its floating reference is converted to
	// a hard reference.
	//
	// If you want the #GValue to hold its own reference to @variant, use
	// g_value_set_variant() instead.
	//
	// This is an internal function introduced mainly for C marshallers.
	@(link_name = "g_value_take_variant")
	value_take_variant :: proc(value: ^Value, variant: ^glib.Variant) ---
	// Tries to cast the contents of @src_value into a type appropriate
	// to store in @dest_value.
	//
	// If a transformation is not possible, @dest_value is not modified.
	//
	// For example, this could transform a `G_TYPE_INT` value into a `G_TYPE_FLOAT`
	// value.
	//
	// Performing transformations between value types might incur precision loss.
	// Especially transformations into strings might reveal seemingly arbitrary
	// results and the format of particular transformations to strings is not
	// guaranteed over time.
	@(link_name = "g_value_transform")
	value_transform :: proc(src_value: ^Value, dest_value: ^Value) -> b32 ---
	// Clears the current value in @value (if any) and ‘unsets’ the type.
	//
	// This releases all resources associated with this [struct@GObject.Value]. An
	// unset value is the same as a cleared (zero-filled)
	// [struct@GObject.Value] structure set to `G_VALUE_INIT`.
	@(link_name = "g_value_unset")
	value_unset :: proc(value: ^Value) ---
	// Checks whether a [method@GObject.Value.copy] is able to copy values of type
	// @src_type into values of type @dest_type.
	@(link_name = "g_value_type_compatible")
	g_value_type_compatible :: proc(src_type: c.size_t, dest_type: c.size_t) -> b32 ---
	// Checks whether [method@GObject.Value.transform] is able to transform values
	// of type @src_type into values of type @dest_type.
	//
	// Note that for the types to be transformable, they must be compatible or a
	// transformation function must be registered using
	// [func@GObject.Value.register_transform_func].
	@(link_name = "g_value_type_transformable")
	g_value_type_transformable :: proc(src_type: c.size_t, dest_type: c.size_t) -> b32 ---
	@(link_name = "g_value_array_get_type")
	value_array_get_type :: proc() -> c.size_t ---
	// Allocate and initialize a new #GValueArray, optionally preserve space
	// for @n_prealloced elements. New arrays always contain 0 elements,
	// regardless of the value of @n_prealloced.
	// return transfer: full, nullable: false
	@(link_name = "g_value_array_new")
	value_array_new :: proc(n_prealloced: c.uint) -> ^ValueArray ---
	// Insert a copy of @value as last element of @value_array. If @value is
	// %NULL, an uninitialized value is appended.
	@(link_name = "g_value_array_append")
	value_array_append :: proc(value_array: ^ValueArray, value: ^Value) -> ^ValueArray ---
	// Construct an exact copy of a #GValueArray by duplicating all its
	// contents.
	// return transfer: full, nullable: false
	@(link_name = "g_value_array_copy")
	value_array_copy :: proc(value_array: ^ValueArray) -> ^ValueArray ---
	// Return a pointer to the value at @index_ contained in @value_array.
	@(link_name = "g_value_array_get_nth")
	value_array_get_nth :: proc(value_array: ^ValueArray, index_: c.uint) -> ^Value ---
	// Insert a copy of @value at specified position into @value_array. If @value
	// is %NULL, an uninitialized value is inserted.
	@(link_name = "g_value_array_insert")
	value_array_insert :: proc(value_array: ^ValueArray, index_: c.uint, value: ^Value) -> ^ValueArray ---
	// Insert a copy of @value as first element of @value_array. If @value is
	// %NULL, an uninitialized value is prepended.
	@(link_name = "g_value_array_prepend")
	value_array_prepend :: proc(value_array: ^ValueArray, value: ^Value) -> ^ValueArray ---
	// Remove the value at position @index_ from @value_array.
	@(link_name = "g_value_array_remove")
	value_array_remove :: proc(value_array: ^ValueArray, index_: c.uint) -> ^ValueArray ---
	// Sort @value_array using @compare_func to compare the elements according to
	// the semantics of #GCompareFunc.
	//
	// The current implementation uses the same sorting algorithm as standard
	// C qsort() function.
	@(link_name = "g_value_array_sort")
	value_array_sort :: proc(value_array: ^ValueArray, compare_func: glib.CompareFunc) -> ^ValueArray ---
	// Sort @value_array using @compare_func to compare the elements according
	// to the semantics of #GCompareDataFunc.
	//
	// The current implementation uses the same sorting algorithm as standard
	// C qsort() function.
	@(link_name = "g_value_array_sort_with_data")
	value_array_sort_with_data :: proc(value_array: ^ValueArray, compare_func: glib.CompareDataFunc, user_data: rawptr) -> ^ValueArray ---
	@(link_name = "g_binding_get_type")
	binding_get_type :: proc() -> c.size_t ---
	// Retrieves the #GObject instance used as the source of the binding.
	//
	// A #GBinding can outlive the source #GObject as the binding does not hold a
	// strong reference to the source. If the source is destroyed before the
	// binding then this function will return %NULL.
	// return transfer: full, nullable: true
	@(link_name = "g_binding_dup_source")
	binding_dup_source :: proc(binding: ^Binding) -> ^Object ---
	// Retrieves the #GObject instance used as the target of the binding.
	//
	// A #GBinding can outlive the target #GObject as the binding does not hold a
	// strong reference to the target. If the target is destroyed before the
	// binding then this function will return %NULL.
	// return transfer: full, nullable: true
	@(link_name = "g_binding_dup_target")
	binding_dup_target :: proc(binding: ^Binding) -> ^Object ---
	// Retrieves the flags passed when constructing the #GBinding.
	@(link_name = "g_binding_get_flags")
	binding_get_flags :: proc(binding: ^Binding) -> BindingFlags ---
	// Retrieves the #GObject instance used as the source of the binding.
	//
	// A #GBinding can outlive the source #GObject as the binding does not hold a
	// strong reference to the source. If the source is destroyed before the
	// binding then this function will return %NULL.
	//
	// Use g_binding_dup_source() if the source or binding are used from different
	// threads as otherwise the pointer returned from this function might become
	// invalid if the source is finalized from another thread in the meantime.
	// return transfer: none, nullable: true
	@(link_name = "g_binding_get_source")
	binding_get_source :: proc(binding: ^Binding) -> ^Object ---
	// Retrieves the name of the property of #GBinding:source used as the source
	// of the binding.
	@(link_name = "g_binding_get_source_property")
	binding_get_source_property :: proc(binding: ^Binding) -> cstring ---
	// Retrieves the #GObject instance used as the target of the binding.
	//
	// A #GBinding can outlive the target #GObject as the binding does not hold a
	// strong reference to the target. If the target is destroyed before the
	// binding then this function will return %NULL.
	//
	// Use g_binding_dup_target() if the target or binding are used from different
	// threads as otherwise the pointer returned from this function might become
	// invalid if the target is finalized from another thread in the meantime.
	// return transfer: none, nullable: true
	@(link_name = "g_binding_get_target")
	binding_get_target :: proc(binding: ^Binding) -> ^Object ---
	// Retrieves the name of the property of #GBinding:target used as the target
	// of the binding.
	@(link_name = "g_binding_get_target_property")
	binding_get_target_property :: proc(binding: ^Binding) -> cstring ---
	// Explicitly releases the binding between the source and the target
	// property expressed by @binding.
	//
	// This function will release the reference that is being held on
	// the @binding instance if the binding is still bound; if you want to hold on
	// to the #GBinding instance after calling g_binding_unbind(), you will need
	// to hold a reference to it.
	//
	// Note however that this function does not take ownership of @binding, it
	// only unrefs the reference that was initially created by
	// g_object_bind_property() and is owned by the binding.
	@(link_name = "g_binding_unbind")
	binding_unbind :: proc(binding: ^Binding) ---
	@(link_name = "g_binding_group_get_type")
	binding_group_get_type :: proc() -> c.size_t ---
	// Creates a new #GBindingGroup.
	// return transfer: full, nullable: false
	@(link_name = "g_binding_group_new")
	binding_group_new :: proc() -> ^BindingGroup ---
	// Creates a binding between @source_property on the source object
	// and @target_property on @target. Whenever the @source_property
	// is changed the @target_property is updated using the same value.
	// The binding flag %G_BINDING_SYNC_CREATE is automatically specified.
	//
	// See g_object_bind_property() for more information.
	@(link_name = "g_binding_group_bind")
	binding_group_bind :: proc(self: ^BindingGroup, source_property: cstring, target: ^Object, target_property: cstring, flags: BindingFlags) ---
	// Creates a binding between @source_property on the source object and
	// @target_property on @target, allowing you to set the transformation
	// functions to be used by the binding. The binding flag
	// %G_BINDING_SYNC_CREATE is automatically specified.
	//
	// See g_object_bind_property_full() for more information.
	@(link_name = "g_binding_group_bind_full")
	binding_group_bind_full :: proc(self: ^BindingGroup, source_property: cstring, target: ^Object, target_property: cstring, flags: BindingFlags, transform_to: BindingTransformFunc, transform_from: BindingTransformFunc, user_data: rawptr, user_data_destroy: glib.DestroyNotify) ---
	// Creates a binding between @source_property on the source object and
	// @target_property on @target, allowing you to set the transformation
	// functions to be used by the binding. The binding flag
	// %G_BINDING_SYNC_CREATE is automatically specified.
	//
	// This function is the language bindings friendly version of
	// g_binding_group_bind_property_full(), using #GClosures
	// instead of function pointers.
	//
	// See g_object_bind_property_with_closures() for more information.
	@(link_name = "g_binding_group_bind_with_closures")
	binding_group_bind_with_closures :: proc(self: ^BindingGroup, source_property: cstring, target: ^Object, target_property: cstring, flags: BindingFlags, transform_to: ^Closure, transform_from: ^Closure) ---
	// Gets the source object used for binding properties.
	// return transfer: none, nullable: true
	@(link_name = "g_binding_group_dup_source")
	binding_group_dup_source :: proc(self: ^BindingGroup) -> ^Object ---
	// Sets @source as the source object used for creating property
	// bindings. If there is already a source object all bindings from it
	// will be removed.
	//
	// Note that all properties that have been bound must exist on @source.
	@(link_name = "g_binding_group_set_source")
	binding_group_set_source :: proc(self: ^BindingGroup, source: ^Object) ---
	@(link_name = "g_initially_unowned_get_type")
	initially_unowned_get_type :: proc() -> c.size_t ---
	@(link_name = "g_object_get_type")
	object_get_type :: proc() -> c.size_t ---
	// Creates a new instance of a #GObject subtype and sets its properties.
	//
	// Construction parameters (see %G_PARAM_CONSTRUCT, %G_PARAM_CONSTRUCT_ONLY)
	// which are not explicitly specified are set to their default values.
	// return transfer: full, nullable: false
	@(link_name = "g_object_newv")
	object_newv :: proc(object_type: c.size_t, n_parameters: c.uint, parameters: [^]Parameter) -> ^Object ---
	// Creates a binding between @source_property on @source and @target_property
	// on @target.
	//
	// Whenever the @source_property is changed the @target_property is
	// updated using the same value. For instance:
	//
	// |[<!-- language="C" -->
	//   g_object_bind_property (action, "active", widget, "sensitive", 0);
	// ]|
	//
	// Will result in the "sensitive" property of the widget #GObject instance to be
	// updated with the same value of the "active" property of the action #GObject
	// instance.
	//
	// If @flags contains %G_BINDING_BIDIRECTIONAL then the binding will be mutual:
	// if @target_property on @target changes then the @source_property on @source
	// will be updated as well.
	//
	// The binding will automatically be removed when either the @source or the
	// @target instances are finalized. To remove the binding without affecting the
	// @source and the @target you can just call g_object_unref() on the returned
	// #GBinding instance.
	//
	// Removing the binding by calling g_object_unref() on it must only be done if
	// the binding, @source and @target are only used from a single thread and it
	// is clear that both @source and @target outlive the binding. Especially it
	// is not safe to rely on this if the binding, @source or @target can be
	// finalized from different threads. Keep another reference to the binding and
	// use g_binding_unbind() instead to be on the safe side.
	//
	// A #GObject can have multiple bindings.
	@(link_name = "g_object_bind_property")
	object_bind_property :: proc(source: ^Object, source_property: cstring, target: ^Object, target_property: cstring, flags: BindingFlags) -> ^Binding ---
	// Complete version of g_object_bind_property().
	//
	// Creates a binding between @source_property on @source and @target_property
	// on @target, allowing you to set the transformation functions to be used by
	// the binding.
	//
	// If @flags contains %G_BINDING_BIDIRECTIONAL then the binding will be mutual:
	// if @target_property on @target changes then the @source_property on @source
	// will be updated as well. The @transform_from function is only used in case
	// of bidirectional bindings, otherwise it will be ignored
	//
	// The binding will automatically be removed when either the @source or the
	// @target instances are finalized. This will release the reference that is
	// being held on the #GBinding instance; if you want to hold on to the
	// #GBinding instance, you will need to hold a reference to it.
	//
	// To remove the binding, call g_binding_unbind().
	//
	// A #GObject can have multiple bindings.
	//
	// The same @user_data parameter will be used for both @transform_to
	// and @transform_from transformation functions; the @notify function will
	// be called once, when the binding is removed. If you need different data
	// for each transformation function, please use
	// g_object_bind_property_with_closures() instead.
	@(link_name = "g_object_bind_property_full")
	object_bind_property_full :: proc(source: ^Object, source_property: cstring, target: ^Object, target_property: cstring, flags: BindingFlags, transform_to: BindingTransformFunc, transform_from: BindingTransformFunc, user_data: rawptr, notify: glib.DestroyNotify) -> ^Binding ---
	// Creates a binding between @source_property on @source and @target_property
	// on @target, allowing you to set the transformation functions to be used by
	// the binding.
	//
	// This function is the language bindings friendly version of
	// g_object_bind_property_full(), using #GClosures instead of
	// function pointers.
	@(link_name = "g_object_bind_property_with_closures")
	object_bind_property_with_closures :: proc(source: ^Object, source_property: cstring, target: ^Object, target_property: cstring, flags: BindingFlags, transform_to: ^Closure, transform_from: ^Closure) -> ^Binding ---
	// This function is intended for #GObject implementations to re-enforce
	// a [floating](floating-refs.html) object reference. Doing this is seldom
	// required: all #GInitiallyUnowneds are created with a floating reference
	// which usually just needs to be sunken by calling g_object_ref_sink().
	@(link_name = "g_object_force_floating")
	object_force_floating :: proc(object: ^Object) ---
	// Increases the freeze count on @object. If the freeze count is
	// non-zero, the emission of "notify" signals on @object is
	// stopped. The signals are queued until the freeze count is decreased
	// to zero. Duplicate notifications are squashed so that at most one
	// #GObject::notify signal is emitted for each property modified while the
	// object is frozen.
	//
	// This is necessary for accessors that modify multiple properties to prevent
	// premature notification while the object is still being modified.
	@(link_name = "g_object_freeze_notify")
	object_freeze_notify :: proc(object: ^Object) ---
	// Gets a named field from the objects table of associations (see g_object_set_data()).
	// return transfer: none, nullable: true
	@(link_name = "g_object_get_data")
	object_get_data :: proc(object: ^Object, key: cstring) -> rawptr ---
	// Gets a property of an object.
	//
	// The @value can be:
	//
	//  - an empty #GValue initialized by %G_VALUE_INIT, which will be
	//    automatically initialized with the expected type of the property
	//    (since GLib 2.60)
	//  - a #GValue initialized with the expected type of the property
	//  - a #GValue initialized with a type to which the expected type
	//    of the property can be transformed
	//
	// In general, a copy is made of the property contents and the caller is
	// responsible for freeing the memory by calling g_value_unset().
	//
	// Note that g_object_get_property() is really intended for language
	// bindings, g_object_get() is much more convenient for C programming.
	@(link_name = "g_object_get_property")
	object_get_property :: proc(object: ^Object, property_name: cstring, value: ^Value) ---
	// This function gets back user data pointers stored via
	// g_object_set_qdata().
	// return transfer: none, nullable: true
	@(link_name = "g_object_get_qdata")
	object_get_qdata :: proc(object: ^Object, quark: glib.Quark) -> rawptr ---
	// Gets @n_properties properties for an @object.
	// Obtained properties will be set to @values. All properties must be valid.
	// Warnings will be emitted and undefined behaviour may result if invalid
	// properties are passed in.
	@(link_name = "g_object_getv")
	object_getv :: proc(object: ^Object, n_properties: c.uint, names: [^]cstring, values: [^]Value) ---
	// Checks whether @object has a [floating](floating-refs.html) reference.
	@(link_name = "g_object_is_floating")
	object_is_floating :: proc(object: ^Object) -> b32 ---
	// Emits a "notify" signal for the property @property_name on @object.
	//
	// When possible, eg. when signaling a property change from within the class
	// that registered the property, you should use g_object_notify_by_pspec()
	// instead.
	//
	// Note that emission of the notify signal may be blocked with
	// g_object_freeze_notify(). In this case, the signal emissions are queued
	// and will be emitted (in reverse order) when g_object_thaw_notify() is
	// called.
	@(link_name = "g_object_notify")
	object_notify :: proc(object: ^Object, property_name: cstring) ---
	// Emits a "notify" signal for the property specified by @pspec on @object.
	//
	// This function omits the property name lookup, hence it is faster than
	// g_object_notify().
	//
	// One way to avoid using g_object_notify() from within the
	// class that registered the properties, and using g_object_notify_by_pspec()
	// instead, is to store the GParamSpec used with
	// g_object_class_install_property() inside a static array, e.g.:
	//
	// |[<!-- language="C" -->
	//   typedef enum
	//   {
	//     PROP_FOO = 1,
	//     PROP_LAST
	//   } MyObjectProperty;
	//
	//   static GParamSpec *properties[PROP_LAST];
	//
	//   static void
	//   my_object_class_init (MyObjectClass *klass)
	//   {
	//     properties[PROP_FOO] = g_param_spec_int ("foo", NULL, NULL,
	//                                              0, 100,
	//                                              50,
	//                                              G_PARAM_READWRITE | G_PARAM_STATIC_STRINGS);
	//     g_object_class_install_property (gobject_class,
	//                                      PROP_FOO,
	//                                      properties[PROP_FOO]);
	//   }
	// ]|
	//
	// and then notify a change on the "foo" property with:
	//
	// |[<!-- language="C" -->
	//   g_object_notify_by_pspec (self, properties[PROP_FOO]);
	// ]|
	@(link_name = "g_object_notify_by_pspec")
	object_notify_by_pspec :: proc(object: ^Object, pspec: ^ParamSpec) ---
	// Increases the reference count of @object.
	//
	// Since GLib 2.56, if `GLIB_VERSION_MAX_ALLOWED` is 2.56 or greater, the type
	// of @object will be propagated to the return type (using the GCC typeof()
	// extension), so any casting the caller needs to do on the return type must be
	// explicit.
	// return transfer: full, nullable: false
	@(link_name = "g_object_ref")
	object_ref :: proc(object: ^Object) -> ^Object ---
	// Increase the reference count of @object, and possibly remove the
	// [floating](floating-refs.html) reference, if @object has a floating reference.
	//
	// In other words, if the object is floating, then this call "assumes
	// ownership" of the floating reference, converting it to a normal
	// reference by clearing the floating flag while leaving the reference
	// count unchanged.  If the object is not floating, then this call
	// adds a new normal reference increasing the reference count by one.
	//
	// Since GLib 2.56, the type of @object will be propagated to the return type
	// under the same conditions as for g_object_ref().
	@(link_name = "g_object_ref_sink")
	object_ref_sink :: proc(object: ^Object) -> ^Object ---
	// Releases all references to other objects. This can be used to break
	// reference cycles.
	//
	// This function should only be called from object system implementations.
	@(link_name = "g_object_run_dispose")
	object_run_dispose :: proc(object: ^Object) ---
	// Each object carries around a table of associations from
	// strings to pointers.  This function lets you set an association.
	//
	// If the object already had an association with that name,
	// the old association will be destroyed.
	//
	// Internally, the @key is converted to a #GQuark using g_quark_from_string().
	// This means a copy of @key is kept permanently (even after @object has been
	// finalized) — so it is recommended to only use a small, bounded set of values
	// for @key in your program, to avoid the #GQuark storage growing unbounded.
	@(link_name = "g_object_set_data")
	object_set_data :: proc(object: ^Object, key: cstring, data: rawptr) ---
	// Sets a property on an object.
	@(link_name = "g_object_set_property")
	object_set_property :: proc(object: ^Object, property_name: cstring, value: ^Value) ---
	// Remove a specified datum from the object's data associations,
	// without invoking the association's destroy handler.
	// return transfer: full, nullable: true
	@(link_name = "g_object_steal_data")
	object_steal_data :: proc(object: ^Object, key: cstring) -> rawptr ---
	// This function gets back user data pointers stored via
	// g_object_set_qdata() and removes the @data from object
	// without invoking its destroy() function (if any was
	// set).
	// Usually, calling this function is only required to update
	// user data pointers with a destroy notifier, for example:
	// |[<!-- language="C" -->
	// void
	// object_add_to_user_list (GObject     *object,
	//                          const gchar *new_string)
	// {
	//   // the quark, naming the object data
	//   GQuark quark_string_list = g_quark_from_static_string ("my-string-list");
	//   // retrieve the old string list
	//   GList *list = g_object_steal_qdata (object, quark_string_list);
	//
	//   // prepend new string
	//   list = g_list_prepend (list, g_strdup (new_string));
	//   // this changed 'list', so we need to set it again
	//   g_object_set_qdata_full (object, quark_string_list, list, free_string_list);
	// }
	// static void
	// free_string_list (gpointer data)
	// {
	//   GList *node, *list = data;
	//
	//   for (node = list; node; node = node->next)
	//     g_free (node->data);
	//   g_list_free (list);
	// }
	// ]|
	// Using g_object_get_qdata() in the above example, instead of
	// g_object_steal_qdata() would have left the destroy function set,
	// and thus the partial string list would have been freed upon
	// g_object_set_qdata_full().
	// return transfer: full, nullable: true
	@(link_name = "g_object_steal_qdata")
	object_steal_qdata :: proc(object: ^Object, quark: glib.Quark) -> rawptr ---
	// Reverts the effect of a previous call to
	// g_object_freeze_notify(). The freeze count is decreased on @object
	// and when it reaches zero, queued "notify" signals are emitted.
	//
	// Duplicate notifications for each property are squashed so that at most one
	// #GObject::notify signal is emitted for each property, in the reverse order
	// in which they have been queued.
	//
	// It is an error to call this function when the freeze count is zero.
	@(link_name = "g_object_thaw_notify")
	object_thaw_notify :: proc(object: ^Object) ---
	// Decreases the reference count of @object. When its reference count
	// drops to 0, the object is finalized (i.e. its memory is freed).
	//
	// If the pointer to the #GObject may be reused in future (for example, if it is
	// an instance variable of another object), it is recommended to clear the
	// pointer to %NULL rather than retain a dangling pointer to a potentially
	// invalid #GObject instance. Use g_clear_object() for this.
	@(link_name = "g_object_unref")
	object_unref :: proc(object: ^Object) ---
	// This function essentially limits the life time of the @closure to
	// the life time of the object. That is, when the object is finalized,
	// the @closure is invalidated by calling g_closure_invalidate() on
	// it, in order to prevent invocations of the closure with a finalized
	// (nonexisting) object. Also, g_object_ref() and g_object_unref() are
	// added as marshal guards to the @closure, to ensure that an extra
	// reference count is held on @object during invocation of the
	// @closure.  Usually, this function will be called on closures that
	// use this @object as closure data.
	@(link_name = "g_object_watch_closure")
	object_watch_closure :: proc(object: ^Object, closure: ^Closure) ---
	@(link_name = "g_object_compat_control")
	object_compat_control :: proc(what: c.size_t, data: rawptr) -> c.size_t ---
	// Find the #GParamSpec with the given name for an
	// interface. Generally, the interface vtable passed in as @g_iface
	// will be the default vtable from g_type_default_interface_ref(), or,
	// if you know the interface has already been loaded,
	// g_type_default_interface_peek().
	@(link_name = "g_object_interface_find_property")
	object_interface_find_property :: proc(g_iface: ^TypeInterface, property_name: cstring) -> ^ParamSpec ---
	// Add a property to an interface; this is only useful for interfaces
	// that are added to GObject-derived types. Adding a property to an
	// interface forces all objects classes with that interface to have a
	// compatible property. The compatible property could be a newly
	// created #GParamSpec, but normally
	// g_object_class_override_property() will be used so that the object
	// class only needs to provide an implementation and inherits the
	// property description, default value, bounds, and so forth from the
	// interface property.
	//
	// This function is meant to be called from the interface's default
	// vtable initialization function (the @class_init member of
	// #GTypeInfo.) It must not be called after after @class_init has
	// been called for any object types implementing this interface.
	//
	// If @pspec is a floating reference, it will be consumed.
	@(link_name = "g_object_interface_install_property")
	object_interface_install_property :: proc(g_iface: ^TypeInterface, pspec: ^ParamSpec) ---
	// Lists the properties of an interface.Generally, the interface
	// vtable passed in as @g_iface will be the default vtable from
	// g_type_default_interface_ref(), or, if you know the interface has
	// already been loaded, g_type_default_interface_peek().
	// return transfer: container, nullable: false
	@(link_name = "g_object_interface_list_properties")
	object_interface_list_properties :: proc(g_iface: ^TypeInterface, n_properties_p: ^c.uint) -> [^]^ParamSpec ---
	// Get the short description of a #GParamSpec.
	// return transfer: none, nullable: true
	@(link_name = "g_param_spec_get_blurb")
	param_spec_get_blurb :: proc(pspec: ^ParamSpec) -> cstring ---
	// Gets the default value of @pspec as a pointer to a #GValue.
	//
	// The #GValue will remain valid for the life of @pspec.
	@(link_name = "g_param_spec_get_default_value")
	param_spec_get_default_value :: proc(pspec: ^ParamSpec) -> ^Value ---
	// Get the name of a #GParamSpec.
	//
	// The name is always an "interned" string (as per g_intern_string()).
	// This allows for pointer-value comparisons.
	@(link_name = "g_param_spec_get_name")
	param_spec_get_name :: proc(pspec: ^ParamSpec) -> cstring ---
	// Gets the GQuark for the name.
	@(link_name = "g_param_spec_get_name_quark")
	param_spec_get_name_quark :: proc(pspec: ^ParamSpec) -> glib.Quark ---
	// Get the nickname of a #GParamSpec.
	@(link_name = "g_param_spec_get_nick")
	param_spec_get_nick :: proc(pspec: ^ParamSpec) -> cstring ---
	// Gets back user data pointers stored via g_param_spec_set_qdata().
	// return transfer: none, nullable: true
	@(link_name = "g_param_spec_get_qdata")
	param_spec_get_qdata :: proc(pspec: ^ParamSpec, quark: glib.Quark) -> rawptr ---
	// If the paramspec redirects operations to another paramspec,
	// returns that paramspec. Redirect is used typically for
	// providing a new implementation of a property in a derived
	// type while preserving all the properties from the parent
	// type. Redirection is established by creating a property
	// of type #GParamSpecOverride. See g_object_class_override_property()
	// for an example of the use of this capability.
	// return transfer: none, nullable: true
	@(link_name = "g_param_spec_get_redirect_target")
	param_spec_get_redirect_target :: proc(pspec: ^ParamSpec) -> ^ParamSpec ---
	// Sets an opaque, named pointer on a #GParamSpec. The name is
	// specified through a #GQuark (retrieved e.g. via
	// g_quark_from_static_string()), and the pointer can be gotten back
	// from the @pspec with g_param_spec_get_qdata().  Setting a
	// previously set user data pointer, overrides (frees) the old pointer
	// set, using %NULL as pointer essentially removes the data stored.
	@(link_name = "g_param_spec_set_qdata")
	param_spec_set_qdata :: proc(pspec: ^ParamSpec, quark: glib.Quark, data: rawptr) ---
	// The initial reference count of a newly created #GParamSpec is 1,
	// even though no one has explicitly called g_param_spec_ref() on it
	// yet. So the initial reference count is flagged as "floating", until
	// someone calls `g_param_spec_ref (pspec); g_param_spec_sink
	// (pspec);` in sequence on it, taking over the initial
	// reference count (thus ending up with a @pspec that has a reference
	// count of 1 still, but is not flagged "floating" anymore).
	@(link_name = "g_param_spec_sink")
	param_spec_sink :: proc(pspec: ^ParamSpec) ---
	// Gets back user data pointers stored via g_param_spec_set_qdata()
	// and removes the @data from @pspec without invoking its destroy()
	// function (if any was set).  Usually, calling this function is only
	// required to update user data pointers with a destroy notifier.
	// return transfer: none, nullable: true
	@(link_name = "g_param_spec_steal_qdata")
	param_spec_steal_qdata :: proc(pspec: ^ParamSpec, quark: glib.Quark) -> rawptr ---
	// Validate a property name for a #GParamSpec. This can be useful for
	// dynamically-generated properties which need to be validated at run-time
	// before actually trying to create them.
	//
	// See [canonical parameter names][class@GObject.ParamSpec#parameter-names]
	// for details of the rules for valid names.
	@(link_name = "g_param_spec_is_valid_name")
	param_spec_is_valid_name :: proc(name: cstring) -> b32 ---
	@(link_name = "g_signal_group_get_type")
	signal_group_get_type :: proc() -> c.size_t ---
	// Creates a new #GSignalGroup for target instances of @target_type.
	// return transfer: full, nullable: false
	@(link_name = "g_signal_group_new")
	signal_group_new :: proc(target_type: c.size_t) -> ^SignalGroup ---
	// Blocks all signal handlers managed by @self so they will not
	// be called during any signal emissions. Must be unblocked exactly
	// the same number of times it has been blocked to become active again.
	//
	// This blocked state will be kept across changes of the target instance.
	@(link_name = "g_signal_group_block")
	signal_group_block :: proc(self: ^SignalGroup) ---
	// Connects @closure to the signal @detailed_signal on #GSignalGroup:target.
	//
	// You cannot connect a signal handler after #GSignalGroup:target has been set.
	@(link_name = "g_signal_group_connect_closure")
	signal_group_connect_closure :: proc(self: ^SignalGroup, detailed_signal: cstring, closure: ^Closure, after: b32) ---
	// Connects @c_handler to the signal @detailed_signal
	// on the target instance of @self.
	//
	// You cannot connect a signal handler after #GSignalGroup:target has been set.
	@(link_name = "g_signal_group_connect_data")
	signal_group_connect_data :: proc(self: ^SignalGroup, detailed_signal: cstring, c_handler: Callback, data: rawptr, notify: ClosureNotify, flags: ConnectFlags) ---
	// Connects @c_handler to the signal @detailed_signal
	// on the target instance of @self.
	//
	// The instance on which the signal is emitted and @data
	// will be swapped when calling @c_handler.
	//
	// You cannot connect a signal handler after #GSignalGroup:target has been set.
	@(link_name = "g_signal_group_connect_swapped")
	signal_group_connect_swapped :: proc(self: ^SignalGroup, detailed_signal: cstring, c_handler: Callback, data: rawptr) ---
	// Gets the target instance used when connecting signals.
	// return transfer: full, nullable: true
	@(link_name = "g_signal_group_dup_target")
	signal_group_dup_target :: proc(self: ^SignalGroup) -> ^Object ---
	// Sets the target instance used when connecting signals. Any signal
	// that has been registered with g_signal_group_connect_object() or
	// similar functions will be connected to this object.
	//
	// If the target instance was previously set, signals will be
	// disconnected from that object prior to connecting to @target.
	@(link_name = "g_signal_group_set_target")
	signal_group_set_target :: proc(self: ^SignalGroup, target: ^Object) ---
	// Unblocks all signal handlers managed by @self so they will be
	// called again during any signal emissions unless it is blocked
	// again. Must be unblocked exactly the same number of times it
	// has been blocked to become active again.
	@(link_name = "g_signal_group_unblock")
	signal_group_unblock :: proc(self: ^SignalGroup) ---
	@(link_name = "g_type_module_get_type")
	type_module_get_type :: proc() -> c.size_t ---
	// Registers an additional interface for a type, whose interface lives
	// in the given type plugin. If the interface was already registered
	// for the type in this plugin, nothing will be done.
	//
	// As long as any instances of the type exist, the type plugin will
	// not be unloaded.
	//
	// Since 2.56 if @module is %NULL this will call g_type_add_interface_static()
	// instead. This can be used when making a static build of the module.
	@(link_name = "g_type_module_add_interface")
	type_module_add_interface :: proc(module: ^TypeModule, instance_type: c.size_t, interface_type: c.size_t, interface_info: ^InterfaceInfo) ---
	// Looks up or registers an enumeration that is implemented with a particular
	// type plugin. If a type with name @type_name was previously registered,
	// the #GType identifier for the type is returned, otherwise the type
	// is newly registered, and the resulting #GType identifier returned.
	//
	// As long as any instances of the type exist, the type plugin will
	// not be unloaded.
	//
	// Since 2.56 if @module is %NULL this will call g_type_register_static()
	// instead. This can be used when making a static build of the module.
	@(link_name = "g_type_module_register_enum")
	type_module_register_enum :: proc(module: ^TypeModule, name: cstring, const_static_values: [^]EnumValue) -> c.size_t ---
	// Looks up or registers a flags type that is implemented with a particular
	// type plugin. If a type with name @type_name was previously registered,
	// the #GType identifier for the type is returned, otherwise the type
	// is newly registered, and the resulting #GType identifier returned.
	//
	// As long as any instances of the type exist, the type plugin will
	// not be unloaded.
	//
	// Since 2.56 if @module is %NULL this will call g_type_register_static()
	// instead. This can be used when making a static build of the module.
	@(link_name = "g_type_module_register_flags")
	type_module_register_flags :: proc(module: ^TypeModule, name: cstring, const_static_values: [^]FlagsValue) -> c.size_t ---
	// Looks up or registers a type that is implemented with a particular
	// type plugin. If a type with name @type_name was previously registered,
	// the #GType identifier for the type is returned, otherwise the type
	// is newly registered, and the resulting #GType identifier returned.
	//
	// When reregistering a type (typically because a module is unloaded
	// then reloaded, and reinitialized), @module and @parent_type must
	// be the same as they were previously.
	//
	// As long as any instances of the type exist, the type plugin will
	// not be unloaded.
	//
	// Since 2.56 if @module is %NULL this will call g_type_register_static()
	// instead. This can be used when making a static build of the module.
	@(link_name = "g_type_module_register_type")
	type_module_register_type :: proc(module: ^TypeModule, parent_type: c.size_t, type_name: cstring, type_info: ^TypeInfo, flags: TypeFlags) -> c.size_t ---
	// Sets the name for a #GTypeModule
	@(link_name = "g_type_module_set_name")
	type_module_set_name :: proc(module: ^TypeModule, name: cstring) ---
	// Decreases the use count of a #GTypeModule by one. If the
	// result is zero, the module will be unloaded. (However, the
	// #GTypeModule will not be freed, and types associated with the
	// #GTypeModule are not unregistered. Once a #GTypeModule is
	// initialized, it must exist forever.)
	@(link_name = "g_type_module_unuse")
	type_module_unuse :: proc(module: ^TypeModule) ---
	// Increases the use count of a #GTypeModule by one. If the
	// use count was zero before, the plugin will be loaded.
	// If loading the plugin fails, the use count is reset to
	// its prior value.
	@(link_name = "g_type_module_use")
	type_module_use :: proc(module: ^TypeModule) -> b32 ---
	@(link_name = "g_type_plugin_get_type")
	type_plugin_get_type :: proc() -> c.size_t ---
	// Calls the @complete_interface_info function from the
	// #GTypePluginClass of @plugin. There should be no need to use this
	// function outside of the GObject type system itself.
	@(link_name = "g_type_plugin_complete_interface_info")
	type_plugin_complete_interface_info :: proc(plugin: ^TypePlugin, instance_type: c.size_t, interface_type: c.size_t, info: ^InterfaceInfo) ---
	// Calls the @complete_type_info function from the #GTypePluginClass of @plugin.
	// There should be no need to use this function outside of the GObject
	// type system itself.
	@(link_name = "g_type_plugin_complete_type_info")
	type_plugin_complete_type_info :: proc(plugin: ^TypePlugin, g_type: c.size_t, info: ^TypeInfo, value_table: ^TypeValueTable) ---
	// Calls the @unuse_plugin function from the #GTypePluginClass of
	// @plugin.  There should be no need to use this function outside of
	// the GObject type system itself.
	@(link_name = "g_type_plugin_unuse")
	type_plugin_unuse :: proc(plugin: ^TypePlugin) ---
	// Calls the @use_plugin function from the #GTypePluginClass of
	// @plugin.  There should be no need to use this function outside of
	// the GObject type system itself.
	@(link_name = "g_type_plugin_use")
	type_plugin_use :: proc(plugin: ^TypePlugin) ---
}

SIGNAL_OBJECT_NOTIFY :: "notify"
SIGNAL_SIGNALGROUP_BIND :: "bind"
SIGNAL_SIGNALGROUP_UNBIND :: "unbind"
