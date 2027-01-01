#!/bin/sh
# Builds the `.tro_test` env logger for Linux: the same pinned upstream as tro/, plus the patch from b9049685-ui/TRO-.
set -eu
here=$(dirname "$(readlink -f "$0")")
out=${1:-/out}
git clone -q https://github.com/prostone4/LeakD-EnvLogger.git /tmp/test-src
cd /tmp/test-src
git checkout -q f5de2cc
git apply "$here/engine.patch"
# every "LeakD" becomes "tro" (vendored libraries are left alone)
grep -rliI leakd --exclude-dir=.git --exclude-dir=third_party --exclude-dir=api . | xargs sed -i 's#https\?://leakd\.fr#tro#gI; s/leakd\.fr/tro/gI; s/leakd/tro/gI'
mv assets/leakd.ico assets/tro.ico
cmake -S . -B /tmp/test-build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build /tmp/test-build --target rbxenv -j"${TRO_JOBS:-2}"
mkdir -p "$out"
strip -o "$out/tro_test" /tmp/test-build/src/cli/rbxenv
