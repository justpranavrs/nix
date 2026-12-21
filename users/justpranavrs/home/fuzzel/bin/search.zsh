#!/usr/bin/env zsh

# ~/.local/bin/fuzzel/search.zsh

set -eu

# Get the selected value and launch fuzzel
search="$(fuzzel --dmenu --lines=0 --prompt="@search=")"

# If nothing was selected, exit.
[ -n "$search" ] || exit 0

# Search in Browser.
xdg-open "https://duckduckgo.com/?q=$search"
