#!/usr/bin/env bash
set -euo pipefail

DIR="$HOME/Pictures/Screenshots"
mkdir -p "$DIR"

grim "$DIR/screenshot-$(date +%Y-%m-%d_%H-%M-%S).png"
