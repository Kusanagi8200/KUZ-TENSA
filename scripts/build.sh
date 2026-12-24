#!/usr/bin/env bash
set -Eeuo pipefail
umask 077
BASE=/opt/KUZ-TENSA
cd "$BASE/extensa"
test "$(git rev-parse HEAD)" = 77dec51a85e1c1587d9c4db0708aba0745175ed7
test -z "$(git status --porcelain)"
test ! -e build.ninja
test ! -e build
export CPATH="$BASE/deps/root/usr/include"
export LIBRARY_PATH="$BASE/deps/root/usr/lib/x86_64-linux-gnu"
export LD_LIBRARY_PATH="$LIBRARY_PATH:/usr/local/cuda-13.2/lib64"
test -f "$CPATH/liburing.h"
test -f "$CPATH/pcre2.h"
python3 configure.py --target-os=linux --models=qwen4_moe --cuda-arch=120a --cuda-path=/usr/local/cuda-13.2 --cxx=/usr/bin/g++
ninja -n
nice -n 10 ninja -j 4
for binary in build/extensa build/extensa-test; do
    links=$(ldd "$binary")
    printf '%s\n' "$links"
    if grep -q 'not found' <<< "$links"; then exit 1; fi
    sha256sum "$binary"
done
