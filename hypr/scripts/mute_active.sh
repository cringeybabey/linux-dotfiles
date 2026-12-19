#!/bin/sh
set -e
pid=$(hyprctl activewindow -j | jq -r ."pid")

# list every child process of the current process
# and grep for just the process numbers
# -T flag is for listing only proccesses, not threads
pstree -p -T "$pid" | grep -oE '[0-9]+' | while read child_pid
do wpctl set-mute -p "$child_pid" toggle
done
