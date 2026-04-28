#!/usr/bin/env bash

set -e

echo "==> Updating system..."
sudo pacman -Syu --noconfirm

echo "==> Installing base packages..."
sudo pacman -S --needed --noconfirm \
    git \
    base-devel \
    dolphin \
    partitionmanager \
    mpv \
    gwenview \
    ark \
    jdk-openjdk \
    

# -----------------------------
# Install yay (AUR helper)
# -----------------------------
if ! command -v yay &> /dev/null; then
    echo "==> Installing yay..."
    git clone https://aur.archlinux.org/yay.git
    cd yay
    makepkg -si --noconfirm
    cd ..
    rm -rf yay
else
    echo "==> yay already installed"
fi

# -----------------------------
# Install Google Chrome (AUR)
# -----------------------------
echo "==> Installing Google Chrome..."
yay -S --noconfirm google-chrome

# -----------------------------
# Install nvm (Node Version Manager)
# -----------------------------
if [ ! -d "$HOME/.nvm" ]; then
    echo "==> Installing nvm..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
else
    echo "==> nvm already installed"
fi

# Load nvm into current shell
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

echo "==> Installing latest Node.js via nvm..."
nvm install node
nvm use node

echo "==> Done!"
