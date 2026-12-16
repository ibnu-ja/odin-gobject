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
	gtk.window_set_title(win, "Hello Odin")
	gtk.window_set_default_size(win, 400, 300)

	box := gtk.box_new(.VERTICAL, 12)
	gtk.widget_set_halign(box, .CENTER)
	gtk.widget_set_valign(box, .CENTER)

	label := gtk.label_new("Hellope!")
	gtk.widget_add_css_class(label, "title-1")
	gtk.box_append(box, label)

	btn := gtk.button_new_with_label("Click me")
	gtk.widget_set_halign(btn, .CENTER)
	_ = gtk.button_on_clicked(btn, on_clicked, state)
	gtk.box_append(box, btn)

	gtk.window_set_child(win, box)
	gtk.window_present(win)
}

main :: proc() {
	context.logger = glib.create_glib_logger("HelloOdin")

	app := gtk.application_new("com.example.HelloOdin", gio.ApplicationFlags_DEFAULT_FLAGS)
	state := App_State {
		ctx = context,
		app = app,
	}
	_ = gio.application_on_activate(app, on_activate, &state)

	log.info("starting app")
	exit_code := gio.application_run_args(app)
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

`odin-gir` copies hand-written helpers from `extensions/` into `bindings/<pkg>/ext.odin` and generates typed wrappers inside each package. Import `gio`, `gobject`, `glib`, or `gtk` as usual (never `extensions/` directly).

### `gio`

`g_application_run` expects C `argc` and `argv` arguments, while Odin uses `os.args` (`[]string`). `gio.application_run_args` converts `os.args` (or any `[]string` you pass) and cleans up the temporary C strings when it returns:

```odin
app := gtk.application_new("com.example.HelloOdin", gio.ApplicationFlags_DEFAULT_FLAGS)
// ... connect signals ...
exit_code := gio.application_run_args(app) // uses os.args by default

// Or pass your own slice, for example without forwarding extra flags:
exit_code = gio.application_run_args(app, os.args[:1])
```

### `gobject`

GTK functions often return a base pointer like `^gtk.Widget` when the widget is actually a `^gtk.Button`. A raw `cast(^gtk.Button)` is unsafe if the type does not match.

`gobject.type_is` checks the runtime type, and `gobject.type_cast` returns `nil` on a mismatch in debug builds (compiling to a plain cast with `-o:speed`):

```odin
// gtk.window_get_child returns ^gtk.Widget, so check before casting to ^gtk.Button:
child := gtk.window_get_child(win)
if gobject.type_is(child, gtk.button_get_type) {
	btn := gobject.type_cast(gtk.Button, child, gtk.button_get_type)
	gtk.button_set_label(btn, "Updated")
}
```

To subclass a GObject type:

- Embed the parent instance and class structs as the first fields of your structs.
- Register the type with `register_type_once` (wraps `g_once_init_enter`/`leave` and `g_type_register_static_simple` with struct sizes filled in).
- Instantiate it with `object_new_props` (pass your struct type as the first argument to get `^T` instead of `rawptr`; use `flags_prop` and `object_prop` for flags and objects).

Example `My_Counter` subclass with a `"count"` property:

```odin
My_Counter :: struct {
	using _: gobject.Object,
	count:   c.int,
}

My_Counter_Class :: struct {
	using _: gobject.ObjectClass,
}

PROP_COUNT :: 1

my_counter_get_property :: proc "c" (
	object: ^gobject.Object,
	property_id: c.uint,
	value: ^gobject.Value,
	pspec: ^gobject.ParamSpec,
) {
	self := cast(^My_Counter)object
	switch property_id {
	case PROP_COUNT:
		gobject.value_set_int(value, self.count)
	}
}

my_counter_set_property :: proc "c" (
	object: ^gobject.Object,
	property_id: c.uint,
	value: ^gobject.Value,
	pspec: ^gobject.ParamSpec,
) {
	self := cast(^My_Counter)object
	switch property_id {
	case PROP_COUNT:
		self.count = gobject.value_get_int(value)
	}
}

my_counter_class_init :: proc "c" (g_class: ^gobject.TypeClass, class_data: rawptr) {
	object_class := cast(^gobject.ObjectClass)g_class
	object_class.get_property = my_counter_get_property
	object_class.set_property = my_counter_set_property
	gobject.object_class_install_property(
		object_class,
		PROP_COUNT,
		gobject.param_spec_int(
			"count",
			"Count",
			"Current counter value",
			0,
			100,
			0,
			{.READABLE, .WRITABLE},
		),
	)
}

my_counter_init :: proc "c" (instance: ^gobject.TypeInstance, g_class: ^gobject.TypeClass) {
	self := cast(^My_Counter)instance
	self.count = 1
}

my_counter_get_type :: proc() -> c.size_t {
	@(static) type_id: c.size_t
	return gobject.register_type_once(
		&type_id,
		gobject.object_get_type(),
		"MyCounter",
		My_Counter,
		My_Counter_Class,
		my_counter_class_init,
		my_counter_init,
		{.FINAL},
	)
}

my_counter_new :: proc(initial_count: c.int) -> ^My_Counter {
	return gobject.object_new_props(
		My_Counter,
		my_counter_get_type(),
		{"count", initial_count},
	)
}

my_counter_get_count :: proc(counter: ^My_Counter) -> c.int {
	return counter.count
}

my_counter_set_count :: proc(counter: ^My_Counter, count: c.int) {
	if counter.count == count {
		return
	}
	counter.count = count
	gobject.object_notify(counter, "count")
}

// Create, update, and free an instance:
counter := my_counter_new(5)
defer gobject.object_unref(counter)
my_counter_set_count(counter, 42)
```

What each part does:

- `My_Counter` and `My_Counter_Class` define your new instance and class types. In GObject, subclassing works by placing the parent struct as the very first field in your struct. Using `using _:` tells Odin that a `^My_Counter` can be passed anywhere a `^gobject.Object` is expected, so `gobject.object_unref(counter)` works directly with no cast. Any extra fields your type needs, like `count`, go after that first field.
- `PROP_COUNT`, `my_counter_get_property`, and `my_counter_set_property` expose `count` as a GObject property. Adding a field to `My_Counter` only stores data in Odin. To let GObject read and write it through `object_new_props`, `g_object_get`, or property bindings, you give it a numeric ID starting at `1` (`0` is reserved) and write getter and setter procedures that read from or write to `^gobject.Value`.
- `my_counter_class_init` runs once, the first time GObject creates your class. This is where you override virtual procedures on the parent class and install properties. Cast `g_class` to `^gobject.ObjectClass` to attach the property getter and setter, and install `"count"` with `param_spec_int` and `object_class_install_property`.
- `my_counter_init` runs once for every new instance of `My_Counter` that gets created, before construct properties are applied. Cast `instance` to `^My_Counter` and set `self.count` to its default value.
- `my_counter_get_type` registers `My_Counter` with GObject's runtime type system and returns its numeric type ID. The `@(static) type_id` variable keeps that ID around across calls. `register_type_once` wraps `g_once_init_enter`, `g_type_register_static_simple`, and `g_once_init_leave`, fills in the struct sizes for you, and makes sure the type is only registered the first time `my_counter_get_type` is called. Passing `{.FINAL}` tells GObject that nothing else should subclass `My_Counter`.
- `my_counter_new` creates a new instance with `object_new_props`. Passing `My_Counter` as the first argument makes `object_new_props` return `^My_Counter` instead of `rawptr`. Plain values like `c.int`, `cstring`, and `bool` can be passed directly, while bit flags use `flags_prop` and GObject pointers use `object_prop`.
- `my_counter_get_count` and `my_counter_set_count` provide direct Odin access without `gobject.Value` boilerplate, calling `gobject.object_notify` so `"notify::count"` and property bindings still fire when `count` changes.
- Finally, `gobject.object_unref` releases the instance when you are done with it.

For custom signals or property notifications like `"notify::count"`, use `gobject.signal_connect` (plus `signal_connect_after`, `signal_connect_swapped`, and `signal_disconnect`). You can also wrap it in your own typed `*_on_*` helper proc for your subclass, just like the generated ones for standard GTK and Adwaita widgets:

```odin
My_Counter_Notify_Callback :: #type proc "c" (
	counter: ^My_Counter,
	pspec: ^gobject.ParamSpec,
	user_data: rawptr,
)

my_counter_on_count_changed :: proc(
	counter: ^My_Counter,
	handler: My_Counter_Notify_Callback,
	user_data: rawptr = nil,
) -> c.ulong {
	return gobject.signal_connect(counter, "notify::count", handler, user_data)
}

Counter_State :: struct {
	ctx:     runtime.Context,
	updates: int,
}

on_count_changed: My_Counter_Notify_Callback : proc "c" (
	counter: ^My_Counter,
	pspec: ^gobject.ParamSpec,
	user_data: rawptr,
) {
	state := cast(^Counter_State)user_data
	context = state.ctx
	state.updates += 1
	fmt.println("count:", counter.count, "updates:", state.updates)
}

state := Counter_State{ctx = context}
counter := my_counter_new(0)
defer gobject.object_unref(counter)

handler_id := my_counter_on_count_changed(counter, on_count_changed, &state)
// ...
gobject.signal_disconnect(counter, handler_id)
```

To define and emit your own custom signal (like `"reached-limit"`), register it once in `class_init` with `gobject.signal_new` and emit it with `gobject.signal_emit`:

```odin
@(private)
signal_reached_limit_id: c.uint

// Inside my_counter_class_init:
signal_reached_limit_id = gobject.signal_new(
	"reached-limit",
	g_class.g_type,
	{.RUN_LAST},
	{gobject.G_TYPE_INT},
)

// Later, emit the signal on a counter instance:
gobject.signal_emit(counter, signal_reached_limit_id, counter.count)
```

`value_init_int`, `value_init_bool`, and `value_init_string` initialize a `gobject.Value` and set it in one call (call `gobject.value_unset(&val)` when done):

```odin
val := gobject.value_init_int(42)
defer gobject.value_unset(&val)
```

### `glib`

`glib.error_message` and `glib.error_clear` are nil-safe helpers for `^glib.Error` values (returning `""` on `nil`, and freeing plus zeroing the pointer). See [Error handling](#error-handling) for a full example.

Collection helpers avoid manual `nil` checks and raw `pdata` pointer math:

- `list_next` / `slist_next`: returns `node.next`, or `nil` if `node` is `nil`.
- `ptr_array_len` / `ptr_array_get(T, arr, i)`: nil-safe length and bounds-checked element access returning `^T` (or `rawptr` if `T` is omitted).

```odin
// Walk a ^glib.List returned by a C function:
apps := gio.app_info_get_all()
for node := apps; node != nil; node = glib.list_next(node) {
	info := cast(^gio.AppInfo)node.data
	log.info(gio.app_info_get_name(info))
}

// Index into a ^glib.PtrArray received from a C function:
print_widgets :: proc(arr: ^glib.PtrArray) {
	for i in 0 ..< glib.ptr_array_len(arr) {
		widget := glib.ptr_array_get(gtk.Widget, arr, i)
		log.info(gtk.widget_get_name(widget))
	}
}
```

`glib.cstrv` converts an Odin `[]string` into a `nil`-terminated `[^]cstring` (`context.temp_allocator` by default) for raw C APIs that lack a `*_strings` overload:

```odin
args := glib.cstrv([]string{"--verbose", "--port=8080"})
```

`create_glib_logger` routes Odin's `core:log` output through GLib:

```odin
logger := glib.create_glib_logger("MyApp")
defer glib.destroy_glib_logger(logger)
context.logger = logger
```

`os.exit(...)` skips `defer`, so call `destroy_glib_logger` right before `os.exit` or wrap your app in a `run() -> int` proc:

```odin
run :: proc() -> int {
	logger := glib.create_glib_logger("MyApp")
	defer glib.destroy_glib_logger(logger)
	context.logger = logger
	// ...
	return int(gio.application_run_args(gio.as_application(app)))
}

main :: proc() {
	os.exit(run())
}
```

### Generated conveniences

`odin-gir` also generates typed wrappers inside each package:

`as_<type>(ptr)` downcasts or converts to an interface (runtime-checked in debug builds, plain cast in `-o:speed`). `<owner>_on_<signal>` connects signals with compile-time callback checking:

```odin
child := gtk.window_get_child(win)
btn := gtk.as_button(child)
_ = gtk.button_on_clicked(btn, on_clicked, &state)
```

`*_strings` overloads accept `[]string` instead of `[^]cstring` (calling `glib.cstrv` for you):

```odin
adw.about_dialog_set_developers(dlg, []string{"John Doe"})
```

`*_slice` overloads accept `[]T` instead of separate `(ptr, len)` arguments:

```odin
// Upcast app (^gtk.Application) to the gio.ActionMap interface:
gio.action_map_add_action_entries(gio.as_action_map(app), app_actions[:], &state)
```

`*_err` overloads omit `error_: ^^glib.Error` and return `(res, err)` (remember to `defer glib.error_clear(&err)`):

```odin
res, err := gio.resource_load(path)
defer glib.error_clear(&err)
```

`*_out_slice` overloads omit the output length pointer and return `[]T` (`glib.free(raw_data(slice))` if C allocated it with `transfer: full`):

```odin
decoded := glib.base64_decode("aGVsbG8=")
defer glib.free(raw_data(decoded))
```

`*_vals` overloads omit C `out` pointers and return them as Odin multiple return values (converting a `b32` status return to `bool` at the end):

```odin
composed, ok := glib.unichar_compose('e', '\u0301')
```

## Working with C APIs

While the helpers above make the C APIs easier to call from Odin, the underlying bindings still call straight into C. You are responsible for object lifetimes, error cleanup, and restoring Odin's `context` in C callbacks.

### Object ownership

When a function returns an object you own (look for the `// return transfer: full` comment above its declaration in `bindings/`), free it with `gobject.object_unref` when you are done:

```odin
builder := gtk.builder_new_from_resource("/com/example/App/window.ui")
defer gobject.object_unref(gobject.as_object(builder))
```

Widgets you put straight into a window or container (like a `Label` or `Button`) are different. Once you pass them to `gtk.box_append` or `gtk.window_set_child`, the container owns them and frees them when it closes. Calling `object_unref` on them yourself will crash your app:

```odin
label := gtk.label_new("Hello")
gtk.box_append(box, label) // do NOT unref label
```

`gtk.application_new` is a special case since it lives for the whole run of your program. If you create `app` once at startup and never make another one, nothing leaks. The OS reclaims everything when the process exits, so skipping `object_unref` right before exiting is fine (and slightly faster). Only call `object_unref` on `app` at the end of `main()` if you need `dispose`/`finalize` hooks to run or want clean leak-checker output.

### Error handling

Any function taking `error_: ^^glib.Error` can allocate an error on failure. Always clear it when you are done. `glib.error_clear` is nil-safe, so calling it when there is no error is fine:

```odin
err: ^glib.Error
defer glib.error_clear(&err)

res := gio.resource_load(path, &err)
if err != nil {
	log.error(glib.error_message(err))
	return
}
```

### Callbacks and Odin's `context`

C does not have Odin's `context`, so every signal callback or virtual method override starts without one. If the callback only calls C or GTK functions, you can skip this. If it logs, allocates, or calls a `[]string` overload (which uses `context.temp_allocator`), set `context` at the top of the callback:

```odin
on_clicked :: proc "c" (_: ^gtk.Button, user_data: rawptr) {
	state := (^App_State)(user_data)
	context = state.ctx // keeps the logger/allocator from main()
	log.info("button clicked")
}
```

If you do not have a saved `App_State`, `context = runtime.default_context()` works too. Keep in mind it uses Odin's default logger unless you reassign `context.logger`.

In a recurring callback (such as a timer or button handler) that calls `glib.cstrv` or `*_strings` overloads repeatedly, add `defer free_all(context.temp_allocator)` after restoring `context` so temporary strings do not accumulate while the app runs:

```odin
on_clicked :: proc "c" (_: ^gtk.Button, user_data: rawptr) {
	state := (^App_State)(user_data)
	context = state.ctx
	defer free_all(context.temp_allocator)

	adw.about_dialog_set_developers(dlg, []string{"John Doe"})
}
```

## Generating & Testing

Use the `justfile` tasks to build `odin-gir`, regenerate `bindings/`, and run the test suite:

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
