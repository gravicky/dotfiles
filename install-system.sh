#!/usr/bin/env bash
# Copy the files in system/ to their real locations (they live outside $HOME, so they aren't stowed).
set -euo pipefail
cd "$(dirname "$0")/system"

sudo install -Dm644 etc/keyd/default.conf                          /etc/keyd/default.conf
sudo install -Dm644 etc/udev/rules.d/99-battery-charge-limit.rules /etc/udev/rules.d/99-battery-charge-limit.rules
sudo install -Dm755 usr/lib/systemd/system-sleep/battery-charge-limit /usr/lib/systemd/system-sleep/battery-charge-limit

if command -v keyd >/dev/null; then
  sudo systemctl enable --now keyd
  sudo keyd reload
else
  echo "keyd isn't installed yet; run setup.sh or install it, then re-run this script."
fi
sudo udevadm control --reload

echo "System files installed. Reboot once to apply the battery charge limit."
