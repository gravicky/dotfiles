#!/usr/bin/env bash
# After editing a system file in place, copy it back into the repo so git sees the change.
set -euo pipefail
cd "$(dirname "$0")/system"

cp /etc/keyd/default.conf                             etc/keyd/default.conf
cp /etc/udev/rules.d/99-battery-charge-limit.rules    etc/udev/rules.d/99-battery-charge-limit.rules
cp /usr/lib/systemd/system-sleep/battery-charge-limit usr/lib/systemd/system-sleep/battery-charge-limit

git -C .. status --short system
