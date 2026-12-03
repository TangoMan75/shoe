#!/bin/sh

## Print a path as a clickable hyperlink
##
## The path is turned into a file URL with `_file_url` and printed with
## `_echo_link`, so activating the text opens it with the terminal's
## browser. A path that does not exist yet, a dangling symbolic link, or a
## path that cannot be resolved has nothing to open: it is printed as plain
## text, exactly like `_echo_link` does when hyperlinks are disabled.
##
## @namespace src/shell/strings
## @requires printf
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_link.sh
## @depends src/shell/strings/_file_url.sh
## @param {path} <PATH> (required) The path to link to.
_file_link() {
    if [ -z "$1" ]; then _echo_error '_file_link: some mandatory parameter is missing\n'; return 1; fi
    if [ $# -gt 1 ]; then _echo_error "_file_link: too many arguments ($#)\n"; return 1; fi

    # `_file_url` needs an existing path: a destination that is not created
    # yet, or a dangling symbolic link, has no target to open. Its error
    # output is discarded, so a trace keeps the path as typed.
    if [ -e "$1" ] \
        && __url__="$(_file_url "$1" 2>/dev/null)" \
        && [ -n "${__url__}" ]; then
        _echo_link "${__url__}" "$1"

        return 0
    fi

    printf '%b' "$1"
}

