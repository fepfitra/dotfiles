#!/usr/bin/env bash
# One-shot Arch bootstrap for this yolk setup. Run with a real tty as $USER.
set -euo pipefail

say() { printf '\n== %s\n' "$*"; }

say "1/6 base packages"
sudo pacman -S --needed --noconfirm git base-devel

say "2/6 paru"
if ! command -v paru >/dev/null; then
	tmp=$(mktemp -d)
	git clone -q --depth 1 https://aur.archlinux.org/paru-bin.git "$tmp/paru-bin"
	(cd "$tmp/paru-bin" && makepkg -si --noconfirm)
fi

say "3/6 yolk"
command -v yolk >/dev/null || paru -S --needed --noconfirm yolk-bin

say "4/6 passwordless sudo (required: hooks run without a tty)"
printf '%s ALL=(ALL) NOPASSWD: ALL\n' "$USER" > /tmp/90-sudo-nopasswd
sudo install -o root -g root -m 440 /tmp/90-sudo-nopasswd /etc/sudoers.d/90-sudo-nopasswd
rm -f /tmp/90-sudo-nopasswd

say "5/6 paru.conf (SudoFlags=-n, no SudoLoop)"
mkdir -p ~/.config/paru
grep -q '^\[bin\]' ~/.config/paru/paru.conf 2>/dev/null ||
	printf '\n[bin]\nSudoFlags = -n\n' >> ~/.config/paru/paru.conf
# SudoLoop breaks with NOPASSWD: paru calls `sudo -n -v`, which always fails.
sed -i '/^SudoLoop$/d' ~/.config/paru/paru.conf

say "6/6 yolk sync"
cd ~/.config/yolk
yolk sync

# dux shell lives in extra, not in an egg hook — install explicitly
sudo pacman -S --needed --noconfirm dux-shell

say "tpm plugins"
[ -d ~/.tmux/plugins/tpm ] || git clone -q --depth 1 https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
~/.tmux/plugins/tpm/bin/install_plugins >/dev/null
echo "done"
