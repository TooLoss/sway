#!/bin/sh
WALL="$(find "$HOME/.local/share/wallpapers/" -type f -iregex '.*\.\(jpg\|jpeg\|png\|webp\)' | shuf -n 1)"

wallust -C "$HOME/.config/sway/wallust/wallust.toml" run "$WALL"

pkill swaybg
swaybg -m fill -i "$WALL" &

if [ "$1" = "--reload" ]; then
    swaymsg reload
fi
