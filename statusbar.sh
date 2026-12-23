#!/bin/sh
while true; do
  cap=$(cat /sys/class/power_supply/BAT0/capacity 2>/dev/null)
  status=$(cat /sys/class/power_supply/BAT0/status 2>/dev/null)
  printf '%s (%s%%) | %s\n' "$status" "$cap" "$(date +'%d-%m-%Y %R')"
  sleep 30
done
