package helper

import gio "../bindings/gio"
import "core:c"
import "core:os"
import "core:strings"

application_run :: proc(app: ^gio.Application, args := os.args) -> c.int {
	if len(args) == 0 {
		return gio.application_run(app, 0, nil)
	}
	c_args := make([]cstring, len(args), context.temp_allocator)
	for arg, i in args {
		c_args[i] = strings.clone_to_cstring(arg, context.temp_allocator)
	}
	return gio.application_run(app, c.int(len(c_args)), raw_data(c_args))
}
