# 🐧 Personal Linux Configurations & Dotfiles

> A curated collection of configuration files, scripts, and system settings for my Linux setups.

## 📋 Overview
This repository contains my personal system configurations across multiple distributions (**Arch**, **NixOS**, **Gentoo**). It includes Window Managers, Terminals, Shell configurations, and system-level utilities.

**⚠️ Note:** Files exceeding 300 lines are generally considered excessive for single-user setups. Please review large configs before copying.

---

## 🗂️ Directory Structure

### 🌍 Distributions
*   **`arch/`**: Pacman and Paru configuration files.
*   **`gentoo/`**: Make.conf, package masks, and eselect settings.
*   **`nixos/`**: NixOS hardware and system configurations.

### 🖥️ Window Managers & Desktop
*   **`hyprland.conf`**: Hyprland Wayland compositor.
*   **`niri`**: Niri Wayland compositor (`.kdl` config).
*   **`sway/`**: Sway configurations (Laptop & Desktop variants).
*   **`wayfire.ini`**: Wayfire compositor settings.
*   **`desktop/`**:
    *   `fastfetch`: System info display config.
    *   `lock.sh`: Custom lock screen script.
    *   `gnome_no_windowskeys.sh`: GNOME keybindings fix.
    *   `waybar_*`: Waybar configurations for various WMs.

### 💻 Terminals & Shell
*   **Terminals**:
    *   `kitty.conf`
    *   `alacritty.yml`
    *   `foot.ini`
    *   `rio` (Rift config)
*   **Shell**:
    *   `fish` Keybindings (`fzf_key_bindings.fish`, `fish_user_key_bindings.fish`)
    *   `tmux.conf`
    *   `init.vim` & `plug.vim` (Vim/Neovim setup)

### 🔧 Utilities & Scripts
*   **`sp`**: Spotify control scripts.
*   **`rog_ally.sh`**: Custom utility script.
*   **`rarall`**: Archive management tool.
*   **`mpv.conf`**: Media player configuration.
*   **`retroarch.cfg`**: Emulator settings.
*   **`mangohud.conf`**: Hardware overlay config.

### 🐧 System & Kernel
*   **`Linux/`**:
    *   `fstab`: Filesystem tables.
    *   `ntfs_udev_rules.txt`: NTFS driver rules.
    *   `10-wakeup.rules` / `51-android.rules`: System rules.
    *   `autostart.sh`: Boot-time scripts.
    *   `etc_default_grub`: GRUB customizations.
*   **`rofi.rasi`**: Launcher styling.
*   **`yazi.toml`**: File manager (yazi) config.
*   **`sshfs.sh`**: Network mount helper.

---

## 🚀 Quick Navigation

| Category | File | Tool |
| :--- | :--- | :--- |
| **WM** | `hyprland.conf` | Hyprland |
| **WM** | `sway.laptop*.config` | Sway |
| **WM** | `niri` | Niri |
| **Shell** | `fish_prompt` | Fish |
| **Shell** | `tmux.conf` | tmux |
| **Term** | `alacritty.yml` | Alacritty |
| **Term** | `kitty.conf` | Kitty |
| **Term** | `foot.ini` | Foot |
| **System** | `nixos/configuration.nix` | NixOS |
| **System** | `gentoo/package.mask` | Gentoo |

---

## 📝 Usage & Disclaimers

1.  **Do Not Blindly Copy**: Many configs are tailored to specific hardware (Laptop vs Desktop). Review before applying.
2.  **Distro Specifics**:
    *   **Arch/NixOS**: Use `arch/` or `nixos/` folders.
    *   **Gentoo**: Requires `gentoo/` folder integration.
3.  **Maintenance**:
    *   Most files are self-explanatory.
    *   Scripts in `desktop/` and `Linux/` are intended for local testing.
4.  **File Size Warning**: Please check config line counts. Large configs may require manual optimization for new setups.

---
*Last Updated: [01.01.27]*
*License: [MIT / Apache / Public Domain]*
