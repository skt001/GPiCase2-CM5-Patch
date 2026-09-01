#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
#Step 1) Check if root--------------------------------------
if [[ $EUID -ne 0 ]]; then
   echo "Please execute script as root." 
   exit 1
fi
#-----------------------------------------------------------


#Step 2) Install gpiozero-----------------------------------
apt-get update
apt-get install -y python3-gpiozero
#-----------------------------------------------------------


#Step 3) Copy scripts to target locations-------------------
mkdir -p /opt/RetroFlag
cp "$SCRIPT_DIR/retropie_safe_shutdown_gpi2.py" /opt/RetroFlag/SafeShutdown.py
chmod 755 /opt/RetroFlag/SafeShutdown.py
cp "$SCRIPT_DIR/gpi-safeshutdown.service" /etc/systemd/system/
#-----------------------------------------------------------

sleep 2s
#Step 4) Enable systemd service------------------------------
systemctl daemon-reload
systemctl enable gpi-safeshutdown.service
echo "Systemd service installed and enabled."
#-----------------------------------------------------------

#Step 5) Reboot to apply changes----------------------------
echo "RetroFlag Pi Case installation done. Will now reboot after 3 seconds."
sleep 3s
reboot
#-----------------------------------------------------------

