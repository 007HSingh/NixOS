# NixOS Configuration

A modular NixOS configuration built with **flake-parts**, featuring the **Umbriel** scrolling Wayland compositor, the **Noctalia** shell & greeter, the **Luciole** file manager, and a declarative **Catppuccin Mocha** theme.

<div align="center">

[![NixOS Version](https://img.shields.io/badge/NixOS-unstable-blue?logo=nixos&logoColor=white&style=for-the-badge)](https://nixos.org)
[![Compositor](https://img.shields.io/badge/WM-Umbriel-cba6f7?style=for-the-badge)](https://docs.noctalia.dev/umbriel/)
[![Theme](https://img.shields.io/badge/Theme-Catppuccin_Mocha-f5c2e7?style=for-the-badge)](https://github.com/catppuccin/catppuccin)
[![License](https://img.shields.io/badge/License-GPL--3.0-green?style=for-the-badge)](LICENSE)

</div>

---

## ✨ Features

### 🖥️ Desktop Environment

- **Window Manager:** [Umbriel](https://docs.noctalia.dev/umbriel/) — Scrolling Wayland compositor (`inputs.umbriel`, enabled via `programs.umbriel.enable`) with blur, shadows, animations, and per-window/layer rules configured in `dotfiles/umbriel/config.toml`.
- **Shell & Status Bar:** [Noctalia](https://github.com/noctalia-dev/noctalia-shell) — Wayland shell (`modules/home/noctalia.nix`, `dotfiles/noctalia/config.toml`) with a top bar, notifications, wallpaper manager, nightlight, weather, audio visualizer, `bongocat` & `pomodoro` plugins, and theme template generation for Umbriel and Luciole.
- **File Manager:** [Luciole](https://docs.noctalia.dev/luciole/) — Noctalia's file manager (`inputs.luciole`, `programs.luciole.enable`), wired as the XDG `FileChooser` portal (`modules/system/desktop.nix`) and default directory handler (`modules/home/zathura.nix`).
- **Login Manager:** [Noctalia Greeter](https://docs.noctalia.dev/greeter/) — `greetd`-based login screen (`modules/system/desktop.nix`) with Stylix cursor theming and passwordless wallpaper/palette sync for `harsh`.
- **Launcher & Clipboard:** [wofi](https://sr.ht/~scoopta/wofi/) (`modules/home/wofi.nix`) styled with Catppuccin glassmorphism CSS (`Mod+D`), paired with `cliphist` + `wl-clipboard` systemd user services (`modules/home/clipboard.nix`) for text and image history (`Mod+Ctrl+V`).
- **Keyring & Security:** [oo7](https://github.com/linux-credentials/oo7) — Rust Secret Service implementation (`services.oo7.enable`, `org.freedesktop.impl.portal.Secret`, and `greetd` PAM unlock), alongside AppArmor, Polkit (`polkit-gnome`), and `doas` (sudo is disabled).

### 🎨 Theming & Aesthetics

- **Foundation:** [Stylix](https://github.com/danth/stylix) + [catppuccin/nix](https://github.com/catppuccin/catppuccin) — System-wide **Catppuccin Mocha** base16 palette, `catppuccin-papirus-folders` icons, `catppuccin-mocha-mauve-cursors` (size 24), and window opacity defaults, with `catppuccin/nix` theming GRUB, Plymouth, Firefox, Delta, Starship, Cava, Kitty, Bat, Lazygit, fzf, eza, btop, and Zathura.
- **Noctalia Templates:** Noctalia's built-in `Catppuccin` theme generates color templates for Umbriel and Luciole.
- **Fonts:** [Maple Mono NF](https://github.com/subframe7k/maple-font) (system monospace, `wofi`, `zathura`), [Inter](https://github.com/rsms/inter) (UI sans-serif & Noctalia), and [JetBrainsMono Nerd Font](https://www.nerdfonts.com/) (`kitty`), alongside Noto Serif, Noto CJK, Noto Color Emoji, Comfortaa, Font Awesome, and Material Design Icons (`modules/system/fonts.nix`).
- **Music:** [Spicetify](https://github.com/Gerg-L/spicetify-nix) — Declarative Spotify theming (`catppuccin` / `mocha`) with extensions, custom apps, and snippets (`modules/home/media.nix`).

### 🛠️ Shell, Development & Tools

- **Shell & Terminal:** `zsh` with `starship`, `atuin`, `zoxide`, `fzf` (`fzf-tab`), `direnv` (`nix-direnv`), `eza`, `bat`, `ripgrep`, `fd`, `lazygit`, `gh`, `tealdeer`, `pay-respects`, `nix-your-shell`, and [Kitty](https://sw.kovidgoyal.net/kitty/) (`modules/home/shell.nix`).
- **Editor:** [Neovim](https://neovim.io/) — Modular Lua configuration (`dotfiles/neovim/`) with Catppuccin Mocha, `hlchunk.nvim`, `blink.cmp`, `nvim-lspconfig`, `conform.nvim`, `nvim-lint`, `nvim-dap` + `neotest`, `nvim-jdtls`, `neogit`, `telescope`, and `snacks.nvim`. Plugins (`linkFarm` at `$NVIM_NIX_PLUGINS` loaded via `lazy.nvim` dev mode), Treesitter grammars (`symlinkJoin`), and LSP/formatter/linter binaries are managed declaratively by Nix (`modules/home/neovim.nix`).
- **Containers & Dev Tools:** Podman (`dockerCompat` + per-user `DOCKER_HOST` socket), `podman-compose`, `devenv`, `cachix`, `nix-index-database` (`comma`), `nix-output-monitor`, `jdk21`, IntelliJ IDEA, Android Studio, and Postman.
- **Browser & Media:** Privacy-hardened **Firefox** (`modules/home/browser.nix`) with vertical tabs, Catppuccin Mocha Mauve theme, and NUR extensions (`ublock-origin`, `darkreader`, `stylus`); **Zathura** (`modules/home/zathura.nix`); **btop** & **fastfetch** (`modules/home/utilities.nix`); `grim`/`slurp`/`swappy`/`satty` screenshots; `gpu-screen-recorder`; `wluma` adaptive brightness; and **Discord** (with Vencord).
- **Hybrid GPU:** Intel + NVIDIA PRIME Sync by default, with an `on-the-go` NixOS specialisation for PRIME Offload and fine-grained power management (`modules/system/nvidia.nix`, `hosts/predator/hardware.nix`).
- **Secrets:** [sops-nix](https://github.com/Mic92/sops-nix) with `age` (`secrets/user.yaml`, `.sops.yaml`), supplying secrets such as `git_email` to `programs.git`.

---

## 🏗️ Architecture

This repository uses `flake-parts` to structure NixOS and Home Manager configurations cleanly. All modules under `modules/` are **automatically discovered** via [`import-tree`](https://github.com/vic/import-tree) — no manual import lists are needed.

```text
nixos-config/
├── flake.nix                  # Entrypoint & flake inputs
├── .sops.yaml                 # SOPS age key & secret creation rules
├── nix/                       # Flake wiring & profiles
│   ├── lib.nix                # mkHost builder (NixOS, Home Manager, Stylix, Catppuccin, sops-nix)
│   ├── nixos.nix              # Host registration (lib.mkHost)
│   ├── modules.nix            # Module discovery via import-tree & profile exports
│   └── profiles/
│       ├── predator.nix       # Enables modules.system.* for the predator host
│       └── harsh.nix          # Enables modules.home.* for the harsh user
├── hosts/                     # Per-machine configurations
│   └── predator/
│       ├── default.nix        # Hostname, stateVersion & profile import
│       └── hardware.nix       # Filesystems, kernel modules & NVIDIA PRIME bus IDs
├── modules/                   # Reusable NixOS & Home Manager modules (auto-discovered)
│   ├── system/
│   │   ├── boot.nix           # GRUB (OS prober), Plymouth, linuxPackages_latest, sysctl & uvcvideo blacklist
│   │   ├── desktop.nix        # Noctalia Greeter (greetd), PipeWire, XDG portals & Wayland session vars
│   │   ├── fonts.nix          # System font packages & fontconfig
│   │   ├── hardware.nix       # Graphics & Bluetooth enablement
│   │   ├── networking.nix     # NetworkManager, nftables firewall & systemd-resolved
│   │   ├── nix.nix            # Nix daemon settings, flakes, substituters, NUR overlay & allowUnfree
│   │   ├── nvidia.nix         # Open NVIDIA drivers, modesetting & on-the-go PRIME offload specialisation
│   │   ├── packages.nix       # System-wide packages (IDEs, dev tools, screenshot/Wayland utils, ddcutil)
│   │   ├── programs.nix       # Umbriel, Luciole, nh, nix-ld, gpu-screen-recorder, zsh & dconf
│   │   ├── security.nix       # Polkit + polkit-gnome, rtkit, AppArmor, PAM (oo7 + limits), doas
│   │   ├── services.nix       # Timezone/locale, oo7 keyring, blueman, power-profiles, gvfs, oomd & Podman
│   │   ├── stylix.nix         # Catppuccin Mocha (Stylix + catppuccin GRUB/Plymouth, icons, cursor, opacity)
│   │   └── users.nix          # User account definitions (harsh)
│   └── home/
│       ├── browser.nix        # Firefox (Catppuccin Mocha Mauve, vertical tabs, NUR extensions)
│       ├── clipboard.nix      # cliphist systemd user services (text & image)
│       ├── git.nix            # Git identity (SOPS email), aliases & Catppuccin delta
│       ├── media.nix          # Spicetify declarative Spotify theming
│       ├── neovim.nix         # Neovim wrapper, Nix-managed plugins, Treesitter grammars & LSP/lint tools
│       ├── noctalia.nix       # Noctalia shell module & symlinked config.toml
│       ├── packages.nix       # User packages (wluma, comma, jdk21, Discord w/ Vencord, CLI tools) & env vars
│       ├── shell.nix          # Zsh, Kitty, Starship, Atuin, Zoxide, fzf, direnv, eza, bat, lazygit, cava & gh
│       ├── utilities.nix      # btop & fastfetch configurations
│       ├── wofi.nix           # Wofi launcher with Catppuccin glassmorphism CSS
│       ├── xdg.nix            # XDG user directories & out-of-store config symlinks
│       └── zathura.nix        # Zathura document viewer & XDG MIME defaults (incl. Luciole for directories)
├── users/
│   └── harsh.nix              # User identity, SOPS/age config, stateVersion & profile-harsh import
├── dotfiles/                  # Raw configs symlinked into ~/.config/
│   ├── neovim/                # Modular Lua config (init.lua, lua/, .luacheckrc)
│   ├── noctalia/              # Noctalia shell config.toml
│   ├── umbriel/               # Umbriel config.toml & Noctalia-generated noctalia.toml
│   └── wallpapers/            # Wallpaper collection
└── secrets/
    └── user.yaml              # Encrypted secrets via SOPS + age
```

---

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/007HSingh/NixOS.git ~/nixos-config
cd ~/nixos-config
```

Note: Ensure your `age` private key is placed at `~/.config/sops/age/keys.txt` (configured in `users/harsh.nix`) so `sops-nix` can decrypt `secrets/user.yaml`.

### 2. Build and Switch

To apply the configuration to the **predator** host:

```bash
doas nixos-rebuild switch --flake .#predator
```

Changes to the display manager (`greetd` / Noctalia Greeter) or keyring (`oo7`) should be applied at boot instead (`doas nixos-rebuild boot --flake .#predator`, then reboot).

To use the battery-saving NVIDIA PRIME Offload profile, select the `on-the-go` specialisation in GRUB or switch into it directly:

```bash
doas nixos-rebuild switch --flake .#predator --specialisation on-the-go
```

### 3. First Login

1. Log in through the **Noctalia Greeter** and choose the **Umbriel** session.
2. `auto_sync = true` is already enabled in `dotfiles/noctalia/config.toml` alongside `passwordlessSyncUsers = [ "harsh" ]` in `modules/system/desktop.nix`. If needed on initial setup, open Noctalia's **Settings → Security → Noctalia Greeter** and press **Sync Now** so the login screen picks up your wallpaper and Catppuccin palette.

### 4. Daily Commands

The shell and system configuration include aliases for common maintenance tasks:

- `update` — Runs `nh os switch` using `NH_FLAKE` (`~/nixos-config`) to rebuild and switch both NixOS and Home Manager.
- `generations` — Runs `doas nix-env --list-generations --profile /nix/var/nix/profiles/system`.
- `nom-build`, `nom-shell`, `nom-develop`, `nom-run` — `nix-output-monitor` (`nom`) wrappers.

`nh` automatic garbage collection is enabled (`--keep-since 4d --keep 1`) in `modules/system/programs.nix`.

---

## 🛠️ Extending the Config

### Adding a New Machine

1. Create `hosts/<name>/default.nix` and `hosts/<name>/hardware.nix`.
2. Create `nix/profiles/<name>.nix` enabling the desired system modules via `modules.system.<module>.enable = true;` and export it in `nix/modules.nix` (as `flake.nixosModules.profile-<name>`).
3. Register the host in `nix/nixos.nix` using `lib.mkHost`.

### Adding a System Module

1. Create `modules/system/<name>.nix` following the existing pattern:
   - Declare `options.modules.system.<name>.enable = lib.mkEnableOption "…";`
   - Guard everything with `config = lib.mkIf cfg.enable { … };`
2. **No import needed** — `import-tree` discovers it automatically via `nix/modules.nix`.
3. Enable it in `nix/profiles/predator.nix`.

### Adding a Home Module

1. Create `modules/home/<name>.nix` following the same pattern:
   - Declare `options.modules.home.<name>.enable = lib.mkEnableOption "…";`
   - Guard everything with `config = lib.mkIf cfg.enable { … };`
2. **No import needed** — `import-tree` discovers it automatically via `nix/modules.nix`.
3. Enable it in `nix/profiles/harsh.nix` (or the relevant user profile).

### Editing Dotfiles

- Out-of-store symlinks keep `dotfiles/` editable without rebuilding Home Manager:
  - `modules/home/xdg.nix` recursively symlinks `dotfiles/wallpapers`, `dotfiles/neovim`, and `dotfiles/umbriel` into `~/.config/`.
  - `modules/home/noctalia.nix` symlinks `dotfiles/noctalia/config.toml` to `~/.config/noctalia/config.toml`.
- **Umbriel** reloads `config.toml` on save and retains the previous working configuration if a change is invalid; validate syntax manually with `umbriel config validate`. Noctalia's built-in `Catppuccin` theme generates `noctalia.toml` (`~/.config/umbriel/noctalia.toml`, linked to `dotfiles/umbriel/noctalia.toml`), which `dotfiles/umbriel/config.toml` includes via `[include.optional]`.
- **Neovim** Lua changes under `dotfiles/neovim/` apply on editor restart without rebuilding, while adding or updating Neovim plugins, Treesitter grammars, or LSP/formatter packages is done in `modules/home/neovim.nix` and requires a rebuild.

---

## 📝 License

This project is licensed under the **GNU General Public License v3.0**.
