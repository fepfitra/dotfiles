#!/bin/bash
# MoboLink (redx7988/MoboLink) — DeX-style Android desktop on Wayland.
# No AUR package yet; build the mobolink-bin PKGBUILD from the repo.
set -e
if pacman -Q mobolink-bin >/dev/null 2>&1; then exit 0; fi
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone -q --depth 1 https://github.com/redx7988/MoboLink.git "$tmp/MoboLink"
cd "$tmp/MoboLink/contrib/arch/mobolink-bin"
makepkg -si --noconfirm
