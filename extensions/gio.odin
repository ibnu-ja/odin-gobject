package gio

import "core:c"
import "core:os"
import "core:strings"

application_run_args :: proc(app: ^Application, args := os.args) -> c.int {
	if len(args) == 0 {
		return application_run(app, 0, nil)
	}
	c_args := make([]cstring, len(args))
	defer delete(c_args)
	for arg, i in args {
		c_args[i] = strings.clone_to_cstring(arg)
	}
	defer for s in c_args {
		delete(s)
	}
	return application_run(app, c.int(len(c_args)), raw_data(c_args))
}
