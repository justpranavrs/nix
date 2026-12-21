#!/usr/bin/env zsh

# ~/.local/bin/fuzzel/menu.zsh

set -eu

# Menu
MENU="Apps
Media
Search
Session
System
WiFi
About"

# Get the selected value and launch fuzzel
count=$(( $(printf '%s' "$MENU" | wc -l) + 1 ))
selected="$(printf '%s\n' $MENU | fuzzel --dmenu --lines="$count")"

# If nothing was selected, exit.
[ -n "$selected" ] || exit 0

# Actions for each value
case "$selected" in
Apps) exec fuzzel ;;
Media) exec $FUZZEL_BIN_PATH/media.zsh ;;
Search) exec $FUZZEL_BIN_PATH/search.zsh ;;
Session) exec $FUZZEL_BIN_PATH/session.zsh ;;
System) exec $TERMINAL --class floatterm btop ;;
WiFi) exec $TERMINAL --class floatterm nmtui ;;
About) exec $TERMINAL --class floatterm sh -c 'fastfetch; read -rsn1' ;;
esac
