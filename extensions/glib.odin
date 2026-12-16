package glib

import "base:runtime"
import "core:c"
import "core:fmt"
import "core:log"
import "core:strings"

error_message :: proc(err: ^Error) -> string {
	if err == nil || err.message == nil {
		return ""
	}
	return string(err.message)
}

error_clear :: proc(err: ^^Error) {
	if err == nil || err^ == nil {
		return
	}
	error_free(err^)
	err^ = nil
}

list_next :: proc "contextless" (l: ^List) -> ^List {
	if l == nil {
		return nil
	}
	return l.next
}

slist_next :: proc "contextless" (l: ^SList) -> ^SList {
	if l == nil {
		return nil
	}
	return l.next
}

ptr_array_len :: proc "contextless" (a: ^PtrArray) -> int {
	if a == nil {
		return 0
	}
	return int(a.len_)
}

ptr_array_get_raw :: proc "contextless" (a: ^PtrArray, i: int) -> rawptr {
	if a == nil || i < 0 || i >= int(a.len_) || a.pdata == nil {
		return nil
	}
	return ([^]rawptr)(a.pdata)[i]
}

ptr_array_get_typed :: proc "contextless" ($T: typeid, a: ^PtrArray, i: int) -> ^T {
	return cast(^T)ptr_array_get_raw(a, i)
}

ptr_array_get :: proc {
	ptr_array_get_raw,
	ptr_array_get_typed,
}

cstrv :: proc(items: []string, allocator := context.temp_allocator) -> [^]cstring {
	out := make([]cstring, len(items) + 1, allocator)
	for s, i in items {
		out[i] = strings.clone_to_cstring(s, allocator)
	}
	out[len(items)] = nil
	return raw_data(out)
}

cstrv_free :: proc(cv: [^]cstring, allocator := context.allocator) {
	if cv == nil {
		return
	}
	for i := 0; cv[i] != nil; i += 1 {
		delete(cv[i], allocator)
	}
	runtime.mem_free(cv, allocator)
}

Glib_Log_Backend :: enum {
	Default_Handler, // log_default_handler (simple, respects G_MESSAGES_DEBUG)
	Structured, // log_structured_array (forwards CODE_FILE/CODE_LINE/CODE_FUNC to journald)
}

Glib_Logger_Config :: struct {
	lowest:         log.Level,
	opts:           log.Options,
	backend:        Glib_Log_Backend,
	set_use_stderr: bool,
	use_stderr:     bool,
	set_debug:      bool,
	debug_enabled:  bool,
	error_is_fatal: bool, // false -> .Error maps to LEVEL_CRITICAL; true -> LEVEL_ERROR (aborts)
	level_map:      proc(level: log.Level) -> LogLevelFlags,
}

DEFAULT_GLIB_LOGGER_OPTS :: log.Options{.Short_File_Path, .Line, .Procedure}

default_glib_logger_config :: proc() -> Glib_Logger_Config {
	return Glib_Logger_Config {
		lowest = .Debug,
		opts = DEFAULT_GLIB_LOGGER_OPTS,
		backend = .Default_Handler,
	}
}

Glib_Logger_Data :: struct {
	domain:         cstring,
	backend:        Glib_Log_Backend,
	error_is_fatal: bool,
	level_map:      proc(level: log.Level) -> LogLevelFlags,
}

create_glib_logger :: proc(
	domain: cstring = "",
	config: Glib_Logger_Config = {},
	allocator := context.allocator,
) -> log.Logger {
	cfg := config
	if cfg.opts == {} {
		cfg.opts = DEFAULT_GLIB_LOGGER_OPTS
	}

	if cfg.set_use_stderr {
		log_writer_default_set_use_stderr(b32(cfg.use_stderr))
	}
	if cfg.set_debug {
		log_set_debug_enabled(b32(cfg.debug_enabled))
	}

	data := new(Glib_Logger_Data, allocator)
	data.domain = domain
	data.backend = cfg.backend
	data.error_is_fatal = cfg.error_is_fatal
	data.level_map = cfg.level_map

	return log.Logger {
		procedure = glib_logger_proc,
		data = data,
		lowest_level = cfg.lowest,
		options = cfg.opts,
	}
}

destroy_glib_logger :: proc(logger: log.Logger, allocator := context.allocator) {
	if logger.data != nil {
		runtime.mem_free(logger.data, allocator)
	}
}

default_level_map :: proc(level: log.Level, error_is_fatal: bool) -> LogLevelFlags {
	switch level {
	case .Debug:
		return {.LEVEL_DEBUG}
	case .Info:
		return {.LEVEL_MESSAGE}
	case .Warning:
		return {.LEVEL_WARNING}
	case .Error:
		return {.LEVEL_ERROR} if error_is_fatal else {.LEVEL_CRITICAL}
	case .Fatal:
		return {.LEVEL_ERROR}
	}
	return {.LEVEL_MESSAGE}
}

@(private)
glib_logger_proc :: proc(
	logger_data: rawptr,
	level: log.Level,
	text: string,
	options: log.Options,
	location := #caller_location,
) {
	data := cast(^Glib_Logger_Data)logger_data
	if data == nil {
		return
	}

	flags: LogLevelFlags
	if data.level_map != nil {
		flags = data.level_map(level)
	} else {
		flags = default_level_map(level, data.error_is_fatal)
	}

	// Structured backend sends CODE_FILE/CODE_LINE/CODE_FUNC directly as GLib fields.
	if data.backend == .Structured {
		domain := data.domain
		if domain == nil {
			domain = ""
		}
		c_msg := strings.clone_to_cstring(text)
		defer delete(c_msg)
		c_file := strings.clone_to_cstring(location.file_path)
		defer delete(c_file)
		c_func := strings.clone_to_cstring(location.procedure)
		defer delete(c_func)
		line_buf: [32]u8
		line_str := fmt.bprintf(line_buf[:], "%d", location.line)
		c_line := strings.clone_to_cstring(line_str)
		defer delete(c_line)

		fields := [5]LogField {
			{key = "GLIB_DOMAIN", value = rawptr(domain), length = -1},
			{key = "MESSAGE", value = rawptr(c_msg), length = -1},
			{key = "CODE_FILE", value = rawptr(c_file), length = -1},
			{key = "CODE_LINE", value = rawptr(c_line), length = -1},
			{key = "CODE_FUNC", value = rawptr(c_func), length = -1},
		}
		log_structured_array(flags, raw_data(fields[:]), c.size_t(len(fields)))
		return
	}

	// Default handler formats optional Odin location prefix into the message string.
	b := strings.builder_make()
	defer strings.builder_destroy(&b)
	log.do_location_header(options, &b, location)
	strings.write_string(&b, text)
	c_msg := strings.clone_to_cstring(strings.to_string(b))
	defer delete(c_msg)
	log_default_handler(data.domain, flags, c_msg, nil)
}
