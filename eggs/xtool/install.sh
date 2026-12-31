#!/bin/bash
set -e
# xtool.AppImage from xtool-org/xtool releases (latest).
TMP="$(mktemp -d)"
curl -fL "https://github.com/xtool-org/xtool/releases/latest/download/xtool-x86_64.AppImage" -o "$TMP/xtool"
chmod +x "$TMP/xtool"
sudo -n install -m 755 "$TMP/xtool" /usr/local/bin/xtool
rm -rf "$TMP"
echo "xtool $(xtool --version)"
