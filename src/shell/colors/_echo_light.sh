#!/bin/sh

## Print light text with optional indentation and padding
##
## @namespace src/shell/colors
## @requires printf
## @assumes _DEFAULT _LIGHT
## @param {str} <STRING> (required) Text to display.
## @param {int} <INDENTATION> (default:0) Indentation level.
## @param {int} <PADDING> (default:0) Padding length.
_echo_light() {
    # If you are printing the reset after a newline the terminal will "bleed" the last background color used into the next empty space or line
    set -- "$1" "${2:-0}" "$((${3:-0}-${#1}))"
    if [ "$3" -lt 0 ]; then set -- "$1" "$2" 0; fi
    if [ "$2" -gt 0 ]; then printf "%${2}s" ''; fi
    printf "%b" "${_LIGHT}$1${_DEFAULT}"
    if [ "$3" -gt 0 ]; then printf "%${3}s" ''; fi
}

