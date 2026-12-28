#!/bin/bash
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"
VER="${TINYDROID_VERSION:-0.11.1}"
DEST="$HOME/.local/share/tinydroid"

if [ ! -x "$DEST/tinydroid" ]; then
	TMP="$(mktemp -d)"
	curl -fsSL -o "$TMP/td.tar.xz" "https://github.com/zhinea/tinydroid/releases/download/v$VER/tinydroid-v$VER-linux-x86_64.tar.xz"
	curl -fsSL -o "$TMP/SHA256SUMS" "https://github.com/zhinea/tinydroid/releases/download/v$VER/SHA256SUMS"
	( cd "$TMP" && grep 'linux-x86_64.tar.xz' SHA256SUMS | sed "s#tinydroid-v$VER-linux-x86_64.tar.xz#td.tar.xz#" | sha256sum -c - )
	tar -xf "$TMP/td.tar.xz" -C "$TMP"
	mkdir -p "$DEST"
	cp -a "$TMP/tinydroid-linux-x86_64/." "$DEST/"
	chmod +x "$DEST/tinydroid"
	rm -rf "$TMP"
fi

install -Dm755 "$SRC/tinydroid" "$HOME/.local/bin/tinydroid"
install -Dm755 "$SRC/tinydroid-window" "$HOME/.local/bin/tinydroid-window"
install -Dm644 "$SRC/tinydroid.desktop" "$HOME/.local/share/applications/tinydroid.desktop"
update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
echo "tinydroid ready: tinydroid --serve 8080 --net  → http://localhost:8080"
