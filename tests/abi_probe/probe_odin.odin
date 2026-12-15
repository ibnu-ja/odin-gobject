package abi_probe

import cairo "../../bindings/cairo"
import gdk "../../bindings/gdk"
import glib "../../bindings/glib"
import gobject "../../bindings/gobject"
import gst "../../bindings/gst"
import "core:fmt"

main :: proc() {
	fmt.printf(
		"GError size=%d align=%d domain=%d code=%d message=%d\n",
		size_of(glib.Error),
		align_of(glib.Error),
		offset_of(glib.Error, domain),
		offset_of(glib.Error, code),
		offset_of(glib.Error, message),
	)
	fmt.printf(
		"GList size=%d align=%d data=%d next=%d prev=%d\n",
		size_of(glib.List),
		align_of(glib.List),
		offset_of(glib.List, data),
		offset_of(glib.List, next),
		offset_of(glib.List, prev),
	)
	fmt.printf(
		"GSList size=%d align=%d data=%d next=%d\n",
		size_of(glib.SList),
		align_of(glib.SList),
		offset_of(glib.SList, data),
		offset_of(glib.SList, next),
	)
	fmt.printf(
		"GValue size=%d align=%d g_type=%d data=%d\n",
		size_of(gobject.Value),
		align_of(gobject.Value),
		offset_of(gobject.Value, g_type),
		offset_of(gobject.Value, data),
	)
	fmt.printf(
		"GdkRGBA size=%d align=%d red=%d green=%d blue=%d alpha=%d\n",
		size_of(gdk.RGBA),
		align_of(gdk.RGBA),
		offset_of(gdk.RGBA, red),
		offset_of(gdk.RGBA, green),
		offset_of(gdk.RGBA, blue),
		offset_of(gdk.RGBA, alpha),
	)
	fmt.printf("GDate size=%d align=%d\n", size_of(glib.Date), align_of(glib.Date))
	fmt.printf(
		"GHook size=%d align=%d data=%d next=%d prev=%d\n",
		size_of(glib.Hook),
		align_of(glib.Hook),
		offset_of(glib.Hook, data),
		offset_of(glib.Hook, next),
		offset_of(glib.Hook, prev),
	)
	fmt.printf(
		"GVariantBuilder size=%d align=%d\n",
		size_of(glib.VariantBuilder),
		align_of(glib.VariantBuilder),
	)
	fmt.printf(
		"GVariantDict size=%d align=%d\n",
		size_of(glib.VariantDict),
		align_of(glib.VariantDict),
	)
	fmt.printf("GWeakRef size=%d align=%d\n", size_of(gobject.WeakRef), align_of(gobject.WeakRef))
	fmt.printf(
		"GDoubleIEEE754 size=%d align=%d\n",
		size_of(glib.DoubleIEEE754),
		align_of(glib.DoubleIEEE754),
	)
	fmt.printf(
		"GFloatIEEE754 size=%d align=%d\n",
		size_of(glib.FloatIEEE754),
		align_of(glib.FloatIEEE754),
	)
	fmt.printf(
		"GstPadProbeInfo size=%d align=%d\n",
		size_of(gst.PadProbeInfo),
		align_of(gst.PadProbeInfo),
	)
	fmt.printf("cairo_matrix_t size=%d align=%d\n", size_of(cairo.Matrix), align_of(cairo.Matrix))
	fmt.printf(
		"cairo_text_extents_t size=%d align=%d\n",
		size_of(cairo.TextExtents),
		align_of(cairo.TextExtents),
	)
	fmt.printf(
		"cairo_font_extents_t size=%d align=%d\n",
		size_of(cairo.FontExtents),
		align_of(cairo.FontExtents),
	)
	fmt.printf("cairo_path_t size=%d align=%d\n", size_of(cairo.Path), align_of(cairo.Path))
	fmt.printf(
		"cairo_path_data_t size=%d align=%d\n",
		size_of(cairo.PathData),
		align_of(cairo.PathData),
	)
}
