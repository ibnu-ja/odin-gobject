package helper

import glib "../bindings/glib"

list_next :: proc "contextless" (l: ^glib.List) -> ^glib.List {
	if l == nil {
		return nil
	}
	return l.next
}

slist_next :: proc "contextless" (l: ^glib.SList) -> ^glib.SList {
	if l == nil {
		return nil
	}
	return l.next
}

ptr_array_len :: proc "contextless" (a: ^glib.PtrArray) -> int {
	if a == nil {
		return 0
	}
	return int(a.len_)
}

ptr_array_get :: proc "contextless" (a: ^glib.PtrArray, i: int) -> rawptr {
	if a == nil || i < 0 || i >= int(a.len_) || a.pdata == nil {
		return nil
	}
	return ([^]rawptr)(a.pdata)[i]
}
