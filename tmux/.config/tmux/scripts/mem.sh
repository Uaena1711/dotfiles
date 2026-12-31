#!/usr/bin/env bash
# Memory in use, as a percentage.
if [ "$(uname)" = Darwin ]; then
  memory_pressure | awk '/free percentage/ {print 100 - $5 "%"}'
else
  awk '/^MemTotal/ {t=$2} /^MemAvailable/ {a=$2} END {printf "%d%%\n", (t-a)*100/t}' /proc/meminfo
fi
