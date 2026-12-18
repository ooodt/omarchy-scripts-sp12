#!/usr/bin/env bash
#mini warning
read -p $'This script is only for microsoft surface 12 inch pro (X1P-42-100)\nWARNING! THIS SCRIPT MAY CAUSE LOGIN TO NOT DETETCT YOUR TRACKPAD KEYBOARD!\nPLEASE DOWNLOAD THE FIXLOGIN SCRIPT AND HAVE A SPARE USB KEYBOARD. IF YOUR TRACKPAD DOES NOT WORK ON LOGIN PLUGIN YOUR USB KEYBOARD THEN LOGIN AND YOUR TRACKPAD WILL WORK FOR ONLY THAT SESSION. RUN THE FIXLOGIN SCRIPT TO MAKE IT WORK ON BOOT.\nPress enter to proceed:'

#Stops waydroid
waydroid session stop
sudo systemctl disable --now waydroid-container

#Removes Waydroid, DKMS module, and auto-load configs
sudo pacman -Rns waydroid binder_linux-dkms
sudo rm -f /etc/modules-load.d/binder_linux.conf /etc/modprobe.d/binder_linux.conf

#Deletes Waydroid's data
sudo rm -rf /var/lib/waydroid ~/.local/share/waydroid ~/.local/share/applications/waydroid*

#Removes the UFW firewall rules that was added from the install script
sudo ufw delete allow in on waydroid0 to any port 67 proto udp
sudo ufw delete allow in on waydroid0 to any port 53
sudo ufw delete route allow in on waydroid0
sudo ufw delete route allow out on waydroid0
