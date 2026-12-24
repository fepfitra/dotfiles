#!/bin/bash
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"

# GNOME Keyring = Secret Service (org.freedesktop.secrets). Needed by zapfast,
# dcal account tokens and other libsecret apps.
sudo -n pacman -S --needed --noconfirm gnome-keyring libsecret

# Unlock/create the login keyring at login via PAM (greetd is the display manager).
# The login keyring password equals the user's login password.
sudo -n install -m 644 "$SRC/greetd.pam" /etc/pam.d/greetd

# Keep the login keyring password in sync when the user password changes.
sudo -n install -m 644 "$SRC/passwd.pam" /etc/pam.d/passwd

# Daemon socket/service auto-starts with the user session.
systemctl --user enable --now gnome-keyring-daemon.socket gnome-keyring-daemon.service
echo "gnome-keyring ready (log out and back in to unlock the login keyring)"
