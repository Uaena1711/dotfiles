#!/usr/bin/env bash
# tmux-free pomodoro for herdr. Uses `herdr notification` + afplay/paplay instead of
# the tmux status bar. Ports pomocmd.sh + pomodoro.sh.
#   pomo.sh start "<sessions work break>"   e.g. "4 30 5" (defaults 4 30 5)
#   pomo.sh stop
set -uo pipefail

STATE_DIR="$HOME/.cache/herdr-pomo"
PIDFILE="$STATE_DIR/timer.pid"
mkdir -p "$STATE_DIR"

notify() { # title [body] [sound: none|done|request]
  herdr notification show "$1" ${2:+--body "$2"} ${3:+--sound "$3"} >/dev/null 2>&1 || true
}
play() {
  if command -v afplay >/dev/null; then afplay /System/Library/Sounds/Glass.aiff >/dev/null 2>&1 &
  else paplay /usr/share/sounds/freedesktop/stereo/complete.oga >/dev/null 2>&1 & fi
}

stop() {
  if [ -f "$PIDFILE" ]; then
    kill "$(cat "$PIDFILE")" 2>/dev/null || true
    rm -f "$PIDFILE"
  fi
  notify "🍅 Pomodoro stopped"
}

run_timer() {
  local sessions=$1 work=$2 brk=$3 i
  for ((i = 1; i <= sessions; i++)); do
    notify "👨‍💻 Work #$i/$sessions" "${work}m focus" request
    sleep $((work * 60))
    play
    if [ "$i" -lt "$sessions" ]; then
      notify "☕ Break #$i" "${brk}m break" done
      sleep $((brk * 60))
    fi
  done
  play
  notify "✅ All $sessions sessions done!" "" done
  rm -f "$PIDFILE"
}

case "${1:-}" in
  stop) stop ;;
  start)
    input="${2:-}"
    input="${input//,/ }"
    read -r S W B <<<"$input"
    S=${S:-4}; W=${W:-30}; B=${B:-5}
    stop  # clear any existing run first
    run_timer "$S" "$W" "$B" &
    echo $! >"$PIDFILE"
    notify "🍅 Started $S sessions (${W}/${B} min)"
    ;;
  *) echo "usage: pomo.sh start \"<sessions work break>\" | stop" >&2; exit 1 ;;
esac
