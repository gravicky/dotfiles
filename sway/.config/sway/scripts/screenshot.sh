#!/usr/bin/env bash
# Screenshot helper for Sway. Saves to ~/Pictures/Screenshots and copies to the clipboard.
# Usage: screenshot.sh [full|region|window|full-copy|region-copy|window-copy]
# *-copy modes go to the clipboard only; the others also save a file.
# Needs: grim slurp wl-clipboard jq libnotify

set -euo pipefail

dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"
file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"
mode="${1:-full}"

notify() { command -v notify-send >/dev/null && notify-send -t 2000 -i "${2:-}" "Screenshot" "$1" || true; }
to_clipboard() { wl-copy --type image/png < "$1"; }

# Geometry of the focused window, in the "x,y wxh" format grim expects
focused_window() {
  swaymsg -t get_tree | jq -r '.. | select(.focused? == true) | .rect | "\(.x),\(.y) \(.width)x\(.height)"'
}

case "$mode" in
  full)        # whole screen -> file + clipboard
    grim "$file"
    to_clipboard "$file"
    notify "Saved & copied: $(basename "$file")" "$file" ;;
  region)      # selected region -> file + clipboard (Esc cancels)
    grim -g "$(slurp)" "$file"
    to_clipboard "$file"
    notify "Region saved & copied: $(basename "$file")" "$file" ;;
  window)      # focused window -> file + clipboard
    grim -g "$(focused_window)" "$file"
    to_clipboard "$file"
    notify "Window saved & copied: $(basename "$file")" "$file" ;;
  full-copy)   # whole screen -> clipboard only
    grim - | wl-copy --type image/png
    notify "Full screen copied to clipboard" ;;
  region-copy) # selected region -> clipboard only
    grim -g "$(slurp)" - | wl-copy --type image/png
    notify "Region copied to clipboard" ;;
  window-copy) # focused window -> clipboard only
    grim -g "$(focused_window)" - | wl-copy --type image/png
    notify "Window copied to clipboard" ;;
  *) echo "unknown mode: $mode" >&2; exit 1 ;;
esac
