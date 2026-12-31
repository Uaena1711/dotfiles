#!/usr/bin/env bash
# Open a daily todo list in nvim (ports tmux `bind o`)
set -euo pipefail
dir="$HOME/Documents/git/scratch"
mkdir -p "$dir"
exec nvim "$dir/todo_$(date +'%y%m%d').md"
