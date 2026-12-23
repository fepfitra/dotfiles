#!/bin/bash
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"

SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" pacman -S --needed --noconfirm v4l2loopback-dkms v4l2loopback-utils linux-headers
SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" cp "$SRC/v4l2loopback.conf" /etc/modprobe.d/v4l2loopback.conf
SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" cp "$SRC/v4l2loopback.modules" /etc/modules-load.d/v4l2loopback.conf
SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" modprobe v4l2loopback exclusive_caps=1 card_label="OBS Virtual Camera" || true
echo "OBS virtual camera ready"
