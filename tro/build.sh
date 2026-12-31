#!/bin/sh
# Cross-compiles the TRO env logger (upstream: prostone4's Env Logger, pinned) to Windows x64; the bot runs it with wine.
set -eu
out=${1:-/out}
git clone -q https://github.com/prostone4/LeakD-EnvLogger.git /tmp/tro-src
cd /tmp/tro-src
git checkout -q f5de2cc
# rename to TRO (sources only; vendored libraries are left alone)
grep -rliI leakd --exclude-dir=.git --exclude-dir=third_party --exclude-dir=api . | xargs sed -i 's#https\?://leakd\.fr#TRO#gI; s/leakd\.fr/TRO/gI; s/leakd/TRO/gI'
mv assets/leakd.ico assets/TRO.ico
# GCC needs an explicit function pointer here (MSVC does not)
sed -i 's/std::pair{0.0, setOff}, {3.0, fadeAway}/std::pair{0.0, \&setOff}, {3.0, \&fadeAway}/' src/engine/services/part_tools.cpp
cat > /tmp/mingw.cmake <<'T'
set(CMAKE_SYSTEM_NAME Windows)
set(CMAKE_SYSTEM_PROCESSOR AMD64)
set(CMAKE_C_COMPILER x86_64-w64-mingw32-gcc-posix)
set(CMAKE_CXX_COMPILER x86_64-w64-mingw32-g++-posix)
set(CMAKE_RC_COMPILER x86_64-w64-mingw32-windres)
set(CMAKE_CROSSCOMPILING_EMULATOR wine)
T
cmake -S . -B /tmp/tro-build -G Ninja -DCMAKE_TOOLCHAIN_FILE=/tmp/mingw.cmake -DCMAKE_BUILD_TYPE=Release
WINEDEBUG=-all cmake --build /tmp/tro-build --target rbxenv -j"${TRO_JOBS:-2}"
mkdir -p "$out"
x86_64-w64-mingw32-strip -o "$out/tro.exe" /tmp/tro-build/src/cli/rbxenv.exe
