#!/usr/bin/env bash
# Interactive prompt for pomodoro start (ports tmux `bind b` command-prompt)
read -rp "Pomodoro (sessions work break, e.g. '4 30 5'): " input
exec "$HOME/.config/herdr/scripts/pomo.sh" start "$input"
