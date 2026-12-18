#!/usr/bin/env bash
# Select a region, decode the QR code in it, and copy the result to the clipboard.
set -uo pipefail

img=$(mktemp --suffix=.png)
trap 'rm -f "$img"' EXIT

# Cancelling the selection (Esc) leaves an empty file: exit quietly.
grimblast --freeze save area "$img" >/dev/null 2>&1
[[ -s $img ]] || exit 0

if text=$(zbarimg -q --raw "$img") && [[ -n $text ]]; then
  printf '%s' "$text" | wl-copy
  notify-send -a "QR Code" "QR Code 已複製" "$text"
else
  notify-send -a "QR Code" "沒有偵測到 QR Code"
fi
