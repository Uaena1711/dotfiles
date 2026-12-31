#!/usr/bin/env bash
# Copy stdin to the system clipboard on macOS, Wayland or X11.
if command -v pbcopy >/dev/null; then exec pbcopy
elif [ -n "${WAYLAND_DISPLAY:-}" ]; then exec wl-copy
elif [ -n "${DISPLAY:-}" ]; then exec xclip -selection clipboard
else exec cat >/dev/null # over SSH, tmux copies through the terminal (OSC 52)
fi
