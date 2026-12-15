package abi_probe

import "core:fmt"
import glib "../../bindings/glib"
import gobject "../../bindings/gobject"
import gdk "../../bindings/gdk"

main :: proc() {
	fmt.printf("GError size=%d align=%d domain=%d code=%d message=%d\n",
		size_of(glib.Error), align_of(glib.Error),
		offset_of(glib.Error, domain), offset_of(glib.Error, code), offset_of(glib.Error, message))
	fmt.printf("GList size=%d align=%d data=%d next=%d prev=%d\n",
		size_of(glib.List), align_of(glib.List),
		offset_of(glib.List, data), offset_of(glib.List, next), offset_of(glib.List, prev))
	fmt.printf("GSList size=%d align=%d data=%d next=%d\n",
		size_of(glib.SList), align_of(glib.SList),
		offset_of(glib.SList, data), offset_of(glib.SList, next))
	fmt.printf("GValue size=%d align=%d g_type=%d data=%d\n",
		size_of(gobject.Value), align_of(gobject.Value),
		offset_of(gobject.Value, g_type), offset_of(gobject.Value, data))
	fmt.printf("GdkRGBA size=%d align=%d red=%d green=%d blue=%d alpha=%d\n",
		size_of(gdk.RGBA), align_of(gdk.RGBA),
		offset_of(gdk.RGBA, red), offset_of(gdk.RGBA, green), offset_of(gdk.RGBA, blue), offset_of(gdk.RGBA, alpha))
	fmt.printf("GDate size=%d align=%d\n", size_of(glib.Date), align_of(glib.Date))
	fmt.printf("GHook size=%d align=%d data=%d next=%d prev=%d\n",
		size_of(glib.Hook), align_of(glib.Hook),
		offset_of(glib.Hook, data), offset_of(glib.Hook, next), offset_of(glib.Hook, prev))
}
