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
import gtk "gobject/bindings/gtk" // or "bindings/gtk"

App_State :: struct {
	ctx: runtime.Context,
	app: ^gtk.Application,
}

on_clicked :: proc "c" (_: ^gtk.Button, user_data: rawptr) {
	state := (^App_State)(user_data)
	context = state.ctx
	log.info("Hellope! button clicked")
}

on_activate :: proc "c" (app: ^gio.Application, user_data: rawptr) {
	state := (^App_State)(user_data)
	context = state.ctx

	win := gtk.application_window_new(gtk.as_application(app))
	gtk.window_set_title(gtk.as_window(win), "Hello Odin")
	gtk.window_set_default_size(gtk.as_window(win), 400, 300)

	box := gtk.box_new(.VERTICAL, 12)
	gtk.widget_set_halign(box, .CENTER)
	gtk.widget_set_valign(box, .CENTER)

	label := gtk.label_new("Hellope!")
	gtk.widget_add_css_class(label, "title-1")
	gtk.box_append(gtk.as_box(box), label)

	btn := gtk.button_new_with_label("Click me")
	gtk.widget_set_halign(btn, .CENTER)
	_ = gtk.button_on_clicked(gtk.as_button(btn), on_clicked, state)
	gtk.box_append(gtk.as_box(box), btn)

	gtk.window_set_child(gtk.as_window(win), box)
	gtk.window_present(gtk.as_window(win))
}

main :: proc() {
	context.logger = glib.create_glib_logger("HelloOdin")

	app := gtk.application_new("com.example.HelloOdin", gio.ApplicationFlags_DEFAULT_FLAGS)
	state := App_State {
		ctx = context,
		app = app,
	}
	_ = gio.application_on_activate(gio.as_application(app), on_activate, &state)

	log.info("starting app")
	exit_code := gio.application_run_args(gio.as_application(app))
	glib.destroy_glib_logger(context.logger)
	os.exit(int(exit_code))
}
```

Build and run:

```bash
odin build main.odin -file -out:hello_odin && ./hello_odin
```

![GTK4 Hello World example](https://raw.githubusercontent.com/ibnu-ja/odin-gobject/main/assets/gtk4-example.png)

If you don't have the GNOME 51 dev libraries installed on your host, create `com.example.HelloOdin.json` and build with `flatpak-builder` (requires `org.gnome.Sdk//51` and `org.freedesktop.Sdk.Extension.llvm22`):

```json
{
	"id": "com.example.HelloOdin",
	"runtime": "org.gnome.Platform",
	"runtime-version": "51",
	"sdk": "org.gnome.Sdk",
	"sdk-extensions": ["org.freedesktop.Sdk.Extension.llvm22"],
	"build-options": {
		"append-path": "/usr/lib/sdk/llvm22/bin"
	},
	"command": "hello_odin",
	"finish-args": [
		"--share=ipc",
		"--socket=wayland",
		"--socket=fallback-x11",
		"--device=dri"
	],
	"cleanup": ["/odin", "/bin/odin"],
	"modules": [
		{
			"name": "odin",
			"buildsystem": "simple",
			"build-commands": [
				"mkdir -p /app/odin /app/bin",
				"cp -a . /app/odin/",
				"ln -sf /app/odin/odin /app/bin/odin"
			],
			"sources": [
				{
					"type": "archive",
					"only-arches": ["x86_64"],
					"url": "https://github.com/odin-lang/Odin/releases/download/dev-2026-12/odin-linux-amd64-dev-2026-12.tar.gz",
					"sha256": "ba6a84b22abf05827792352b859a573ddca5c25c7fd1743ca9194609b11fec01"
				},
				{
					"type": "archive",
					"only-arches": ["aarch64"],
					"url": "https://github.com/odin-lang/Odin/releases/download/dev-2026-12/odin-linux-arm64-dev-2026-12.tar.gz",
					"sha256": "5355be842234b095c9ba3389f41f269aa8f207046b0027de263fec18f106d935"
				}
			]
		},
		{
			"name": "hello_odin",
			"buildsystem": "simple",
			"build-commands": [
				"odin build main.odin -file -out:/app/bin/hello_odin"
			],
			"sources": [{ "type": "dir", "path": "." }]
		}
	]
}
```

Build and run:

```bash
flatpak-builder --force-clean .flatpak-builder/build com.example.HelloOdin.json
flatpak-builder --run .flatpak-builder/build com.example.HelloOdin.json hello_odin
```

Or install and run:

```bash
flatpak-builder --user --install --force-clean .flatpak-builder/build com.example.HelloOdin.json
flatpak run com.example.HelloOdin
```

If `flatpak-builder` isn't installed on your host (for example, on immutable distros), replace `flatpak-builder` with `flatpak run org.flatpak.Builder` (install it first).

For a full Meson + Flatpak + Blueprint template, see [odin-adw-app-template](https://github.com/ibnu-ja/odin-adw-app-template).

## Extensions

A few hand-written helpers live in `extensions/` and get copied into `bindings/<pkg>/ext.odin` when you generate bindings.

**`gio`**
- `application_run_args(app, args := os.args)` — passes `os.args` as `argc`/`argv` to `g_application_run`.

**`gobject`**
- Type checks & casts: `type_is`, `type_cast` (runtime-checked in debug builds, plain cast in `-o:speed`).
- Subclassing: `register_class`, `register_type_once` (wraps `g_once_init_enter`/`leave`).
- Creating objects: `object_new_with_properties`, `object_new_props` (with `flags_prop`, `object_prop`).
- Values: `value_init_int`, `value_init_bool`, `value_init_string`.
- Signals: `signal_connect`, `signal_connect_after`, `signal_connect_swapped`, `signal_disconnect`.

**`glib`**
- Errors: `error_message`, `error_clear` (nil-safe).
- Collections: `list_next`, `slist_next`, `ptr_array_len`, `ptr_array_get`.
- Strings: `cstrv` (converts `[]string` to a `nil`-terminated `[^]cstring`).
- Logging: `create_glib_logger`, `destroy_glib_logger` (routes `core:log` to GLib).

**Generated conveniences**
- `as_<type>(ptr)` — debug-checked cast helpers (plain cast in `-o:speed`).
- `<owner>_on_<signal>(instance, handler, user_data = nil)` — typed signal connect wrappers.
- `*_strings` / `*_slice` — `proc` group overloads for `[]string` (`[^]cstring`) and `[]T` (`ptr` + `len`) parameters.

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
