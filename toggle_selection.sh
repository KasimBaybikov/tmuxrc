#!/bin/bash

# Получение текущего состояния режима
selection_mode=$(tmux display-message -p '#{?selection_active,active,none}')

# echo $mode $selection_mode
if [ "$selection_mode" = "active" ]; then
    # Если в режиме выделения, то clear-selection
    tmux send-keys -X clear-selection
elif [ "$selection_mode" = "none" ]; then
    # Если не в режиме выделения, то cancel
    tmux send-keys -X cancel
fi
