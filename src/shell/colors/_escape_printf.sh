#!/bin/sh

## Escape caller-supplied text for a printf "%b" format
##
## Doubles every backslash so printf prints it verbatim instead of
## interpreting it, and removes control characters so input cannot inject
## terminal escape sequences or forge output lines. Use it on dynamic data
## interpolated into a _echo_* or _alert_* message: the static part of the
## message keeps the "\n" sequences printf %b is expected to expand.
##
## @namespace src/shell/colors
## @requires printf sed tr
## @param {str} <STRING> (required) The text to escape.
_escape_printf() {
    printf '%s' "$1" | sed 's/\\/\\\\/g' | LC_ALL=C tr -d '\000-\037\177'
}

