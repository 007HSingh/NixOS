<div align="center">

# ❄️ NixOS Configuration

**A modular, flake-based desktop built on Umbriel and Noctalia, dressed in Catppuccin Mocha.**

[![NixOS](https://img.shields.io/badge/NixOS-unstable-89b4fa?logo=nixos&logoColor=white&style=for-the-badge)](https://nixos.org)
[![Compositor](https://img.shields.io/badge/WM-Umbriel-cba6f7?style=for-the-badge)](https://docs.noctalia.dev/umbriel/)
[![Shell](https://img.shields.io/badge/Shell-Noctalia-94e2d5?style=for-the-badge)](https://github.com/noctalia-dev/noctalia-shell)
[![Editor](https://img.shields.io/badge/Editor-Neovim-a6e3a1?logo=neovim&logoColor=white&style=for-the-badge)](https://neovim.io)
[![Theme](https://img.shields.io/badge/Theme-Catppuccin_Mocha-f5c2e7?style=for-the-badge)](https://github.com/catppuccin/catppuccin)
[![License](https://img.shields.io/badge/License-GPL--3.0-f9e2af?style=for-the-badge)](LICENSE)

<img src="https://raw.githubusercontent.com/007HSingh/wallpapers/main/wallpaper-11.png" width="90%" alt="Default wallpaper">

</div>

## ✨ Highlights

- 🧩 **Modular:** `flake-parts` + `import-tree`, with every module behind its own `enable` option
- 🪟 **Scrolling tiling:** Umbriel with blur, shadows, rounded corners and smooth animations
- 🎨 **One palette:** Catppuccin Mocha from GRUB to Spotify
- ⚡ **Live dotfiles:** Neovim, Umbriel and Noctalia configs are symlinked, so edits need no rebuild
- 🔋 **Hybrid GPU:** NVIDIA PRIME Sync by default, Offload when on the go
- 🔐 **Encrypted secrets:** `sops-nix` with `age`

## 🖥️ Desktop

| Role | Choice |
| --- | --- |
| Compositor | [Umbriel](https://docs.noctalia.dev/umbriel/) at 1920×1200, 165 Hz |
| Bar and shell | [Noctalia](https://github.com/noctalia-dev/noctalia-shell) |
| Login | Noctalia Greeter on `greetd`, synced with the desktop theme |
| Launcher and clipboard | Noctalia panels |
| File manager | [Luciole](https://docs.noctalia.dev/luciole/), also the system file chooser |
| Terminal | Kitty |
| Keyring and auth | [oo7](https://github.com/linux-credentials/oo7) Secret Service, Soteria Polkit agent |
| Audio | PipeWire + WirePlumber |

- **Glass bar** with workspaces, media, audio visualizer, weather, system stats, `bongocat` and `pomodoro`
- **Night light**, animated wallpaper transitions and a blurred lock screen
- **External monitor brightness** through `ddcutil`
- **Screenshots** by region or full screen, with `satty` annotation, plus `gpu-screen-recorder`
- **Capture blocking** for KeePassXC and GNOME Secrets windows

<details>
<summary><b>⌨️ Essential keybinds</b></summary>

| Keys | Action |
| --- | --- |
| `Super + Return` | Terminal |
| `Super + D` | Launcher |
| `Super + Shift + F` | File manager |
| `Super + Ctrl + V` | Clipboard history |
| `Super + Q` | Close window |
| `Super + H J K L` | Move focus |
| `Super + 1…9` | Switch workspace |
| `Super + Shift + 1…9` | Send column to workspace |
| `Super + O` | Overview |
| `Super + F` | Toggle maximize |
| `Super + V` | Toggle floating |
| `Print` | Screenshot region |
| `Super + Ctrl + Print` | Screenshot and annotate |
| `Super + Ctrl + L` | Lock |
| `Super + Shift + /` | Full cheatsheet |

</details>

## 🎨 Theming

- **[Stylix](https://github.com/danth/stylix) + [catppuccin/nix](https://github.com/catppuccin/nix):** GRUB, Plymouth, Kitty, Firefox, Zathura, Starship, btop and more
- **Icons and cursor:** Catppuccin Papirus folders, Mocha Mauve cursors
- **Fonts:** Maple Mono NF (mono), Inter (UI), Noto Serif, CJK and Color Emoji
- **Spotify:** [Spicetify](https://github.com/Gerg-L/spicetify-nix) with ad blocking, lyrics and custom apps

<details>
<summary><b>🖼️ Wallpaper preview (28 included)</b></summary>
<br>

| | |
| :---: | :---: |
| <img src="https://raw.githubusercontent.com/007HSingh/wallpapers/main/wallpaper-16.png" width="420" alt="Vending machine at dusk"> | <img src="https://raw.githubusercontent.com/007HSingh/wallpapers/main/wallpaper-20.png" width="420" alt="Whales in a pink sky"> |
| <img src="https://raw.githubusercontent.com/007HSingh/wallpapers/main/wallpaper-22.png" width="420" alt="Astronaut under a moon"> | <img src="https://raw.githubusercontent.com/007HSingh/wallpapers/main/wallpaper-24.png" width="420" alt="Blossom gate by the sea"> |

[Browse all wallpapers →](https://github.com/007HSingh/wallpapers)

</details>

## 📝 Neovim

Lua configuration on `lazy.nvim`, with plugins, Treesitter grammars and tooling all supplied by Nix.

| Area | Tools |
| --- | --- |
| Completion and LSP | `blink.cmp`, `nvim-lspconfig`, inlay hints, code lens |
| Languages | Nix, Lua, Python, Rust, Java, C/C++, TypeScript, Bash, Docker, YAML, TOML, XML, Markdown |
| Format and lint | `conform.nvim` (format on save), `nvim-lint` |
| Debug and test | `nvim-dap` with UI, `neotest`, `nvim-jdtls` with Lombok |
| Navigation | Telescope, Flash, nvim-tree, Aerial outline, Which-Key |
| Git | Neogit, Diffview, Gitsigns, Gitlinker |
| Extras | Dadbod database UI, Overseer tasks, sessions, undo tree, Zen mode |

## 🐚 Shell and CLI

- **Zsh** with Starship, autosuggestions, syntax highlighting and `fzf-tab`
- **Navigation and history:** `atuin`, `zoxide`, `fzf`
- **Modern replacements:** `eza`, `bat`, `ripgrep`, `fd`, `delta`
- **Nix workflow:** `nh`, `nom`, `direnv` + `nix-direnv`, `comma`, `nix-tree`, `nix-your-shell`
- **Everyday tools:** `lazygit`, `gh`, `btop`, `fastfetch`, `cava`, `tealdeer`, `pay-respects`, `typioca`

## 🧰 Development and Apps

- **IDEs:** IntelliJ IDEA, Android Studio
- **Stack:** JDK 21, `devenv`, Postman
- **Containers:** Podman with Docker-compatible CLI, `podman-compose`
- **Browser:** Firefox with vertical tabs, DuckDuckGo, uBlock Origin, Dark Reader, Stylus and telemetry disabled
- **Apps:** Discord (Vencord), Obsidian, Zathura (vim-style keys)

## ⚙️ System

- **Latest kernel**, GRUB with OS detection, quiet Plymouth boot
- **NVIDIA** open kernel modules, with an `on-the-go` specialisation for PRIME Offload
- **Hardening:** AppArmor, `nftables` firewall, webcam kernel module blacklisted
- **Upkeep:** automatic store optimisation and `nh` garbage collection
- **Binary caches** for faster builds: NixOS, nix-community and Noctalia

---

<div align="center">

Licensed under [GPL-3.0](LICENSE)

</div>
