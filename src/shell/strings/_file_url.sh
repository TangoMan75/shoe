#!/bin/sh

## Build a file URL for a path, with an optional line number
##
## The path is resolved with `realpath` and prefixed with the local hostname,
## so the result can be given to `_echo_link`:
##
##     _echo_link "$(_file_url "$0" 42)"
##
## The line number is appended as a `#L` fragment: handlers that understand
## the fragment jump to the line, and the others still open the file.
##
## @namespace src/shell/strings
## @requires printf realpath uname
## @depends src/shell/colors/_echo_error.sh
## @param {file} <FILE_PATH> (required) The path to link to.
## @param {int} <LINE_NUMBER> /^[1-9][0-9]*$/ The line number to link to.
_file_url() {
    if [ -z "$1" ]; then _echo_error '_file_url: some mandatory parameter is missing\n'; return 1; fi
    if [ $# -gt 2 ]; then _echo_error "_file_url: too many arguments ($#)\n"; return 1; fi
    if [ ! -e "$1" ]; then _echo_error "_file_url: \"$1\" not found\n"; return 1; fi

    # A line number is optional, and is a positive integer when given.
    if [ -n "$2" ]; then
        case "$2" in
            *[!0-9]*)
                _echo_error "_file_url: invalid line number: \"$2\"\n"

                return 1
                ;;
        esac
        if [ "$2" -lt 1 ]; then
            _echo_error "_file_url: invalid line number: \"$2\"\n"

            return 1
        fi
    fi

    # realpath fails when a path component is missing: call it only after the
    # existence check above, so its own error status can be reported.
    if ! __resolved_path__="$(realpath "$1")"; then
        _echo_error "_file_url: could not resolve \"$1\"\n"

        return 1
    fi

    if [ -n "$2" ]; then
        printf 'file://%s%s#L%s' "$(uname -n)" "${__resolved_path__}" "$2"
    else
        printf 'file://%s%s' "$(uname -n)" "${__resolved_path__}"
    fi
}

