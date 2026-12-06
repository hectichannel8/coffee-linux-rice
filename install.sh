#!/usr/bin/env bash
set -eu

if ! command -v rofi >/dev/null 2>&1 || ! command -v fastfetch >/dev/null 2>&1; then
    sudo apt-get update
    sudo apt-get install -y rofi fastfetch
fi


repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/.config/rofi/themes"
mkdir -p "$HOME/.config/fastfetch"
mkdir -p "$HOME/Pictures/Wallpapers"

cp "$repo_dir/coffee.rasi" "$HOME/.config/rofi/themes/coffee.rasi"
cp "$repo_dir/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
cp "$repo_dir/wp13196799-lofi-coffee-4k-wallpapers.png" \
   "$HOME/Pictures/Wallpapers/coffee.png"

echo "Rofi and Fastfetch configs installed."
echo "Wallpaper copied to ~/Pictures/Wallpapers/coffee.png"
