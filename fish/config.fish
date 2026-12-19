if status is-interactive
    # Commands to run in interactive sessions can go here
end

source ~/.config/fish/abbrs.fish
fish_vi_key_bindings
fish_add_path ~/.local/bin
zoxide init fish | source
