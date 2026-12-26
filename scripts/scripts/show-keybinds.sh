#!/usr/bin/env bash

set -euo pipefail

config_file="${XDG_CONFIG_HOME:-$HOME/.config}/hypr/hyprland.conf"

if [[ ! -f "$config_file" ]]; then
    echo "Hyprland config not found: $config_file" >&2
    exit 1
fi

keybinds="$(awk '
    {
        line = $0
        sub(/^[ \t]*bind[a-z]*[ \t]*=[ \t]*/, "", line)
        first = index(line, ",")
        if (!first) next
        mods = substr(line, 1, first - 1)
        rest = substr(line, first + 1)
        second = index(rest, ",")
        if (!second) next
        key = substr(rest, 1, second - 1)
        action = substr(rest, second + 1)
        gsub(/^[ \t]+|[ \t]+$/, "", mods)
        gsub(/^[ \t]+|[ \t]+$/, "", key)
        gsub(/^[ \t]+|[ \t]+$/, "", action)
        sub(/^exec,[ \t]*/, "", action)
        if (mods == "") {
            printf "%s → %s\n", key, action
        } else {
            printf "%s + %s → %s\n", mods, key, action
        }
    }
' "$config_file")"

if [[ -z "$keybinds" ]]; then
    echo "No keybinds found in $config_file" >&2
    exit 1
fi

rofi -dmenu -i -p "Keybinds" \
    -theme-str 'window {width: 50%;} listview {columns: 1;}' <<< "$keybinds"
