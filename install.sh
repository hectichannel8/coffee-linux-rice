#!/usr/bin/env bash
set -eu

if ! command -v rofi >/dev/null 2>&1 || ! command -v polybar >/dev/null 2>&1 || ! command -v fastfetch >/dev/null 2>&1; then
    if command -v apt-get >/dev/null 2>&1; then
        sudo apt-get update
        sudo apt-get install -y rofi fastfetch polybar
    elif command -v pacman >/dev/null 2>&1; then
        sudo pacman -S --needed rofi fastfetch 
    elif command -v dnf >/dev/null 2>&1; then
        sudo dnf install -y rofi fastfetch polybar
    elif command -v zypper >/dev/null 2>&1; then
        sudo zypper install -y rofi fastfetch
    elif command -v apk >/dev/null 2>&1; then
        sudo apk add rofi fastfetch
    else
        echo "Couldn't identify a supported package manager."
        echo "Install Rofi, Fastfetch, and Polybar manually, then run this installer again."
        exit 1
    fi
fi

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/.config/rofi/themes"
mkdir -p "$HOME/.config/fastfetch"
mkdir -p "$HOME/Pictures/Wallpapers"
mkdir -p "$HOME/.config/polybar"

cp "$HOME/.config/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc.old"
cp "$repo_dir/coffee.rasi" "$HOME/.config/rofi/themes/coffee.rasi"
cp "$repo_dir/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
cp "$repo_dir/logo.txt" "$HOME/.config/fastfetch/"
cp "$repo_dir/coffee.png" "$HOME/Pictures/Wallpapers/coffee.png"
cp "$repo_dir/config.ini" "$HOME/.config/config.ini"

rofi_config="$HOME/.config/rofi/config.rasi"
theme_line='@theme "themes/coffee.rasi"'

touch "$rofi_config"
if ! grep -Fqx "$theme_line" "$rofi_config"; then
    printf '\n%s\n' "$theme_line" >> "$rofi_config"
fi

polybar

echo "Rofi and Fastfetch configs installed."
echo "Wallpaper copied to ~/Pictures/Wallpapers/coffee.png"
