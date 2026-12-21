#!/usr/bin/env zsh

# ~/.local/bin/fuzzel/session.zsh

set -eu

# Menu
MENU="Sleep
Hibernate
Shutdown
Restart"

# Get the selected value and launch fuzzel
count=$(( $(printf '%s' "$MENU" | wc -l) + 1 ))
selected="$(printf '%s\n' $MENU | fuzzel --dmenu --lines="$count" --prompt="@session=")"

# If nothing was selected, exit.
[ -n "$selected" ] || exit 0

# Actions for each value
case "$selected" in
Sleep) exec systemctl suspend ;;
Hibernate) exec systemctl hibernate ;;
Shutdown) exec poweroff ;;
Restart) exec reboot ;;
esac
