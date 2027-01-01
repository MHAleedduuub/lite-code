#!/bin/sh
set -e
URL=https://mhaleedduuub.github.io/lite-code

if command -v pacman >/dev/null 2>&1; then
    TMP=$(mktemp -d)
    curl -fsSL "$URL/lite-code-any.pkg.tar.zst" -o "$TMP/lite-code-any.pkg.tar.zst"
    sudo pacman -U --noconfirm "$TMP/lite-code-any.pkg.tar.zst"
    rm -rf "$TMP"
elif command -v apt-get >/dev/null 2>&1; then
    sudo mkdir -p /etc/apt/keyrings
    curl -fsSL "$URL/key.asc" | sudo tee /etc/apt/keyrings/lite-code.asc >/dev/null
    echo "deb [signed-by=/etc/apt/keyrings/lite-code.asc] $URL/ ./" | sudo tee /etc/apt/sources.list.d/lite-code.list >/dev/null
    sudo apt-get update
    sudo apt-get install -y lite-code
else
    echo "Unsupported distribution: Debian based or Arch is required" >&2
    exit 1
fi
