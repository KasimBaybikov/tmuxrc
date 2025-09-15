#### vim mode tmux
# unbind [
# bind v copy-mode
unbind -T copy-mode-vi 'q'
bind -T copy-mode-vi Escape run-shell '~/.config/tmux/toggle_selection.sh'
bind -T copy-mode-vi 'v' send -X begin-selection
bind -T copy-mode-vi 'r' send -X rectangle-toggle
bind -T copy-mode-vi 'y' send -X copy-pipe-and-cancel
