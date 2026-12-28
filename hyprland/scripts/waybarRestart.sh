#!/bin/bash
# Restart waybar and reload the notification config.
# Usage: waybarRestart.sh [config file in ~/.dotfiles/waybar, default "config"]

bar=~/.dotfiles/waybar
log="$XDG_RUNTIME_DIR/waybar.log"

# Ignore key presses while a restart is already running
exec 9>"$XDG_RUNTIME_DIR/waybar-restart.lock"
flock -n 9 || exit 0

# Wait until the old bar is really gone, so two never overlap
pkill -x waybar
for _ in {1..40}; do
    pgrep -x waybar >/dev/null || break
    sleep 0.05
done
pkill -KILL -x waybar

setsid waybar -c "$bar/${1:-config}" -s "$bar/style.css" >"$log" 2>&1 9>&- &
pid=$!

timeout 2 swaync-client --reload-config >/dev/null 9>&-
timeout 2 swaync-client --reload-css >/dev/null 9>&-

sleep 0.5
kill -0 "$pid" 2>/dev/null ||
    notify-send -u critical "Waybar did not start" "$(grep -i error "$log" | tail -n 3)" 9>&-
