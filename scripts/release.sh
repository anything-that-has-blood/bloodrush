#!/bin/sh
# Builds the release executables of this system in dist/: on a Mac bloodrush-macos-arm64, on Linux bloodrush-linux-x86_64 or
# bloodrush-linux-arm64, which are static. Linux needs clang 19, lld 19 and musl-tools.
set -eu
cd "$(dirname "$0")/.."
mkdir -p dist

make() {
  blood build bloodrush.main --release --opt=z --lto=full --target "$1" -o "dist/$2"
  ls -l "dist/$2"
}

case "$(uname -sm)" in
  "Darwin arm64") make aarch64-apple-darwin bloodrush-macos-arm64 ;;
  "Linux x86_64")
    # Any 64-bit processor, also one without AVX2.
    export BLOOD_CPU=generic
    make x86_64-unknown-linux-musl bloodrush-linux-x86_64 ;;
  "Linux aarch64") make aarch64-unknown-linux-musl bloodrush-linux-arm64 ;;
  *) echo "There is no release for $(uname -sm)." >&2; exit 1 ;;
esac
