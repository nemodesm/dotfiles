#!/bin/sh

WATCHER_SEND_RELOAD_TO="$1"

source "$SHELL_SCRIPT_PATH/debug.sh"

while true; do
    files="$(inotifywait -q -e modify,create,delete --include ".*\.sh|shell.cfg" -r "$HOME/.config/shellinit")"

    err=$?
    if [ $err -ne 0 ]; then
        dev_log "Shutdown file watcher (inotify exited with code $err)"
        exit
    fi
    dev_log "inotify triggered. File(s): $files"

    dev_log "Sending signal to reload to pid '$WATCHER_SEND_RELOAD_TO' $$"
    kill -s USR1 "${WATCHER_SEND_RELOAD_TO}"
done
