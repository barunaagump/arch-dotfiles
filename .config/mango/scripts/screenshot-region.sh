#!/usr/bin/env bash
set -euo pipefail

DIR="$HOME/Pictures/Screenshots"
mkdir -p "$DIR"

GEOMETRY="$(slurp)"
[[ -n "$GEOMETRY" ]] || exit 0

grim -g "$GEOMETRY" "$DIR/region-$(date +%Y-%m-%d_%H-%M-%S).png"
