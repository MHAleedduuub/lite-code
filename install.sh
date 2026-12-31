#!/bin/sh
set -e
URL=https://MHAleedduuub.github.io/lite-code
sudo mkdir -p /etc/apt/keyrings
curl -fsSL "$URL/key.asc" | sudo tee /etc/apt/keyrings/lite-code.asc >/dev/null
echo "deb [signed-by=/etc/apt/keyrings/lite-code.asc] $URL/ ./" | sudo tee /etc/apt/sources.list.d/lite-code.list >/dev/null
sudo apt update
sudo apt install -y lite-code
