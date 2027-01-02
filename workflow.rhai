import "helper" as helper;

export let workflow = #{
	alacritty: #{
		targets: "~/.config/alacritty",
		enabled: false,
		unsafe_shell_hooks: helper::arch_prescripts("alacritty")
	},
	carapace: #{
		targets: "~/.config/carapace",
		enabled: true,
		unsafe_shell_hooks: helper::arch_prescripts("carapace-bin")
	},
	fish: #{
		targets: "~/.config/fish",
		enabled: true,
		unsafe_shell_hooks: helper::arch_prescripts("fish fisher")
	},
	nushell: #{
		targets: "~/.config/nushell",
		enabled: true,
		unsafe_shell_hooks: #{
			pre_deploy: helper::arch_install("nushell zoxide fortune-mod bc less"),
		}
	},
	onefetch: #{
		targets: "~/.config/onefetch",
		enabled: true,
		unsafe_shell_hooks: helper::arch_prescripts("onefetch")
	},
	patch: #{
		targets: "~/.local/share/patch-egg",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: "curl -fsSL https://patch.smr.gg/install.sh | sh",
			pre_undeploy: "curl -fsSL https://patch.smr.gg/install.sh | sh -s -- --uninstall ; rm -rf ~/.config/patch ~/.cache/patch",
		}
	},
	limusic: #{
		targets: "~/.local/share/limusic",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: helper::arch_prescripts("limusic-bin")
	},
	xtool: #{
		targets: "~/.local/share/xtool",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: "sudo -n pacman -S --needed --noconfirm unzip zip >/dev/null && bash $HOME/.config/yolk/eggs/xtool/install.sh",
			pre_undeploy: "sudo -n rm -f /usr/local/bin/xtool",
		}
	},
	altserver: #{
		targets: "~/.local/share/altserver",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: "paru -S --needed --noconfirm altserver-bin usbmuxd && sudo -n systemctl enable --now usbmuxd.service altserver.service",
			pre_undeploy: "sudo -n systemctl disable --now altserver.service ; paru -R --noconfirm altserver-bin",
		}
	},
	"artcraft-launcher": #{
		targets: "~/.local/share/artcraft-launcher-egg",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: "bash $HOME/.config/yolk/eggs/artcraft-launcher/install.sh",
			pre_undeploy: "sudo -n pacman -R --noconfirm ai.storyteller.artcraft-launcher",
		}
	},
	tinydroid: #{
		targets: "~/.local/share/tinydroid-egg",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: "bash $HOME/.config/yolk/eggs/tinydroid/install.sh",
			pre_undeploy: "rm -rf ~/.local/share/tinydroid ~/.local/bin/tinydroid ~/.local/share/applications/tinydroid.desktop",
		}
	},
	bluetooth: #{
		targets: "~/.local/share/bluetooth",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: helper::arch_install("bluez bluez-utils") + " && sudo -n systemctl enable --now bluetooth.service",
			pre_undeploy: helper::arch_uninstall("bluez bluez-utils"),
		}
	},
	xdg: #{
		targets: "~/.config",
		enabled: true,
		strategy: "merge",
	},
	starship: #{
		targets: "~/.config",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: helper::arch_prescripts("starship")
	},
	tmux: #{
		targets: "~",
		enabled: true,
		strategy: "merge",
		templates: [".tmux.conf"],
	},
	qutebrowser: #{
		targets: "~/.config/qutebrowser",
		enabled: true,
		unsafe_shell_hooks: helper::arch_prescripts("qutebrowser")
	},
	"zen-browser": #{
		targets: "~/.zen",
		enabled: true,
		strategy: "merge",
	},
	"conduit-quick-ask": #{
		targets: "~/.local/share/applications",
		enabled: true,
		strategy: "merge",
	},
	keyring: #{
		targets: "~/.local/share/keyring",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: "bash $HOME/.config/yolk/eggs/keyring/install.sh",
			pre_undeploy: "sudo -n pacman -R --noconfirm gnome-keyring",
		}
	},
	sysstat: #{
		targets: "~/.local/share/sysstat",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: helper::arch_install("sysstat") + " && sudo -n systemctl enable --now sysstat-collect.timer sysstat.service systemd-oomd.service",
			pre_undeploy: helper::arch_uninstall("sysstat"),
		}
	},
	"jupyterlab-desktop": #{
		targets: "~/.local/share/jupyterlab-desktop",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: helper::arch_prescripts("jupyterlab-desktop-bin")
	},
	zapfast: #{
		targets: "~/.local/share/zapfast",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: "pacman -Q zapfast 2>/dev/null || curl -fsSL https://zapfast.rocks/install | sh",
			pre_undeploy: "sudo -n pacman -R --noconfirm zapfast",
		}
	},
	darkline: #{
		targets: "~/.local/share/darkline",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: "curl -fsSL https://github.com/anomalyco/darkline/releases/latest/download/install.sh | sh && install -Dm644 \"$HOME/.config/yolk/eggs/darkline/anomaly.darkline.desktop\" \"$HOME/.local/share/applications/anomaly.darkline.desktop\"",
			pre_undeploy: "rm -rf ~/.local/bin/darkline ~/.local/bin/darkline-desktop ~/.local/share/anomaly.darkline ~/.local/share/applications/anomaly.darkline.desktop",
		}
	},
	sunshine: #{
		targets: "~/.config/sunshine",
		enabled: true,
		unsafe_shell_hooks: #{
			pre_deploy: helper::arch_install("sunshine-bin intel-media-driver"),
		}
	},
	mobolink: #{
		targets: "~/.local/share/mobolink",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: "$HOME/.config/yolk/eggs/mobolink/install.sh",
			pre_undeploy: "sudo -n pacman -R --noconfirm mobolink-bin",
		}
	},
	waydroid: #{
		targets: "~/.local/share/waydroid",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: helper::arch_install("waydroid") + " && \"$HOME/.config/yolk/eggs/waydroid/install.sh\"",
			pre_undeploy: "systemctl --user disable --now waydroid-session.service 2>/dev/null ; rm -f $HOME/.config/systemd/user/waydroid-session.service ; systemctl --user daemon-reload ; sudo -n systemctl disable --now waydroid-container.service 2>/dev/null ; sudo -n lxc-stop -P /var/lib/waydroid/lxc -n waydroid 2>/dev/null ; paru -R --noconfirm waydroid ; for m in $(findmnt -R /var/lib/waydroid -n -o TARGET 2>/dev/null | tac); do sudo -n umount -l $m; done ; sudo -n rm -rf /var/lib/waydroid ; true",
		}
	},
	"android-cli": #{
		targets: "~/.local/share/android-cli",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: "curl -fsSL https://dl.google.com/android/cli/latest/linux_x86_64/install.sh | bash && ~/.local/bin/android init && ~/.local/bin/android sdk install platforms/android-35 build-tools/35.0.0",
			pre_undeploy: "rm -rf ~/Android ~/.android ~/.local/bin/android ~/.hermes/skills/android-cli",
		}
	},
	dcal: #{
		targets: "~/.local/share/dankcal",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: helper::arch_prescripts("dux-calendar-bin")
	},
	conduit: #{
		targets: "~/.config/Conduit",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: helper::arch_prescripts("hermes-conduit-desktop-bin libappindicator-gtk3")
	},
	vivaldi: #{
		targets: "~/.config/vivaldi",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: helper::arch_prescripts("vivaldi vivaldi-ffmpeg-codecs")
	},
	skykeep: #{
		targets: "~/.config/io.github.yashwanthkamireddi.Skykeep",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: helper::arch_prescripts("skykeep-bin")
	},
	megasync: #{
		targets: "~/.local/share/data/Mega Limited",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: helper::arch_prescripts("megasync-bin")
	},
	obs: #{
		targets: "~/.config/obs-studio",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: helper::arch_install("obs-studio") + " && \"$HOME/.config/yolk/eggs/obs/install.sh\"",
			pre_undeploy: helper::arch_uninstall("obs-studio v4l2loopback-dkms v4l2loopback-utils"),
		}
	},
	legcord: #{
		targets: "~/.config/legcord",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: helper::arch_install("legcord-bin") + " && sudo sed -i 's/_OPTIONS=\"env ELECTRON_OZONE_PLATFORM_HINT=auto\"/export ELECTRON_OZONE_PLATFORM_HINT=auto/' /usr/bin/legcord && sudo sed -i 's/ \"\\${_OPTIONS}\"//g' /usr/bin/legcord",
			pre_undeploy: helper::arch_uninstall("legcord-bin"),
		}
	},
	beeper: #{
		targets: "~/.config/Beeper",
		enabled: false,
		strategy: "merge",
		unsafe_shell_hooks: helper::arch_prescripts("beeper-bin")
	},
	element: #{
		targets: "~/.config/Element",
		enabled: false,
		strategy: "merge",
		unsafe_shell_hooks: helper::arch_prescripts("element-desktop")
	},
	bottles: #{
		targets: "~/.config/bottles",
		enabled: false,
		strategy: "merge",
		unsafe_shell_hooks: helper::arch_prescripts("bottles")
	},
	thunderbird: #{
		targets: "~/.thunderbird",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: helper::arch_prescripts("thunderbird")
	},
	anki: #{
		targets: "~/.local/share/Anki2",
		enabled: true,
		strategy: "merge",
		unsafe_shell_hooks: #{
			pre_deploy: helper::arch_install("anki") + " && mkdir -p ~/.local/bin && echo '#!/bin/sh' > ~/.local/bin/anki && echo 'PYTHONPATH=/usr/lib/python3.13/site-packages uv run --quiet --python 3.13 --with requests --with beautifulsoup4 --with flask --with protobuf --with waitress --with decorator --with PyQt6 --with PyQt6-WebEngine --with distro /usr/bin/anki \"$@\"' >> ~/.local/bin/anki && chmod +x ~/.local/bin/anki && mkdir -p ~/.local/share/applications && cp /usr/share/applications/anki.desktop ~/.local/share/applications/anki.desktop && sed -i \"s|^Exec=.*|Exec=$HOME/.local/bin/anki %f|\" ~/.local/share/applications/anki.desktop && sed -i \"s|^TryExec=.*|TryExec=$HOME/.local/bin/anki|\" ~/.local/share/applications/anki.desktop",
			pre_undeploy: helper::arch_uninstall("anki") + " && rm -f ~/.local/bin/anki && rm -f ~/.local/share/applications/anki.desktop"
		}
	},
	"pacman-hooks": #{
		targets: "~/.local/share/yolk/pacman-hooks",
		enabled: true,
		unsafe_shell_hooks: #{
			pre_deploy: helper::arch_install("pacman-contrib") + " && sudo mkdir -p /etc/pacman.d/hooks && sudo cp \"$HOME/.config/yolk/eggs/pacman-hooks/90-paccache.hook\" /etc/pacman.d/hooks/",
			pre_undeploy: "sudo rm -f /etc/pacman.d/hooks/90-paccache.hook"
		}
	},
}
