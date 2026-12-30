#!/usr/bin/env bash
# Waybar module: show and toggle the battery charge limit (80% <-> 100%).
# Usage: charge-limit.sh          -> prints JSON for Waybar
#        charge-limit.sh toggle   -> switches between 80 and 100
# Needs the udev rule 99-battery-charge-limit.rules so your user can write the limit.

set -euo pipefail
shopt -s nullglob

files=(/sys/class/power_supply/BAT*/charge_control_end_threshold)
f="${files[0]:-}"

if [[ -z "$f" ]]; then
  echo '{"text":"","tooltip":"Charge limit not supported"}'
  exit 0
fi

if [[ "${1:-}" == "toggle" ]]; then
  if (( $(<"$f") <= 80 )); then echo 100 > "$f"; else echo 80 > "$f"; fi
  pkill -RTMIN+8 waybar || true   # refresh the module right away
  exit 0
fi

limit=$(<"$f")
if (( limit <= 80 )); then
  printf '{"text":"%s %s%%","tooltip":"Charging stops at %s%%. Click to allow 100%%.","class":"limited"}\n' $'\uf023' "$limit" "$limit"
else
  printf '{"text":"%s %s%%","tooltip":"Charging to %s%%. Click to limit to 80%%.","class":"full"}\n' $'\uf09c' "$limit" "$limit"
fi
