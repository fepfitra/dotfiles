#!/bin/bash
set -e
VER="${ARTCRAFT_LAUNCHER_VERSION:-0.21.3}"
base="https://github.com/storytold/craft-launcher/releases/download/v$VER"
pkg="artcraft-launcher-$VER-linux-x86_64.pkg.tar.zst"

TMP="$(mktemp -d)"
curl -fsSL -o "$TMP/$pkg" "$base/$pkg"
curl -fsSL -o "$TMP/SHA256SUMS.txt" "$base/SHA256SUMS.txt"
( cd "$TMP" && grep -E "  ${pkg}\$" SHA256SUMS.txt | sha256sum -c - )
sudo -n pacman -U --noconfirm "$TMP/$pkg"
rm -rf "$TMP"
echo "artcraft-launcher $VER installed"
