
# Arch Linux Dotfiles

Personal configuration backup for my Arch Linux desktop.

## Desktop environment

- Window manager: MangoWM
- Shell: Zsh
- Prompt: Powerlevel10k
- Terminal: Kitty
- Launcher: Fuzzel
- Notifications: Mako
- Status bar: Waybar
- Editor: Neovim (LazyVim)
- Theme: Catppuccin Mocha
- Fonts: JetBrainsMono Nerd Font and Tiny5 Mono

## Included configurations

- `.config/fastfetch`
- `.config/fsh`
- `.config/fuzzel`
- `.config/gtk-3.0`
- `.config/gtk-4.0`
- `.config/hypr`
- `.config/kitty`
- `.config/mako`
- `.config/mango`
- `.config/nvim-lazyvim`
- `.config/waybar`
- `.config/zsh`
- `.zshrc`
- `.p10k.zsh`

## Important notes

Some configurations contain machine-specific paths.

Before restoring on another machine, review:
- Wallpaper paths in Hyprlock and Fastfetch.
- Absolute paths in MangoWM keybindings.
- Hyprgallery and screenshot script locations.
- GTK 4 theme symlinks.

The GTK 4 symlinks expect the Catppuccin Mocha Blue Standard theme
to be installed under `/usr/share/themes/`.

## Restore

Back up existing configurations before copying these files.

Review machine-specific paths and install required packages first.
