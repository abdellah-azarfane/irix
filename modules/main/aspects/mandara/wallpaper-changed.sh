#!/usr/bin/env sh
set -eu

p="${MANDARA_WALLPAPER:-}"
if [ -z "$p" ]; then
  p=$(mandara msg wallpaper current 2>/dev/null | sed -n 's/.*"path": "\([^"]*\)".*/\1/p' || true)
fi

[ -n "${p:-}" ] || exit 0

wallust run "$p"

# Apply to already-running kitty windows (wallust writes the file; kitty needs a reload).
kitty @ set-colors --all --configured "$HOME/.config/kitty/themes/wallust.conf" >/dev/null 2>&1 || true
