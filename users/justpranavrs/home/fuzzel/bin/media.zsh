#!/usr/bin/env zsh

# ~/.local/bin/fuzzel/media.zsh

set -eu

# Menu
MENU="Audio
Bluetooth"

# Get the selected value and launch fuzzel
count=$(( $(printf '%s' "$MENU" | wc -l) + 1 ))
selected="$(printf '%s\n' $MENU | fuzzel --dmenu --lines="$count" --prompt="@media=")"

# If nothing was selected, exit.
[ -n "$selected" ] || exit 0

# Actions for each value
case "$selected" in
Audio) exec $TERMINAL --class floatterm wiremix ;;
Bluetooth) exec $TERMINAL --class floatterm bluetui ;;
esac
