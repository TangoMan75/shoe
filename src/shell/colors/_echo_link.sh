#!/bin/sh

## Print an OSC 8 hyperlink
##
## Print a clickable hyperlink using the OSC 8 escape sequence: the text is
## displayed, and activating it opens the URL with the terminal's browser.
## The escape sequences are empty when stdout is not a terminal, when TERM is
## "dumb", or when NO_COLOR is set: the text is then printed as is.
##
## @namespace src/shell/colors
## @requires printf
## @depends src/shell/colors/_echo_error.sh
## @assumes _LINK_END _LINK_START
## @param {str} <URL> (required) The URL opened when the link is activated.
## @param {str} <TEXT> (default:URL) The clickable text to display.
_echo_link() {
    if [ -z "$1" ]; then _echo_error '_echo_link: some mandatory parameter is missing\n'; return 1; fi
    if [ $# -gt 2 ]; then _echo_error "_echo_link: too many arguments ($#)\n"; return 1; fi

    # Default the text to the URL.
    set -- "$1" "${2:-$1}"

    # An empty _LINK_START means hyperlinks are disabled: print the text only.
    if [ -z "${_LINK_START:-}" ]; then
        printf '%b' "$2"
    else
        # Print the opening sequence with the URL, then the clickable text.
        printf '%b%s%b%b' "${_LINK_START}" "$1" "${_LINK_END}" "$2"
        # The closing sequence is an OSC 8 sequence with an empty URL.
        printf '%b' "${_LINK_START}${_LINK_END}"
    fi
}

