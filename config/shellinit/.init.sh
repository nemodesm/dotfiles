#!/bin/sh

if ! [ -z "$ZSH_NAME" ]; then
    export SHELL_SCRIPT_PATH="${0:A:h}"
else
    export SHELL_SCRIPT_PATH=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
fi

source "${SHELL_SCRIPT_PATH}/debug.sh"

if [ -z "${WATCHER_PID}" ]; then
    source "${SHELL_SCRIPT_PATH}/01_variables.sh"
fi

case "$XDG_SESSION_TYPE" in
    (x11)
        dev_log "Running graphics server (x11) scripts"
        source "${SHELL_SCRIPT_PATH}/graphics-server/x11.sh"
        ;;
    (wayland)
        dev_log "Running graphics server (wayland) scripts"
        source "${SHELL_SCRIPT_PATH}/graphics-server/wayland.sh"
        ;;
    (*)
        dev_log "No graphics server ($XDG_SESSION_TYPE) scripts"
        ;;
esac

# case "$XDG_CURRENT_DESKTOP" in
#     (*)
#         dev_log "No desktop environment ($XDG_CURRENT_DESKTOP) scripts"
#         ;;
# esac

case "$(hostname)" in
    (hel)
        dev_log "Running computer (hel) scripts"
        source "${SHELL_SCRIPT_PATH}/computer-specific/hel.sh"
        ;;
    (*.sm.cri.epita.fr)
        dev_log "Running computer (cri.epita.fr) scripts (matches *.sm.cri.epita.fr: $(hostname))"
        source "${SHELL_SCRIPT_PATH}/computer-specific/cri.epita.fr.sh"
        ;;
    (*)
        dev_log "No computer ($(hostname)) scripts"
        ;;
esac

case "$TERM" in
    (*kitty)
        dev_log "Running terminal emulator (kitty) scripts"
        source "${SHELL_SCRIPT_PATH}/term-emulator/kitty.sh"
        ;;
    (*)
        dev_log "No terminal emulator ($TERM) scripts"
        ;;
esac

source "${SHELL_SCRIPT_PATH}/config.sh"
source "${SHELL_SCRIPT_PATH}/theme.sh"
source "${SHELL_SCRIPT_PATH}/common.sh"
source "${SHELL_SCRIPT_PATH}/git.sh"
source "${SHELL_SCRIPT_PATH}/steam.sh"
source "${SHELL_SCRIPT_PATH}/qol.sh"
source "${SHELL_SCRIPT_PATH}/nix.sh"
source "${SHELL_SCRIPT_PATH}/program-wrappers.sh"
source "${SHELL_SCRIPT_PATH}/program-replacements.sh"

# setup file watcher
__cleanup()
{
    dev_log "Cleaning up watcher on PID ${WATCHER_PID}"
    local ___cleanup_out="$(mktemp)"
    local ___cleanup_err="$(mktemp)"
    kill "${WATCHER_PID}" 2> "${___cleanup_err}" 1> "${___cleanup_out}" ||
        echo "Could not kill watcher (pid: ${WATCHER_PID}) $(cat "${___cleanup_err}")"
    WATCHER_PID=
    WATCHER_RUNNING=
}

if is_dev; then
    dev_log 'Restarting watcher in dev session'
    __cleanup
fi

if [ -z "$WATCHER_RUNNING" ] && [ -z "$WATCHER_PID" ]; then
    dev_log "Started file watcher"
    trap "dev_log \"Reloaded config\"; source \"${SHELL_SCRIPT_PATH}/.init.sh\"" USR1
    trap __cleanup EXIT

    set +m
    . "${SHELL_SCRIPT_PATH}/watch.sh" $$ 1>&2 2>/dev/null &
    WATCHER_PID=$!
    disown
    set -m
fi
