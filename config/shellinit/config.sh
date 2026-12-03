#!/bin/sh

export SHELL_CONFIG_PATH="${SHELL_SCRIPT_PATH}/shell.cfg"

save_config()
{
    local key="$1"
    local value="$2"

    if ! [ -z "$(cat "$SHELL_CONFIG_PATH" | command grep -E "^${key}=")" ]; then
        local saved="$(cat "$SHELL_CONFIG_PATH")"
        echo "$saved" | command grep -vE "^${key}=" > "${SHELL_CONFIG_PATH}"
    fi

    echo "${key}=${value}" >> "${SHELL_CONFIG_PATH}"
    
    export "$key=$value";
}

get_config()
{
    local key="$1"
    local default="$2"
    cat "$SHELL_CONFIG_PATH" | command grep -E "^${key}=" | sed -E "s/${key}=(.+)/\\1/"
}

load_config()
{
    dev_log "Loading config"
    source ${SHELL_CONFIG_PATH}
}

load_config
