package helper

import glib "../bindings/glib"

error_message :: proc(err: ^glib.Error) -> string {
	if err == nil || err.message == nil {
		return ""
	}
	return string(err.message)
}

error_clear :: proc(err: ^^glib.Error) {
	if err == nil || err^ == nil {
		return
	}
	glib.error_free(err^)
	err^ = nil
}
