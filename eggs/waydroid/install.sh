#!/bin/bash
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"

# 1.7 GB system/vendor images are not tracked by yolk — download once.
if [ ! -f /var/lib/waydroid/images/system.img ]; then
	sudo -n waydroid init
fi

# Kernel is the rust_binder build (no binder_linux module) — waydroid's own
# probeBinderDriver mounts /dev/binderfs and allocates the nodes via ioctl.
install -Dm644 "$SRC/waydroid-session.service" "$HOME/.config/systemd/user/waydroid-session.service"
systemctl --user daemon-reload
systemctl --user enable waydroid-session.service
sudo -n systemctl enable --now waydroid-container.service
systemctl --user restart waydroid-session.service || true
echo "waydroid ready"
