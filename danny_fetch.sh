#!/bin/bash
# Danny Phantom Animated Fastfetch
# Plays full animation once, then loops the last 2 blast frames forever
# Press any key to stop cleanly

FRAME_DIR="$HOME/.config/fastfetch/frames"

printf '\e[?25l\e[2J\e[H'

# Clean exit: kill sound, clear screen fully, show static fastfetch
cleanup() {
  kill %1 2>/dev/null
  wait 2>/dev/null
  printf '\e[?25h'
  clear
  fastfetch
}
trap cleanup EXIT INT TERM

# Play ghost portal sound once (in background so it doesn't block)
paplay "$HOME/.config/fastfetch/ghost_portal.wav" &

# Phase 1: Play full animation once (frames 000-017)
for f in "$FRAME_DIR"/combined_*.txt; do
  printf '\e[H'
  cat "$f"
  read -t 0.07 -n 1 -s && exit
done

# Phase 2: Loop just the last 2 frames forever (standing still, blast pulsing)
while true; do
  printf '\e[H'
  cat "$FRAME_DIR/combined_016.txt"
  read -t 0.07 -n 1 -s && exit
  printf '\e[H'
  cat "$FRAME_DIR/combined_017.txt"
  read -t 0.07 -n 1 -s && exit
done
