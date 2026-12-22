#!/usr/bin/env zsh

# ~/.local/bin/niri/startup.zsh

# Set up clipboard history with "wl-clipboard" and "cliphist".
wl-paste --watch cliphist store &

# Set up desktop widgets and utilities
quickshell &
