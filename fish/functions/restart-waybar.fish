function restart-waybar
    pkill waybar;hyprctl dispatch 'hl.dsp.exec_cmd("waybar")' 1>/dev/null;
end
