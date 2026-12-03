#!/bin/sh

function change_theme()
{
    # TODO
    printf "Changing themes is not yet implemented\n" 1>&2
    return 1
}

matugen()
{
    if [ $# -eq 0 ]; then
        local col="$(gum choose "$(color "#007795")#007795" "$(color "#b0503f")#b0503f")"
        if ! [ -z "$col" ]; then
            save_config MATUGEN_LAST_COLOR "$col"
            if ! [ -z "$MATUGEN_TYPE" ]; then
                matugen color hex "$col" -t "$MATUGEN_TYPE"
            else
                matugen color hex "$col"
            fi
        fi
    else
        if [ "$1" = "color" ] && [ "$2" = "hex" ]; then
            save_config MATUGEN_LAST_COLOR "$3"
        fi
        command matugen "$@"
    fi
}

if [ -z "$MATUGEN_TYPE" ]; then
    save_config MATUGEN_TYPE "scheme-fidelity"
fi

set_matugen_type()
{
    # FIXME
    # scheme-content, scheme-expressive, scheme-fidelity, scheme-fruit-salad, scheme-monochrome, scheme-neutral, scheme-rainbow, scheme-tonal-spot, scheme-vibrant, scheme-smart
    save_config MATUGEN_TYPE "$1"
    matugen color hex "$MATUGEN_LAST_COLOR" -t "$1"
}

source "${SHELL_SCRIPT_PATH}/theme/gum.sh"
