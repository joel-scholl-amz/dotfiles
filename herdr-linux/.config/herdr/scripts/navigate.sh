#!/bin/sh
# Usage: navigate.sh <left|down|up|right> <key>
# Pass <key> to the focused pane if vim/nvim/fzf is in its foreground, else focus
# the neighbouring pane.
pane=$HERDR_ACTIVE_PANE_ID
if "$HERDR_BIN_PATH" pane process-info --pane "$pane" |
    grep -qE '"name":"(n?vim?|view|fzf)"'; then
    exec "$HERDR_BIN_PATH" pane send-keys "$pane" "$2" >/dev/null
else
    exec "$HERDR_BIN_PATH" pane focus --direction "$1" --pane "$pane" >/dev/null
fi
