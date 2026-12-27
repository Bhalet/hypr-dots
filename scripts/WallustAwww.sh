#!/bin/bash
set -u

image_path="${1:-}"
cache_dir="$HOME/.cache/awww"
current_monitor=$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name')
[ -n "$current_monitor" ] || { echo "no focused monitor" >&2; exit 1; }

# Prefer explicit argument (avoids cache race)
wallpaper_path=""
if [[ -n "$image_path" && -f "$image_path" ]]; then
    wallpaper_path="$image_path"
else
    ver="$(ls "$cache_dir" 2>/dev/null | awk '/[0-9]/' | sort -V | tail -n 1)"
    cache_file="$cache_dir/$ver/$current_monitor"
    if [ -f "$cache_file" ]; then
        wallpaper_path=$(grep -v 'Lanczos3' "$cache_file" | head -n 1)
    fi
fi

[ -n "$wallpaper_path" ] && [ -f "$wallpaper_path" ] || {
    echo "could not resolve wallpaper path" >&2
    exit 1
}

ln -sf "$wallpaper_path" "$HOME/.config/rofi/.current_wallpaper"
mkdir -p "$HOME/.config/hypr/wallpaper_effects"
cp -f "$wallpaper_path" "$HOME/.config/hypr/wallpaper_effects/.wallpaper_current"

# Do not background: let the caller see failures
wallust run "$wallpaper_path" -s