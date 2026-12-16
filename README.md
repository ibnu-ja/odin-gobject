# odin-gobject

**odin-gobject** generates thin C-ABI GObject Introspection bindings for Odin, with small hand-written extensions copied into `glib`, `gobject`, and `gio`.

**Do not use in production.** These bindings are an experimental learning
project, currently tested only on Linux `x86_64`, and breaking changes are
expected.

## Requirements

- **Odin** (`dev-2026-12` or compatible)
- **GNOME 51 SDK** (system dev packages or Flatpak `org.gnome.Platform//51` / `org.gnome.Sdk//51`)
- **`odinfmt`** (optional; invoked automatically by `odin-gir` unless `--no-fmt` is passed)
- **`just`** and **`gcc`** (optional; for `justfile` tasks and C-ABI verification)

### Targeted versions (GNOME 51 SDK)

| Package | Version |
| --- | --- |
| `glib` / `gmodule` / `gobject` / `gio` | `2.90.2` |
| `gtk` / `gdk` / `gsk` | `4.24.2` |
| `adw` | `1.10.0` |
| `gst` | `1.28.6` |
| `pango` / `pangocairo` | `1.58.3` |
| `harfbuzz` | `14.3.1` |
| `cairo` | `1.18.6` |
| `graphene` | `1.10.8` |
| `gdkpixbuf` | `2.44.8` |
| `freetype2` | `26.6.20` |

## Usage

Either copy `bindings/` into your project, or add `odin-gobject` as a git submodule:

```bash
git submodule add git@github.com:ibnu-ja/odin-gobject.git gobject
```

Minimal GTK4 app (`main.odin`):

```odin
package main

import "base:runtime"
import "core:log"
import "core:os"
import gio "gobject/bindings/gio" // or "bindings/gio"
import glib "gobject/bindings/glib" // or "bindings/glib"
import gobject "gobject/bindings/gobject" // or "bindings/gobject"
import gtk "gobject/bindings/gtk" // or "bindings/gtk"

App_State :: struct {
	ctx: runtime.Context,
	app: ^gtk.Application,
}

on_clicked: gtk.ButtonClickedCallback : proc "c" (_: ^gtk.Button, user_data: rawptr) {
	state := (^App_State)(user_data)
	context = state.ctx
	log.info("Hellope! button clicked")
}

on_activate: gio.ApplicationActivateCallback : proc "c" (app: ^gio.Application, user_data: rawptr) {
	state := (^App_State)(user_data)
	context = state.ctx

	win := gtk.application_window_new(cast(^gtk.Application)app)
	gtk.window_set_title(cast(^gtk.Window)win, "Hello Odin")
	gtk.window_set_default_size(cast(^gtk.Window)win, 400, 300)

	box := gtk.box_new(.VERTICAL, 12)
	gtk.widget_set_halign(box, .CENTER)
	gtk.widget_set_valign(box, .CENTER)

	label := gtk.label_new("Hellope!")
	gtk.widget_add_css_class(label, "title-1")
	gtk.box_append(cast(^gtk.Box)box, label)

	btn := gtk.button_new_with_label("Click me")
	gtk.widget_set_halign(btn, .CENTER)
	_ = gobject.signal_connect(btn, gtk.SIGNAL_BUTTON_CLICKED, on_clicked, state)
	gtk.box_append(cast(^gtk.Box)box, btn)

	gtk.window_set_child(cast(^gtk.Window)win, box)
	gtk.window_present(cast(^gtk.Window)win)
}

main :: proc() {
	context.logger = glib.create_glib_logger("HelloOdin")

	app := gtk.application_new("com.example.HelloOdin", gio.ApplicationFlags_DEFAULT_FLAGS)
	state := App_State {
		ctx = context,
		app = app,
	}
	_ = gobject.signal_connect(app, gio.SIGNAL_APPLICATION_ACTIVATE, on_activate, &state)

	log.info("starting app")
	exit_code := gio.application_run_args(cast(^gio.Application)app)
	glib.destroy_glib_logger(context.logger)
	os.exit(int(exit_code))
}
```

Build and run:

```bash
odin build main.odin -file -out:hello_odin && ./hello_odin
```

![GTK4 Hello World example](https://raw.githubusercontent.com/ibnu-ja/odin-gobject/main/assets/gtk4-example.png)

## Extensions

Hand-written helpers live in `extensions/` and are copied into `bindings/<pkg>/ext.odin` during generation:

- `gio`: `application_run_args(app, args := os.args)` passes `os.args` as `argc`/`argv`.
- `gobject`: `type_is`, `type_cast` (runtime-checked in debug builds, plain cast in `-o:speed`), `register_class`, `value_init_{int,bool,string}`, `signal_connect`, `signal_connect_after`, `signal_connect_swapped`, `signal_disconnect`.
- `glib`: `error_message` / `error_clear`, `list_next` / `slist_next` / `ptr_array_len` / `ptr_array_get`, and `create_glib_logger` / `destroy_glib_logger` routing `core:log` into GLib (`.Default_Handler` or `.Structured`).

## Generating & Testing

```bash
just build         # odin build src/ -o:speed -out:odin-gir
just generate      # wipe bindings/ and regenerate all default packages
just test-abi      # C-vs-Odin layout, enum, constant & bitfield checks
just test          # verify.sh + test_abi.sh + tests/runtime/
```

CLI options:

```bash
./odin-gir --help
./odin-gir --list-defaults
./odin-gir --out bindings Gtk-4.0 Adw-1
./odin-gir --gir-dir ext/gir-files/linux --no-fmt Soup-3.0
./odin-gir --emit-abi-tests /tmp/abi --abi-bindings-import ../../bindings
```

## Limitations

- Calls go straight to C with raw pointers, so you handle cleanup (`unref`, `error_clear`) and casts yourself.
- A few float constants in `.gir` (such as `glib.PI` and `glib.E`) are rounded to 6 decimal places. Use `core:math` if you need full precision.
- Automated ABI tests check size, alignment, and constant values across the public headers; inner field offsets are only checked on the 6 structs in `tests/abi_probe/probe.c`, and live calls are smoke-tested in `tests/runtime/`.
