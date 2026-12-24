# nixos dotfiles
My dotfiles for NixOS, built around Hyprland and Tokyo Night.

<div align="center">

![NixOS](https://img.shields.io/badge/Nixos-26.05-blue?style=flat&logo=nixos&labelColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-0.55.4-blue?style=flat&logo=hyprland)
![License](https://img.shields.io/badge/License-AGPL--3.0-blue?style=flat)

</div>

## Keybinds

| Keys                                      | Action                              |
| ----------------------------------------- | ----------------------------------- |
| `Super + Return`                          | Kitty                               |
| `Super + D`                               | Wofi (Launcher)                     |
| `Super + N`                               | Nemo (File Manager)                 |
| `Super + F`                               | Toggle Fullscreen                   |
| `Super + V`                               | Toggle Float                        |
| `Super + P`                               | Toggle Pseudo                       |
| `Super + J`                               | Toggle Split                        |
| `Super + S`                               | Region Screenshot                   |
| `Print`                                   | Workspace Screenshot                |
| `Super + Q`                               | Close Window                        |
| `Super + X`                               | Lock Screen                         |
| `Super + Shift + E`                       | Exit Hyprland                       |
| `Super + [H J K L]`                       | Move Window Focus                   |
| `Super + Shift + [H J K L]`               | Move Window                         |
| `Super + [0-9]`                           | Switch Workspaces                   |
| `Super + Shift + [0-9]`                   | Move Active Window to a Workspace   |
| `Super + Mouse Up` / `Super + Mouse Down` | Scroll Workspaces                   |
| `Super + LMB` / `Super + RMB`             | Drag / Resize Window                |
| `Super + Ctrl + [H J K L]`                | Resize Window                       |

## Layout
```
.
├── LICENSE
├── README.md
├── config
│   └── luke
│       ├── FreeCAD
│       │   └── FreeCAD.conf
│       ├── btop
│       │   └── btop.conf
│       ├── dunst
│       │   └── dunstrc
│       ├── easyeffects
│       │   └── hd600_vshape.txt
│       ├── fastfetch
│       │   └── config.jsonc
│       ├── htop
│       │   └── htoprc
│       ├── hypr
│       │   ├── hypridle.conf
│       │   ├── hyprland
│       │   │   ├── animations.lua
│       │   │   ├── autostart.lua
│       │   │   ├── env.lua
│       │   │   ├── general.lua
│       │   │   ├── input.lua
│       │   │   ├── keybinds.lua
│       │   │   ├── monitors.lua
│       │   │   ├── permissions.lua
│       │   │   └── rules.lua
│       │   ├── hyprland.lua
│       │   └── hyprlock.conf
│       ├── hypr-desktop
│       │   ├── hypridle.conf
│       │   ├── hyprland
│       │   │   ├── animations.lua
│       │   │   ├── autostart.lua
│       │   │   ├── env.lua
│       │   │   ├── general.lua
│       │   │   ├── input.lua
│       │   │   ├── keybinds.lua
│       │   │   ├── monitors.lua
│       │   │   ├── permissions.lua
│       │   │   └── rules.lua
│       │   ├── hyprland.lua
│       │   └── hyprlock.conf
│       ├── hypr-laptop
│       │   ├── hypridle.conf
│       │   ├── hyprland
│       │   │   ├── animations.lua
│       │   │   ├── autostart.lua
│       │   │   ├── env.lua
│       │   │   ├── general.lua
│       │   │   ├── input.lua
│       │   │   ├── keybinds.lua
│       │   │   ├── monitors.lua
│       │   │   ├── permissions.lua
│       │   │   └── rules.lua
│       │   ├── hyprland.lua
│       │   └── hyprlock.conf
│       ├── kitty
│       │   ├── catppuccin_macchiato.conf
│       │   ├── kitty.conf
│       │   └── tokyo_night.conf
│       ├── nvim
│       │   ├── init.lua
│       │   └── nvim-pack-lock.json
│       ├── obs-studio
│       │   └── themes
│       │       ├── Catppuccin.obt
│       │       ├── Catppuccin_Macchiato.ovt
│       │       └── tokyonight.ovt
│       ├── prism-launcher
│       │   ├── prismlauncher.cfg
│       │   └── themes
│       │       └── tokyonight
│       │           ├── resources
│       │           ├── theme.json
│       │           └── themeStyle.css
│       ├── starship
│       │   └── starship.toml
│       ├── vesktop
│       │   └── themes
│       │       └── macchiato.theme.css
│       ├── waybar
│       │   ├── config
│       │   ├── modules
│       │   └── style.css
│       ├── wofi
│       │   └── style.css
│       └── yomitan
│           └── dictionaries
│               ├── base.txt
│               ├── frequency
│               │   ├── jiten_freq_Anime.zip
│               │   ├── jiten_freq_Novel.zip
│               │   ├── jiten_freq_YouTube.zip
│               │   └── jiten_freq_global.zip
│               ├── grammar
│               │   ├── [Grammar] Bunpro.zip
│               │   ├── [Grammar] Dictionary of Japanese Grammar 日本語文法辞典 (Recommended).zip
│               │   └── [Grammar] Handbook of Japanese Grammar.zip
│               └── pitch
│                   └── [Pitch] アクセント辞典v2.zip
├── configuration.nix
├── flake.lock
├── flake.nix
├── hardware-configuration.nix
├── home
│   ├── common.nix
│   ├── guest.nix
│   └── luke.nix
├── modules
│   ├── home
│   │   └── luke
│   │       ├── README.txt
│   │       ├── dev
│   │       │   ├── default.nix
│   │       │   ├── git.nix
│   │       │   ├── llm.nix
│   │       │   └── nvim.nix
│   │       ├── input.nix
│   │       ├── packages.nix
│   │       ├── shell
│   │       │   ├── bash.nix
│   │       │   └── default.nix
│   │       ├── symlinks-desktop.nix
│   │       └── symlinks-laptop.nix
│   └── system
│       ├── display
│       │   ├── default.nix
│       │   └── hyprland.nix
│       ├── fonts.nix
│       ├── locale.nix
│       ├── networking
│       │   ├── default.nix
│       │   ├── dns.nix
│       │   ├── mullvad.nix
│       │   ├── smb.nix
│       │   ├── ssh.nix
│       │   ├── system.nix
│       │   └── wireguard.nix
│       ├── packages.nix
│       ├── services
│       │   ├── appimage.nix
│       │   ├── audio.nix
│       │   ├── default.nix
│       │   ├── display-manager.nix
│       │   ├── input.nix
│       │   └── power.nix
│       ├── steam.nix
│       ├── tz-desktop.nix
│       ├── tz-laptop.nix
│       └── users
│           ├── default.nix
│           ├── guest.nix
│           └── luke.nix
└── readme_template.md

44 directories, 113 files
```
