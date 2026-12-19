#!/usr/bin/env bash
set -euo pipefail

echo "Detecting active Surface Pro 12-inch Type Cover kernel modules..."
SURF_MODS=$(lsmod | awk '/^surface_|^qcom_geni_serial/ {print $1}' | tr '\n' ' ')

if [[ -z "$SURF_MODS" ]]; then
  echo "ERROR: No Surface keyboard modules found in lsmod. Make sure the Type Cover is attached and working on the desktop first."
  exit 1
fi

echo "Adding modules to /etc/mkinitcpio.conf.d/99-surface-keyboard.conf:"
echo "    $SURF_MODS"
sudo mkdir -p /etc/mkinitcpio.conf.d
echo "MODULES=(${SURF_MODS})" | sudo tee /etc/mkinitcpio.conf.d/99-surface-keyboard.conf >/dev/null

echo "Rebuilding Omarchy Unified Kernel Image (initramfs)..."
sudo pacman -S --noconfirm linux-omarchy

echo "Done! trackpad should work on login. Reboot now"
