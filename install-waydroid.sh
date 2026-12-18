#!/usr/bin/env bash
set -e
#mini warning
read -p $'This script is only for microsoft surface 12 inch pro (X1P-42-100)\nWARNING! THIS SCRIPT MAY CAUSE LOGIN TO NOT DETETCT YOUR TRACKPAD KEYBOARD!\nPLEASE DOWNLOAD THE FIXLOGIN SCRIPT AND HAVE A SPARE USB KEYBOARD. IF YOUR TRACKPAD DOES NOT WORK ON LOGIN PLUGIN YOUR USB KEYBOARD THEN LOGIN AND YOUR TRACKPAD WILL WORK FOR ONLY THAT SESSION. RUN THE FIXLOGIN SCRIPT TO MAKE IT WORK ON BOOT.\nPress enter to proceed:'

echo "Installing Waydroid and other dependencies..."
sudo pacman -S --needed --noconfirm waydroid dkms base-devel git

echo "Building and installing binder_linux-dkms..."
if command -v yay >/dev/null 2>&1; then
    yay -S --needed --noconfirm binder_linux-dkms
elif command -v paru >/dev/null 2>&1; then
    paru -S --needed --noconfirm binder_linux-dkms
else
    TMP_DIR=$(mktemp -d)
    AUR_BASE="https://archlinux.org"
    git clone "${AUR_BASE}/binder_linux-dkms.git" "$TMP_DIR/binder_linux-dkms"
    (cd "$TMP_DIR/binder_linux-dkms" && makepkg -si --noconfirm)
    rm -rf "$TMP_DIR"
fi

echo "Loading binder_linux kernel module and setting auto-load..."
sudo modprobe binder_linux devices=binder,hwbinder,vndbinder
echo "binder_linux" | sudo tee /etc/modules-load.d/binder_linux.conf >/dev/null
echo "options binder_linux devices=binder,hwbinder,vndbinder" | sudo tee /etc/modprobe.d/binder_linux.conf >/dev/null

echo "Setting UFW firewall rules for waydroid to have internet..."
if systemctl is-active --quiet ufw; then
    sudo ufw allow in on waydroid0 to any port 67 proto udp
    sudo ufw allow in on waydroid0 to any port 53
    sudo ufw route allow in on waydroid0
    sudo ufw route allow out on waydroid0
fi

echo "Downloading Waydroid Vanilla image arm64..."
sudo waydroid init -s VANILLA -f

echo "Starting waydroid-container..."
sudo systemctl enable --now waydroid-container

echo "Done! Launch Waydroid with: waydroid show-full-ui"
done
