#!/usr/bin/env bash
# Change the volume or brightness and show the new level as a notification.
# Usage: media-key.sh volume up|down|mute | brightness up|down
sink=@DEFAULT_AUDIO_SINK@
case "$1 $2" in
  "volume up")       wpctl set-volume -l 1.0 "$sink" 5%+ ;;
  "volume down")     wpctl set-volume "$sink" 5%- ;;
  "volume mute")     wpctl set-mute "$sink" toggle ;;
  "brightness up")   brightnessctl -q -c backlight set 5%+ ;;
  "brightness down") brightnessctl -q -c backlight set 5%- ;;
  *) echo "usage: $0 volume up|down|mute | brightness up|down" >&2; exit 2 ;;
esac

if [ "$1" = volume ]; then
  state=$(wpctl get-volume "$sink")   # "Volume: 0.75 [MUTED]"
  level=$(awk '{ printf "%d", $2 * 100 + 0.5 }' <<<"$state")
  text="Volume $level%"
  [[ $state == *MUTED* ]] && text="Volume muted"
else
  level=$(brightnessctl -m -c backlight | cut -d, -f4 | tr -d %)
  text="Brightness $level%"
fi
# The synchronous hint makes each press replace the last notification
notify-send -t 1200 -h "string:x-canonical-private-synchronous:media-key" -h "int:value:$level" "$text"
