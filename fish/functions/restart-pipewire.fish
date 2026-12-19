function restart-pipewire --wraps='systemctl --user restart pipewire pipewire-pulse wireplumber' --description 'alias restart-pipewire=systemctl --user restart pipewire pipewire-pulse wireplumber'
    systemctl --user restart pipewire pipewire-pulse wireplumber $argv
end
