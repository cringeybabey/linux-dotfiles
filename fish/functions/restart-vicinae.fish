function restart-vicinae --wraps='pkill vicinae;hyprctl dispatch exec vicinae server 1>/dev/null'
    pkill vicinae; hyprctl dispatch 'hl.dsp.exec_cmd("vicinae server")' 1>/dev/null;
end
