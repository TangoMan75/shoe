#!/bin/sh

## Serve given local directory with Python 3
##
## @namespace src/shell/network
## @requires python3 realpath
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
## @param {folder} <DOCROOT> (required) The path to the root directory.
## @param {str} <IP> (default:"127.0.0.1") Target IP address or domain.
## @param {int} <PORT> /^[0-9]{1,5}$/ (default:"8080") Destination port.
_py_serve() {
    _check_installed python3

    if [ -z "$1" ]; then _echo_error '_py_serve: some mandatory parameter is missing\n'; return 1; fi
    if [ $# -gt 3 ]; then _echo_error "_py_serve: too many arguments ($#)\n"; return 1; fi

    if [ ! -d "$1" ]; then _echo_error "_py_serve: \"$1\" folder not found\n"; return 1; fi

    set -- "$(realpath "$1")" "${2:-127.0.0.1}" "${3:-8080}"

    __docroot__="$(_file_link "$1")"

    _echo_info "python3 -m http.server --directory \"${__docroot__}\" --bind \"$2\" \"$3\"\n"
    python3 -m http.server --directory "$1" --bind "$2" "$3"
}

