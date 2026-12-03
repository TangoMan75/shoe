#!/bin/sh

## Downloads file with either curl or wget
##
## @namespace src/shell/network
## @requires curl dirname grep head mkdir wget
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_link.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_is_installed.sh
## @param {str} <URL> (required) The URL of the file to download.
## @param {file} <FILE_PATH> (required) The path to the output file.
_download() {
    if [ -z "$1" ]; then _echo_error '_download: some mandatory parameter is missing\n'; return 1; fi
    if [ $# -gt 2 ]; then _echo_error "_download: too many arguments ($#)\n"; return 1; fi

    # Without a destination the download used to land on "$0", that is on
    # the running script itself.
    if [ -z "$2" ]; then
        _echo_error '_download: some mandatory parameter is missing\n'

        return 1
    fi

    # create destination folder
    __folder__="$(dirname "$2")"
    if [ ! -d "${__folder__}" ]; then
        _echo_info "mkdir -p \"$(_file_link "${__folder__}")\"\n"
        mkdir -p "${__folder__}"
    fi

    # The URL and the destination are linked once: both traces repeat them.
    __url__="$(_echo_link "$1")"
    __destination__="$(_file_link "$2")"

    if _is_installed curl; then
        _echo_info "curl -sSLf \"${__url__}\" -o \"${__destination__}\"\n"
        curl -sSLf "$1" -o "$2"

    elif _is_installed wget; then
        _echo_info "wget -q \"${__url__}\" -O \"${__destination__}\"\n"
        wget -q "$1" -O "$2"

    else
        _echo_error 'Neither curl nor wget is available for downloading files.\n'

        return 1
    fi

    # Check if the downloaded file is valid (not empty and not an HTML error page)
    if [ ! -s "$2" ] || head -n 1 "$2" | grep -q "<!DOCTYPE html>"; then
        _echo_error 'Downloaded file is invalid or not found.\n'

        return 1
    fi
}

