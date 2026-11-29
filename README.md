# Arch Linux Dotfiles

My personal Arch Linux desktop configuration, built around **MangoWM**, **Catppuccin Mocha**, and a lightweight collection of applications.

This repository is shared as a starting point for anyone who wants to explore or reuse a similar desktop setup.

> **Important:** These are personal configurations, not a one-click installer. Review the files and adjust machine-specific paths before applying them.

## Desktop setup

- **Operating system:** Arch Linux
- **Window manager:** MangoWM
- **Shell:** Zsh
- **Prompt:** Powerlevel10k
- **Terminal:** Kitty
- **Application launcher:** Fuzzel
- **Notifications:** Mako
- **Status bar:** Waybar
- **Editor:** Neovim with LazyVim
- **Lock screen:** Hyprlock
- **Theme:** Catppuccin Mocha
- **Fonts:** JetBrainsMono Nerd Font and Tiny5 Mono

## What's included?

| Directory / file | Purpose |
|---|---|
| `.config/mango` | MangoWM configuration and scripts |
| `.config/waybar` | Status bar configuration |
| `.config/fuzzel` | Application launcher |
| `.config/mako` | Notification styling |
| `.config/kitty` | Terminal configuration |
| `.config/fastfetch` | System information display |
| `.config/hypr` | Hyprlock configuration |
| `.config/nvim-lazyvim` | LazyVim configuration |
| `.config/zsh` | Zsh plugins and themes |
| `.config/fsh` | Fast Syntax Highlighting theme |
| `.config/gtk-3.0` | GTK 3 settings |
| `.config/gtk-4.0` | GTK 4 settings |
| `.zshrc` | Zsh configuration |
| `.p10k.zsh` | Powerlevel10k prompt configuration |

## Preview

Desktop screenshots will be added here.

## Requirements

This configuration is intended for Arch Linux. Before restoring it, install the applications, fonts, and themes you want to use.

Some configurations depend on:

- MangoWM and its supporting Wayland utilities
- Zsh and Powerlevel10k
- Kitty, Fuzzel, Mako, and Waybar
- Neovim and LazyVim
- Catppuccin Mocha GTK theme
- JetBrainsMono Nerd Font and Tiny5 Mono

You may need additional utilities depending on which scripts and keybindings you use.

## Installation

Clone the repository:

```bash
git clone https://github.com/barunaagump/arch-dotfiles.git
cd arch-dotfiles
```

**Back up your existing configurations first.** The following commands copy repository files into your home directory and may overwrite files with matching names.

Restore the configuration directory:

```bash
mkdir -p ~/.config
cp -a .config/. ~/.config/
```

Restore the shell configuration:

```bash
cp .zshrc ~/.zshrc
cp .p10k.zsh ~/.p10k.zsh
```

Restart your shell or log out and back in after restoring the configurations.

## Important notes

Some files contain machine-specific paths, including wallpaper locations, script paths, and references to the original home directory.

Before using this setup on another machine:

1. Review absolute paths in MangoWM and Hyprlock configurations.
2. Update wallpaper paths in Fastfetch and Hyprlock.
3. Check that required scripts and utilities are installed.
4. Check GTK 4 theme symlinks. They expect the Catppuccin Mocha Blue Standard theme under `/usr/share/themes/`.
5. Review keybindings and adjust them to your preferences.

## License and reuse

Feel free to explore and adapt these configurations for your own Linux desktop. Check the licenses of bundled third-party plugins and themes before redistributing those projects.
