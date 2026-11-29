#!/usr/bin/env bash
set -euo pipefail

DIR="$HOME/Pictures/Screenshots"
mkdir -p "$DIR"

GEOMETRY="$(slurp)"
[[ -n "$GEOMETRY" ]] || exit 0

grim -g "$GEOMETRY" -t ppm - |
    satty --filename - \
          --fullscreen \
          --copy-command wl-copy \
          --output-filename "$DIR/annotated-%Y-%m-%d_%H-%M-%S.png"
