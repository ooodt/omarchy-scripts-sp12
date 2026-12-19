#!/usr/bin/env bash
set -euo pipefail

read -p $'This script is only for microsoft surface 12 inch pro (X1P-42-100) to fix wifi. \nmake sure you are connected to the internet via ethernet\n Press enter to proceed:'

mkdir -p ~/bd && cd ~/bd
cp /lib/firmware/ath12k/WCN7850/hw2.0/board-2.bin .
curl -fsSLO https://raw.githubusercontent.com/qca/qca-swiss-army-knife/refs/heads/master/tools/scripts/ath12k/ath12k-bdencoder
python3 ath12k-bdencoder --extract board-2.bin


cd ~/bd
sudo cp "bus=pci,vendor=17cb,device=1107,subsystem-vendor=17cb,subsystem-device=3378,qmi-chip-id=2,qmi-board-id=255.bin" /lib/firmware/ath12k/WCN7850/hw2.0/board.bin
ls -l /lib/firmware/ath12k/WCN7850/hw2.0/board.bin

echo "Done. Reboot for wifi!"
