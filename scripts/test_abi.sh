#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if [[ ! -x "$ROOT/odin-gir" ]]; then
    odin build src/ -o:speed -out:odin-gir
fi

./odin-gir --no-fmt --out "$TMP/bindings" --emit-abi-tests "$TMP/abi" >/dev/null

pkg_config_for() {
    case "$1" in
        glib) echo "glib-2.0" ;;
        gmodule) echo "gmodule-2.0" ;;
        gobject) echo "gobject-2.0" ;;
        gio) echo "gio-2.0" ;;
        gdkpixbuf) echo "gdk-pixbuf-2.0" ;;
        harfbuzz) echo "harfbuzz" ;;
        cairo) echo "cairo cairo-gobject" ;;
        pango) echo "pango" ;;
        pangocairo) echo "pangocairo" ;;
        graphene) echo "graphene-1.0" ;;
        gtk) echo "gtk4 gtk4-unix-print" ;;
        gdk|gsk) echo "gtk4" ;;
        adw) echo "libadwaita-1" ;;
        gst) echo "gstreamer-1.0" ;;
        *) echo "" ;;
    esac
}

failures=0
checked=0

for dir in "$TMP/abi"/*; do
    [[ -d "$dir" ]] || continue
    pkg="$(basename "$dir")"
    pc="$(pkg_config_for "$pkg")"
    if [[ -z "$pc" ]]; then
        echo "[skip] $pkg (no pkg-config mapping)"
        continue
    fi
    # shellcheck disable=SC2046
    cflags="$(pkg-config --cflags $pc)"

    for kind in layout constant; do
        cfile="$dir/${kind}.c"
        ofile="$dir/${kind}.odin"
        [[ -f "$cfile" && -f "$ofile" ]] || continue
        checked=$((checked + 1))

        if ! gcc -O0 -w "$cfile" $cflags -o "$dir/${kind}_c" 2>"$dir/${kind}_c.err"; then
            echo "[FAIL] $pkg/$kind: gcc compile failed:"
            head -n 20 "$dir/${kind}_c.err"
            failures=$((failures + 1))
            continue
        fi
        if ! odin build "$ofile" -file -out:"$dir/${kind}_odin" 2>"$dir/${kind}_odin.err"; then
            echo "[FAIL] $pkg/$kind: odin build failed:"
            head -n 20 "$dir/${kind}_odin.err"
            failures=$((failures + 1))
            continue
        fi
        "$dir/${kind}_c" > "$dir/${kind}_c.out"
        "$dir/${kind}_odin" > "$dir/${kind}_odin.out"
        if diff -u "$dir/${kind}_c.out" "$dir/${kind}_odin.out" > "$dir/${kind}.diff"; then
            count="$(wc -l < "$dir/${kind}_c.out")"
            echo "[PASS] $pkg/$kind ($count checks)"
        else
            echo "[FAIL] $pkg/$kind mismatch:"
            head -n 30 "$dir/${kind}.diff"
            failures=$((failures + 1))
        fi
    done
done

echo "==> abi suites checked: $checked, failures: $failures"
if [[ "$failures" -ne 0 ]]; then
    exit 1
fi
