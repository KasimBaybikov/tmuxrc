setw -g mouse on # off mouse
# bind m if-shell -F "#{mouse}" "set -g mouse off; display 'Mouse off'" "set -g mouse on; display 'Mouse on'" # <prefix> + m возможность переключить режим мыши включить/выключить
