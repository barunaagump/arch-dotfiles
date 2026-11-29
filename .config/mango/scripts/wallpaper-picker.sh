#!/usr/bin/env bash

WALLPAPER_DIR="$HOME/Pictures/Wallpapers"
SAVE_FILE="$HOME/.config/mango/current-wallpaper"

if [[ "$1" == "--restore" ]]; then
    if [[ -f "$SAVE_FILE" ]]; then
        SELECTED=$(cat "$SAVE_FILE")
    else
        SELECTED="$WALLPAPER_DIR/harbor.jpg"
    fi
else
    SELECTED=$(kdialog --getopenfilename "$WALLPAPER_DIR" \
        "Images (*.jpg *.jpeg *.png *.webp)")
fi

[[ -z "$SELECTED" || ! -f "$SELECTED" ]] && exit 0

printf '%s\n' "$SELECTED" > "$SAVE_FILE"

pkill -x swaybg 2>/dev/null || true
swaybg -i "$SELECTED" -m fill >/dev/null 2>&1 &
swaybg -i "$SELECTED" -m fill &
