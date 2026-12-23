#!/bin/bash
set -e

# Deploy dms-greeter config from this egg into /etc/greetd.
SRC="$(cd "$(dirname "$0")" && pwd)"

command -v dms-greeter >/dev/null || {
	echo "dms-greeter missing: install dux-greeter-bin (AUR) first" >&2
	exit 1
}

sudo mkdir -p /etc/greetd/niri
sudo cp "$SRC/config.toml" /etc/greetd/config.toml
sudo cp "$SRC/niri/config.kdl" "$SRC/niri/dms.kdl" /etc/greetd/niri/

# greeter user + cache dir (dms-greeter install creates these too)
id greeter >/dev/null 2>&1 || sudo useradd -r -g greeter -d /var/lib/greeter -s /bin/bash -c "System Greeter" greeter
sudo mkdir -p /var/lib/greeter /var/cache/dms-greeter
sudo chown greeter:greeter /var/lib/greeter /var/cache/dms-greeter
sudo chmod 2770 /var/cache/dms-greeter

sudo systemctl disable sddm 2>/dev/null || true
sudo systemctl enable greetd
echo "greetd configured (reboot to use the dms-greeter login screen)"
