default:
    @just --list

build:
    odin build src/ -o:speed -out:odin-gir

build-debug:
    odin build src/ -debug -out:odin-gir

generate *args: build
    rm -rf bindings
    ./odin-gir --out bindings {{args}}

check:
    VERIFY_OUT=1 VERIFY_ABI=0 ./scripts/verify.sh

test-abi: build
    ./scripts/test_abi.sh

test:
    VERIFY_OUT=1 VERIFY_ABI=1 ./scripts/verify.sh
    ./scripts/test_abi.sh
    odin test helper/
    odin test tests/runtime/

clean:
    rm -f odin-gir tests/abi_probe/probe_c tests/abi_probe/probe_odin
