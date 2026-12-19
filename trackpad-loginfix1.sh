#!/usr/bin/env bash
read -p $'This script is only for microsoft surface 12 inch pro (X1P-42-100)\nThis fixes the trackpad not working on login\nIf this script does not fix this issue please use the other script\nPress enter to proceed:'

sudo sed -i 's/^MODULES=.*/MODULES=(surface_aggregator surface_aggregator_registry surface_aggregator_hub surface_aggregator_tabletsw surface_hid_core surface_hid hid_multitouch i2c_hid_of i2c_hid_acpi_prp0001)/' /etc/mkinitcpio.conf
sudo limine-mkinitcpio
