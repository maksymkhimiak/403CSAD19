#!/usr/bin/env sh
set -eu

cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure

if [ -x build/hello ]; then
    output=$(build/hello)
elif [ -f build/Release/hello.exe ]; then
    output=$(build/Release/hello.exe)
else
    printf 'Could not find the built hello executable\n' >&2
    exit 1
fi

if [ "$output" != "Hello World" ]; then
    printf 'Expected "Hello World", got "%s"\n' "$output" >&2
    exit 1
fi

printf '%s\n' "$output"
