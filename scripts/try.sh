#!/bin/sh
# Tries a built executable without any network: try.sh FILE
set -eu
one="$1"
case "$one" in */*) ;; *) one="./$one" ;; esac
"$one" --version | grep -q '^bloodrush [0-9]'
"$one" --help | grep -q 'bloodrush load'
"$one" --ignore-stdin --offline POST example.org name=Ada | grep -q '"name":"Ada"'
"$one" load --help | grep -q -- '-n'
echo "$one runs"
