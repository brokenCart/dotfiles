#!/usr/bin/env bash
# Screenshot to ~/Pictures/Screenshots and the clipboard.
#   screenshot.sh          whole screen
#   screenshot.sh region   drag to select an area (Esc cancels)
set -euo pipefail
dir="$(xdg-user-dir PICTURES 2>/dev/null || echo "$HOME/Pictures")/Screenshots"
mkdir -p "$dir"
file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"

if [ "${1:-}" = region ]; then
  geom="$(slurp)" || exit 0   # cancelled: save nothing
  grim -g "$geom" "$file"
else
  grim "$file"
fi
wl-copy --type image/png < "$file"
