#!/bin/bash
# Danny Phantom Terminal Rice - Installer
# Installs fastfetch with animated Danny Phantom ecto-blast

set -e

echo "Installing Danny Phantom Terminal Rice..."

# Install dependencies
sudo apt install -y fastfetch chafa

# Add PPA if fastfetch not found
if ! command -v fastfetch &>/dev/null; then
  sudo add-apt-repository -y ppa:zhangsongcui3371/fastfetch
  sudo apt update && sudo apt install -y fastfetch
fi

# Copy fastfetch config
mkdir -p ~/.config/fastfetch/frames
cp fastfetch/config.jsonc ~/.config/fastfetch/
cp fastfetch/danny_chafa.txt ~/.config/fastfetch/
cp fastfetch/ghost_portal.wav ~/.config/fastfetch/
cp fastfetch/frames/*.txt ~/.config/fastfetch/frames/

# Copy animation script
cp danny_fetch.sh ~/danny_fetch.sh
chmod +x ~/danny_fetch.sh

# Add to bashrc if not already there
if ! grep -q "danny_fetch" ~/.bashrc; then
  echo "" >> ~/.bashrc
  echo "# Danny Phantom fastfetch with ecto-blast animation" >> ~/.bashrc
  echo "bash ~/danny_fetch.sh" >> ~/.bashrc
fi

echo "Done! Open a new terminal to see Danny Phantom."
