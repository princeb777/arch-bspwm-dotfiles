#!/usr/bin/env bash
set -e

echo "==> Updating system..."
sudo pacman -Syu 

echo "==> Installing official repo packages..."
sudo pacman -S \
    bspwm \
    sxhkd \
    alacritty \
    picom \
    feh \
    fastfetch \
    thunar \
    rofi \
    brightnessctl \
    pipewire \
    wireplumber \
    python-pywal \
    github-cli \
    telegram-desktop 

echo "==> Installing AUR helper (paru) if missing..."
if ! command -v paru &>/dev/null; then
    sudo pacman -S --needed  base-devel git
    git clone https://aur.archlinux.org/paru.git /tmp/paru
    cd /tmp/paru
    makepkg -si 
fi

echo "==> Installing AUR packages..."
paru -S  \
    google-chrome \
    spotify \
    bluetuith \
    normcap \
    jetbrains-toolbox \
    lemurs

echo "==> Creating config directories..."
mkdir -p ~/.config/{bspwm,sxhkd,alacritty,picom,fastfetch,wal}
mkdir -p ~/.config/bspwm/scripts
mkdir -p ~/Pictures/wallpapers

echo "==> Copying config files..."
cp -r bspwm/* ~/.config/bspwm/
cp -r sxhkd/* ~/.config/sxhkd/
cp -r alacritty/* ~/.config/alacritty/
cp -r picom/* ~/.config/picom/
cp -r fastfetch/* ~/.config/fastfetch/
cp -r wal/* ~/.config/wal/
cp -r Pictures/wallpapers/* ~/Pictures/wallpapers/

echo "==> Copying shell files..."
cp .bashrc ~/
cp .xinitrc ~/

echo "==> Installing lemurs WM config..."
sudo mkdir -p /etc/lemurs
sudo cp -r lemurs/* /etc/lemurs/

echo "==> Making scripts executable..."
chmod +x ~/.config/bspwm/bspwmrc
chmod +x ~/.config/bspwm/scripts/*.sh

echo "==> Done!"
echo "Run startx or enable lemurs to start bspwm."