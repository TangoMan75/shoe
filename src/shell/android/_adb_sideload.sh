#!/bin/sh

## Sideload given full OTA package to connected device
##
## @namespace src/shell/android
## @requires adb realpath
## @depends src/shell/android/_is_device_connected_with_adb.sh
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @param {file} <FILE_PATH> (required) The path to the input file.
_adb_sideload() {
    if ! _is_device_connected_with_adb; then
        _echo_error 'device not found\n'

        return 1
    fi

    if [ -z "$1" ]; then _echo_error '_adb_sideload: some mandatory parameter is missing\n'; return 1; fi
    if [ $# -gt 1 ]; then _echo_error "_adb_sideload: too many arguments ($#)\n"; return 1; fi

    if [ ! -f "$1" ]; then _echo_error "_adb_sideload: \"$1\" file not found\n"; return 1; fi

    set -- "$(realpath "$1")"

    _echo_info "adb sideload \"$(_file_link "$1")\"\n"
    adb sideload "$1"
}

