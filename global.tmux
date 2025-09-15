set -sg escape-time 0 # Задержка при нажатии на клавиуш esc
set -g status-position top # Полоска статуса сверху
set -g base-index 1
set -g terminal-overrides 'xterm*:smucp@:rmcup@'
set -g mode-keys vi
set -g history-limit 50000

set -g renumber-windows on # Ensure window index numbers get reordered on delete.
