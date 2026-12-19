#!/bin/sh
set -e
pid=$(hyprctl activewindow -j | jq -r ."pid")

pstree -p "$pid" | grep -oE '[0-9]+' | while read child_pid
do wpctl set-mute -p "$child_pid" toggle
done
