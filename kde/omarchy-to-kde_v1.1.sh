#!/usr/bin/env bash
set -euo pipefail

#mini warning
read -p $'This script is only for microsoft surface 12 inch pro (X1P-42-100)\nPress enter to proceed:'

#makes a backup of the greetd config file
echo "making config backup"
sudo cp -n /etc/greetd/config.toml /etc/greetd/config.toml.bak

#updates omarchy before installing kde
echo "updating omarchy"
omarchy update

#builds the modules into initramfs to fix the trackpad
echo "Bundling Surface Pro 12-inch modules into initramfs (to fix trackpad not working on login)"

SURF_MODS=$(lsmod | awk '/^surface_|^qcom_geni_serial/ {print $1}' | tr '\n' ' ')

if [[ -n "$SURF_MODS" ]]; then
  echo "MODULES=(${SURF_MODS})" | sudo tee /etc/mkinitcpio.conf.d/99-surface-keyboard.conf >/dev/null
  sudo pacman -S --noconfirm linux-omarchy
fi


# installs kde and if you want all apps
echo "installing kde and apps"

while true; do
	read -r -p $'\nWhich KDE install?\n  1) minimal apps\n  2) full apps (kde-applications, large)\nChoice [1/2]: ' choice

	case "$choice" in
		1) KDE_EXTRA=(gwenview kate kde-gtk-config breeze-gtk); break ;;
		2) KDE_EXTRA=(kde-applications); break ;;
		*) echo "Please enter 1 or 2." ;;
	esac

done

KDE_BASE=(
	plasma-desktop konsole dolphin kscreen plasma-nm plasma-pa bluedevil
	powerdevil spectacle xdg-desktop-portal-kde nano glxinfo ark plasma-systemmonitor kdialog
)

sudo pacman -S --needed --noconfirm "${KDE_BASE[@]}" "${KDE_EXTRA[@]}"

sudo pacman -S --needed --noconfirm ntfsprogs konsole partitionmanager


#removes preinstalls
echo "removing preinstalls"
omarchy-remove-preinstalls

#fixes gnome apps titlebar
gsettings set org.gnome.desktop.wm.preferences button-layout ':minimize,maximize,close' || true

#edits greetd config to boot into kde
echo "editng greetd config"
sudo sed -i '/^\[initial_session\]/,/^\[/ s|^command = .*|command = "startplasma-wayland"|' /etc/greetd/config.toml

echo "everything should be done. reboot now!"
