#!/bin/sh
# Tautic has moved to https://github.com/tautic-lang/tautic
# This address keeps working: it runs the installer from the new site.
set -eu

url=https://tautic-lang.github.io/tautic/install.sh
script=$(mktemp)
trap 'rm -f "$script"' EXIT
if command -v curl >/dev/null 2>&1; then
  curl -fsSL --retry 3 -o "$script" "$url"
else
  wget -q -O "$script" "$url"
fi
sh "$script" "$@"
