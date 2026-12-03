#!/bin/sh

#export SHELL_SCRIPT_PATH="$(dirname "$0")"
export SHELL_ACTIVE_NAME="UNKNOWN"
export SHELL_ACTIVE_PATH="UNKNOWN"

if ! [ -z "$ZSH_NAME" ]; then
    dev_log "Shell is zsh"
    export SHELL_ACTIVE_NAME="zsh"
    export SHELL_ACTIVE_PATH="$(whence zsh)"
elif ! [ -z "$BASH" ]; then
    dev_log "Shell is bash"
    if [ "$I_WANT_TO_USE_BASH" != "true" ]; then
        printf "Bash support is provided as a 'best effort', the recommended shell is zsh.\n" 1>&2
        printf "To disable this message, run '\033[34mecho 'I_WANT_TO_USE_BASH=\"true\"' >> ~/.bashrc.local\033[0m'\n" 1>&2
    fi
    export SHELL_ACTIVE_NAME="bash"
    export SHELL_ACTIVE_PATH="$BASH"
else
    dev_log "UNKNOWN SHELL"
fi
