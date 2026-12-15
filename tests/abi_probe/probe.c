#include <stdio.h>
#include <stddef.h>
#include <stdalign.h>
#include <glib.h>
#include <glib-object.h>
#include <gdk/gdk.h>
#include <gst/gst.h>

int main(void) {
    printf("GError size=%zu align=%zu domain=%zu code=%zu message=%zu\n",
           sizeof(GError), alignof(GError),
           offsetof(GError, domain), offsetof(GError, code), offsetof(GError, message));
    printf("GList size=%zu align=%zu data=%zu next=%zu prev=%zu\n",
           sizeof(GList), alignof(GList),
           offsetof(GList, data), offsetof(GList, next), offsetof(GList, prev));
    printf("GSList size=%zu align=%zu data=%zu next=%zu\n",
           sizeof(GSList), alignof(GSList),
           offsetof(GSList, data), offsetof(GSList, next));
    printf("GValue size=%zu align=%zu g_type=%zu data=%zu\n",
           sizeof(GValue), alignof(GValue),
           offsetof(GValue, g_type), offsetof(GValue, data));
    printf("GdkRGBA size=%zu align=%zu red=%zu green=%zu blue=%zu alpha=%zu\n",
           sizeof(GdkRGBA), alignof(GdkRGBA),
           offsetof(GdkRGBA, red), offsetof(GdkRGBA, green), offsetof(GdkRGBA, blue), offsetof(GdkRGBA, alpha));
    printf("GDate size=%zu align=%zu\n", sizeof(GDate), alignof(GDate));
    printf("GHook size=%zu align=%zu data=%zu next=%zu prev=%zu\n",
           sizeof(GHook), alignof(GHook),
           offsetof(GHook, data), offsetof(GHook, next), offsetof(GHook, prev));
    return 0;
}
