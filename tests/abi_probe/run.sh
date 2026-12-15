#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
gcc -O2 "$DIR/probe.c" $(pkg-config --cflags glib-2.0 gobject-2.0 gtk4 gstreamer-1.0) -o "$DIR/probe_c"
odin build "$DIR" -out:"$DIR/probe_odin"

C_OUT="$("$DIR/probe_c")"
ODIN_OUT="$("$DIR/probe_odin")"

echo "--- C ABI ---"
echo "$C_OUT"
echo "--- Odin ABI ---"
echo "$ODIN_OUT"

diff -u <(echo "$C_OUT") <(echo "$ODIN_OUT")
echo "ABI PROBE: 100% MATCH"
