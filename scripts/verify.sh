#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

echo "==> [verify] odin test src/"
odin test src/

echo "==> [verify] odin test tests/"
odin test tests/

echo "==> [verify] odin check src/"
odin check src/

if [[ "${VERIFY_OUT:-0}" == "1" ]] && [[ -d bindings ]]; then
    echo "==> [verify] odin check bindings/*"
    for dir in bindings/*/; do
        if [[ -d "$dir" ]] && compgen -G "${dir}*.odin" > /dev/null; then
            echo "    checking $dir"
            odin check "$dir" -no-entry-point
        fi
    done
fi

if [[ "${VERIFY_ABI:-0}" == "1" ]] && [[ -f tests/abi_probe/run.sh ]]; then
    echo "==> [verify] abi_probe"
    bash tests/abi_probe/run.sh
fi

echo "==> [verify] done"
