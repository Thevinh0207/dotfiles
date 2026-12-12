#!/bin/bash

file="$HOME/.config/hypr/keybinds.md"

sed 's/\\|/¦/g' "$file" | awk -F'|' '
/^## / { printf "━━━━  %s  ━━━━\n", substr($0, 4); intable = 0; next }
/^\|/ {
    if (!intable) { intable = 1; next }
    if ($2 ~ /^ *-+ *$/) next
    key = $2; desc = $3
    gsub(/^ +| +$/, "", key); gsub(/^ +| +$/, "", desc)
    gsub(/¦/, "|", key); gsub(/¦/, "|", desc)
    printf "      %-30s  %s\n", key, desc
    next
}
{ intable = 0 }
' | wofi --dmenu --prompt "Search keybinds" --width 1000 --height 700 --cache-file /dev/null >/dev/null
