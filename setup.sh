#!/usr/bin/env bash

set -e

echo "🔧 Installing system dependencies..."
sudo apt update
sudo apt install -y \
  git curl ripgrep fd-find unzip build-essential \
  neovim

echo "📁 Setting up Neovim config..."
rm -rf ~/.config/nvim
git clone https://github.com/Hamidspirit/myNeovimSetup ~/.config/nvim

echo "🔠 Checking for Nerd Font..."
if ! fc-list | grep -qi "nerd"; then
  echo "⚠️  Nerd Font not found."
  echo "Download one from: https://www.nerdfonts.com/font-downloads"
else
  echo "✔ Nerd Font detected."
fi

echo "🚀 Launching Neovim (Lazy will install plugins)..."
nvim --headless "+Lazy! sync" +qa

echo "✨ Setup complete! Start Neovim normally with 'nvim'"
