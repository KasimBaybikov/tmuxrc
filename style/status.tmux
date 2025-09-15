# Status
set -g status-position top # Полоска статуса сверху

# set -g status-bg "#1e2029" # default bg -- old
set -g status-bg "#1B1B1E" # default bg
set -g status-fg "#8ef593" # default fg
# set -g window-status-format "#I:#W"
# set -g window-status-current-format "#[bg=blue,fg=white]#I:#W"
# Цвет активных границ панели
set -g pane-active-border-style fg=#8EF593,bg=default

# Настройка цвета статус бара в активном режиме (сообщения, ввод команды)
set -g message-style bg=#1E2029,fg=#6FAFFA
set -g message-style bg=#1C1C1F,fg=#6FAFFA

set -g @my-status-current-fg "#F88ED9"
set -g @my-status-current-bg "#3A3A3A"
# set -g @my-status-fg "#6FAFFA"
set -g @my-status-fg "#8BE9FD"
set -g @my-status-bg "#3A3A3A"
set -g @my-status-left-separator "▐"
set -g @my-status-right-separator "▊"
set -g @my-status-left-separator ""
set -g @my-status-right-separator " "

# Настройка status-left с условием на префикс
set -g status-left-length 100
set -g status-left "#{?client_prefix,#{@thm_red},#{@thm_green}}  #[fg=default,bg=#3A3A3A] #S #[fg=default,bg=default] "
# Настройка цвета для текущего активного окна
set -g window-status-current-format "#[bg=#6FAFFA,fg=#3A3A3A] #I #[bg=#{@my-status-current-bg},fg=default] #W #[fg=#{@my-status-bg},bg=default] "
# Настройка цвета для неактивных окон
set -g window-status-format "#[bg=#455E49] #I #[bg=#{@my-status-current-bg}] #W #[fg=#{@my-status-bg},bg=default] "

# Установим символ разделения между окнами
set -g window-status-separator ''

set -g @thm_green "#[fg=#191A21,bg=#6FAFFA]"
set -g @thm_red   "#[fg=#191A21,bg=#FF5555]"


# set -g status-left "#[fg="#8BE9FD"][-#S-] "
set -g status-right ""

