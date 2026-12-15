package gmodule

import "core:c"
import glib "../glib"

// Errors returned by g_module_open_full().
ModuleError :: enum c.int {
	// there was an error loading or opening a module file
	FAILED       = 0,
	// a module returned an error from its `g_module_check_init()` function
	CHECK_FAILED = 1,
}

// Flags passed to g_module_open().
// Note that these flags are not supported on all platforms.
ModuleFlags_Flag :: enum c.int {
	// specifies that symbols are only resolved when
	//     needed. The default action is to bind all symbols when the module
	//     is loaded.
	LAZY  = 0,
	// specifies that symbols in the module should
	//     not be added to the global name space. The default action on most
	//     platforms is to place symbols in the module in the global name space,
	//     which may cause conflicts with existing symbols.
	LOCAL = 1,
}
ModuleFlags :: bit_set[ModuleFlags_Flag;c.uint]
ModuleFlags_MASK :: ModuleFlags{.LAZY, .LOCAL}

// Specifies the type of the module initialization function.
// If a module contains a function named g_module_check_init() it is called
// automatically when the module is loaded. It is passed the #GModule structure
// and should return %NULL on success or a string describing the initialization
// error.
ModuleCheckInit :: #type proc "c" (module: ^Module) -> cstring

// Specifies the type of the module function called when it is unloaded.
// If a module contains a function named g_module_unload() it is called
// automatically when the module is unloaded.
// It is passed the #GModule structure.
ModuleUnload :: #type proc "c" (module: ^Module)

// The #GModule struct is an opaque data structure to represent a
// [dynamically-loaded module](modules.html#dynamic-loading-of-modules).
// It should only be accessed via the following functions.
//
// To ensure correct lock ordering, these functions must not be called from
// global constructors (for example, those using GCC’s
// `__attribute__((constructor))` attribute).
Module :: struct {}

MODULE_IMPL_AR :: 7
MODULE_IMPL_DL :: 1
MODULE_IMPL_NONE :: 0
MODULE_IMPL_WIN32 :: 3

foreign import lib "system:gmodule-2.0"

foreign lib {
	// A portable way to build the filename of a module. The platform-specific
	// prefix and suffix are added to the filename, if needed, and the result
	// is added to the directory, using the correct separator character.
	//
	// The directory should specify the directory where the module can be found.
	// It can be %NULL or an empty string to indicate that the module is in a
	// standard platform-specific directory, though this is not recommended
	// since the wrong module may be found.
	//
	// For example, calling g_module_build_path() on a Linux system with a
	// @directory of `/lib` and a @module_name of "mylibrary" will return
	// `/lib/libmylibrary.so`. On a Windows system, using `\Windows` as the
	// directory it will return `\Windows\mylibrary.dll`.
	// return transfer: full, nullable: false
	@(link_name = "g_module_build_path")
	module_build_path :: proc(directory: cstring, module_name: cstring) -> cstring ---
	// Gets a string describing the last module error.
	@(link_name = "g_module_error")
	module_error :: proc() -> cstring ---
	@(link_name = "g_module_error_quark")
	module_error_quark :: proc() -> glib.Quark ---
	// Checks if modules are supported on the current platform.
	@(link_name = "g_module_supported")
	module_supported :: proc() -> b32 ---
	// Closes a module.
	@(link_name = "g_module_close")
	module_close :: proc(module: ^Module) -> b32 ---
	// Ensures that a module will never be unloaded.
	// Any future g_module_close() calls on the module will be ignored.
	@(link_name = "g_module_make_resident")
	module_make_resident :: proc(module: ^Module) ---
	// Returns the filename that the module was opened with.
	//
	// If @module refers to the application itself, "main" is returned.
	@(link_name = "g_module_name")
	module_name :: proc(module: ^Module) -> cstring ---
	// Gets a symbol pointer from a module, such as one exported
	// by %G_MODULE_EXPORT. Note that a valid symbol can be %NULL.
	@(link_name = "g_module_symbol")
	module_symbol :: proc(module: ^Module, symbol_name: cstring, symbol: ^rawptr) -> b32 ---
	// A portable way to build the filename of a module. The platform-specific
	// prefix and suffix are added to the filename, if needed, and the result
	// is added to the directory, using the correct separator character.
	//
	// The directory should specify the directory where the module can be found.
	// It can be %NULL or an empty string to indicate that the module is in a
	// standard platform-specific directory, though this is not recommended
	// since the wrong module may be found.
	//
	// For example, calling g_module_build_path() on a Linux system with a
	// @directory of `/lib` and a @module_name of "mylibrary" will return
	// `/lib/libmylibrary.so`. On a Windows system, using `\Windows` as the
	// directory it will return `\Windows\mylibrary.dll`.
	// return transfer: full, nullable: false
	@(link_name = "g_module_build_path")
	g_module_build_path :: proc(directory: cstring, module_name: cstring) -> cstring ---
	// Gets a string describing the last module error.
	@(link_name = "g_module_error")
	g_module_error :: proc() -> cstring ---
	@(link_name = "g_module_error_quark")
	g_module_error_quark :: proc() -> glib.Quark ---
	// Checks if modules are supported on the current platform.
	@(link_name = "g_module_supported")
	g_module_supported :: proc() -> b32 ---
}

