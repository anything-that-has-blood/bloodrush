#!/bin/sh
# Installs or updates Bloodrush for macOS and Linux:
#   curl -fsSL https://github.com/anything-that-has-blood/bloodrush/releases/latest/download/install.sh | sh
# It goes to ~/.local/bin, or to the folder that BLOODRUSH_BIN names. Sessions and config.json are kept elsewhere.
set -eu
from="${BLOODRUSH_FROM:-https://github.com/anything-that-has-blood/bloodrush/releases/latest/download}"
to="${BLOODRUSH_BIN:-$HOME/.local/bin}"
case "$(uname -sm)" in
  "Darwin arm64") name=bloodrush-macos-arm64 ;;
  "Linux x86_64") name=bloodrush-linux-x86_64 ;;
  "Linux aarch64" | "Linux arm64") name=bloodrush-linux-arm64 ;;
  *) echo "There is no Bloodrush release for $(uname -sm), only for macOS on Apple silicon and Linux on x86-64 and arm64. You can build it from source: https://github.com/anything-that-has-blood/bloodrush" >&2; exit 1 ;;
esac
mkdir -p "$to"
to="$(cd "$to" && pwd)"
if [ -d "$to/bloodrush" ]; then echo "$to/bloodrush is a folder. Name another place with BLOODRUSH_BIN." >&2; exit 1; fi
# In the same folder, so that the last step is one rename.
new="$(mktemp -d "$to/.bloodrush.XXXXXX")"
trap 'rm -rf "$new"' EXIT
trap 'exit 130' INT TERM
echo "Downloading $name"
curl -fL --progress-bar "$from/$name" -o "$new/$name"
curl -fsSL "$from/SHA256SUMS" -o "$new/SHA256SUMS"
(
  cd "$new"
  grep " $name\$" SHA256SUMS > sum
  if command -v sha256sum > /dev/null; then sha256sum -c sum; else shasum -a 256 -c sum; fi
) > /dev/null 2>&1 || { echo "The checksum of the download is wrong, so nothing was installed. Try again." >&2; exit 1; }
chmod 755 "$new/$name"
version="$("$new/$name" --version)" || { echo "The program does not run on this computer, so nothing was installed." >&2; exit 1; }
mv -f "$new/$name" "$to/bloodrush"
echo "Installed $version in $to."
first="$(command -v bloodrush || true)"
if [ -n "$first" ] && [ "$first" != "$to/bloodrush" ]; then echo "The shell still finds another one first: $first"; fi
case ":$PATH:" in *":$to:"*) ;; *) echo "Add it to your PATH: export PATH=\"$to:\$PATH\"" ;; esac
