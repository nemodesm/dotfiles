#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

export HISTFILE="$HOME/.sh_history"
export HISTSIZE=100000
export HISTFILESIZE=1000000

eval "$(fzf --bash)"

PS1='\[\e[32;1m\][\[\e[36m\]\u\[\e[0;32m\]@\[\e[36;1m\]\h\[\e[0m\] \[\e[37;1m\]\W\[\e[32m\]]\[\e[91m\]\$\[\e[0m\] '

source ~/.config/shellinit/.init.sh
[ -s "$HOME/.bashrc.local" ] && source "$HOME/.bashrc.local"
[ -s "$HOME/.shrc.local" ] && source "$HOME/.shrc.local"

header() {
    if ! [ -f "${1,,}.h" ]; then
        echo "#ifndef ${1^^}_H"$'\n'"#define ${1^^}_H"$'\n\n\n\n'"#endif /* ! ${1^^}_H */" > "${1,,}.h"
    fi
    vim "${1,,}.h"
}

alias reload="source ~/.bashrc"

return
'''
return
