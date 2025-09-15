#### Windows
# ⌘t 0x02 0x74 (new window)
# ⇧⌘w 0x02 0x57 (kill window)
# ⌘r 0x02 0x4c (window rename)
# ⌘l 0x02 0x4c (window right move)
# ⌘h 0x02 0x48 (window left move)

# unbind c
# bind t new-window
# unbind &
# bind W kill-window
#
# unbind ,
# bind r command-prompt -I "#W" { rename-window "%%" }
#
# unbind n
# bind L next-window
# unbind  p
# bind H previous-window

#### Sessions
# ⌘S 0x02 0x53 (new session)
# ⌘s 0x02 0x73 (choose session)
# ⇧⌘r 0x02 0x52 (rename session)
# ⇧⌘h 0x02 0x28 (previous session) tmux bind prefix (
# ⇧⌘l 0x02 0x29 (next session) tmux bind prefix )

# bind S command-prompt -p "New Session:" "new-session -A -s '%%'"
# bind s choose-tree -Zs -O name
# unbind \$
# bind R command-prompt -I "#S" { rename-session "%%" }

#### Panes (splits)

# ⌘w 0x02 0x77 (kill pane)
# unbind x
# unbind w //TODO rebind this
# bind w kill-pane

# ⌥← 0x02 0x1b 0x5b 0x44 (resize pane left)
# ⌥↓ 0x02 0x1b 0x5b 0x42 (resize pane down)
# ⌥↑ 0x02 0x1b 0x5b 0x41 (resize pane up)
# ⌥→ 0x02 0x1b 0x5b 0x43 (resize pane right)

# ^h 0x02 0x68 (pane left move)
# ^j 0x02 0x6a (pane down move)
# ^k 0x02 0x6b (pane up move)
# ^l 0x02 0x6c (pane left move)
# ⌥l 0x0c (clear)


# ⌘d 0x02 0x64 (split window)
# ⇧⌘d 0x02 0x44 (split window horizontal)

# bind-key -n '¬' next-window
# bind-key -n '˙' previous-window
# bind-key -n '₽' previous-window
# bind-key -n '∆' next-window


# Вертикальное и горизонтальное разделение текущей панели с сохранением директории
bind-key % split-window -h -c "#{pane_current_path}"
bind-key '"' split-window -v -c "#{pane_current_path}"

bind-key H previous-window
bind-key L next-window
bind-key Р previous-window
bind-key Д next-window

bind-key t new-window
bind-key w kill-pane
bind S command-prompt -p "New Session:" "new-session -A -s '%%'"


unbind -T copy-mode MouseDragEnd1Pane
unbind -T copy-mode-vi MouseDragEnd1Pane
bind -T copy-mode-vi MouseDown1Pane send-keys -X clear-selection


is_vim="ps -o state= -o comm= -t '#{pane_tty}' \
    | grep -iqE '^[^TXZ ]+ +(\\S+\\/)?g?(view|l?n?vim?x?|fzf)(diff)?|requester$'"
bind -n 'C-h' if-shell "$is_vim" 'send-keys C-h'  'select-pane -L'
bind -n 'C-j' if-shell "$is_vim" 'send-keys C-j'  'select-pane -D'
bind -n 'C-k' if-shell "$is_vim" 'send-keys C-k'  'select-pane -U'
bind -n 'C-l' if-shell "$is_vim" 'send-keys C-l'  'select-pane -R'
bind l send-keys 'C-l'

# открытие 
bind e send-keys C-x C-e

# resize-pane
bind -n M-left  resize-pane -L
bind -n M-down  resize-pane -D
bind -n M-up    resize-pane -U
bind -n M-right resize-pane -R

###### TODO select selected color
###### TODO pretty status bar (https://github.com/catppuccin/tmux?tab=readme-ov-file#themes)

