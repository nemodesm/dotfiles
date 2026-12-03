#!/bin/sh

# === Better visuals ===
cat() { command -v bat >/dev/null && bat -p "$@" || command cat "$@"; }
# alias cat="bat -p"
alias grep='grep --color -n'
alias ls="ls --color=auto"

# === Shorthands ===
alias nv="nvim"

# === Platform Agnostic
alias edit="vim"

# === Backup originals ===
alias ccat="command cat"
alias treee="command tree"

# === Simpler names ===
alias untar="tar -xf"

tree()
{
    command tree "$@" -I ".git" | bat -p
}

command -v where >/dev/null && where() {
    # Use zsh builtin when available
    builtin where -x 4 "$@" | bat -pPl sh
} || where() {
    { builtin declare -f "$@" || command -v "$@"; } | bat -pPl sh
}
