#!/bin/bash
wal -i "$1"

# Waybar neuladen
pkill -SIGUSR2 waybar

# Firefox updaten
pywalfox update

# Sway-Farben neu einlesen
swaymsg reload
