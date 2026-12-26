#!/usr/bin/env bash

set -euo pipefail

wallpaper="${1:-$HOME/Pictures/wallpapers/wallpaper}"

if [[ ! -f "$wallpaper" ]]; then
    echo "Wallpaper not found: $wallpaper" >&2
    exit 1
fi

mkdir -p \
    "$HOME/.cache/wallust" \
    "$HOME/.config/waybar" \
    "$HOME/.config/rofi" \
    "$HOME/.config/swaync" \
    "$HOME/.config/micro/colorschemes" \
    "$HOME/.config/btop/themes" \
    "$HOME/.config/cava"

wallust run --skip-sequences --quiet "$wallpaper"

# Reload applications that can pick up the generated colors live.
if command -v hyprctl > /dev/null 2>&1 && hyprctl version > /dev/null 2>&1; then
    hyprctl reload > /dev/null 2>&1 || true
fi

if command -v pkill > /dev/null 2>&1; then
    pkill -USR2 -x waybar 2> /dev/null || true
    pkill -USR1 -x kitty 2> /dev/null || true
fi

if command -v swaync-client > /dev/null 2>&1; then
    timeout 2 swaync-client --reload-css > /dev/null 2>&1 || true
    timeout 2 swaync-client --reload-config > /dev/null 2>&1 || true
fi

if command -v tmux > /dev/null 2>&1; then
    tmux source-file "$HOME/.config/tmux/tmux.conf" > /dev/null 2>&1 || true
fi
