bind -M visual y backward-char
bind -M visual o forward-char
bind -M visual e up-line
bind -M visual n down-line

bind y 'fish_vi_run_count backward-char'
bind o 'fish_vi_run_count forward-char'
bind e 'fish_vi_run_count up-or-search'
bind n 'fish_vi_run_count down-or-search'

bind -M operator y 'fish_vi_exec_motion backward-char'
bind -M operator o 'fish_vi_exec_motion forward-char'
bind -M operator e 'fish_vi_exec_motion down-line'
bind -M operator n 'fish_vi_exec_motion up-line'

bind -e --preset -M insert ctrl-c
bind -e --preset -m insert o
bind -e --preset -M visual o
bind -e --preset -m insert O

bind -e --preset h
bind -e --preset j
bind -e --preset k
bind -e --preset l
bind -e --preset -M visual h
bind -e --preset -M visual j
bind -e --preset -M visual k
bind -e --preset -M visual l
bind -e --preset -M operator h
bind -e --preset -M operator j
bind -e --preset -M operator k
bind -e --preset -M operator l

bind -m visual t begin-selection repaint-mode
bind -M visual -m default t end-selection repaint-mode

# swap insert and append
bind -m insert a repaint-mode
bind -M visual -m insert a end-selection repaint-mode
bind -m insert i 'set fish_cursor_end_mode exclusive' forward-single-char repaint-mode
bind -m insert I 'set fish_cursor_end_mode exclusive' end-of-line repaint-mode
bind -m insert A beginning-of-line repaint-mode
bind -M visual -m insert A end-selection beginning-of-line repaint-mode

# make l open newline
bind -m insert l 'set fish_cursor_end_mode exclusive' insert-line-under repaint-mode
bind -M visual l swap-selection-start-stop repaint-mode
bind -m insert L 'set fish_cursor_end_mode exclusive' insert-line-over repaint-mode

# yank
bind k 'fish_vi_start_operator yank'
bind -M visual -m default k fish_vi_yank_selection end-selection repaint-mode

# change
bind s 'fish_vi_start_operator change'
bind -M visual -m insert c kill-selection end-selection repaint-mode
