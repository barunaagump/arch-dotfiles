#!/usr/bin/env bash
set -euo pipefail

SELECTED="${1:?No wallpaper path provided}"
SAVE_FILE="$HOME/.config/mango/current-wallpaper"

[[ -f "$SELECTED" ]] || exit 1

printf '%s\n' "$SELECTED" > "$SAVE_FILE"

pkill -x swaybg 2>/dev/null || true
swaybg -i "$SELECTED" -m fill >/dev/null 2>&1 &
