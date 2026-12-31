#!/usr/bin/env bash
# Open a timestamped scratch note in nvim (ports tmux `bind e`)
set -euo pipefail
dir="$HOME/Documents/git/scratch"
mkdir -p "$dir"
exec nvim "$dir/notes_$(date +'%y%m%d%H').md"
