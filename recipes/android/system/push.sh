#!/bin/sh

## Push file to sdcard
##
## @namespace recipes/android/system
## @requires adb realpath
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @param {file} <input> /^~?[a-zA-Z0-9/._-]+$/ (required) Path to the input file.
## @param {folder} <destination> /^~?[a-zA-Z0-9/._-]+$/ (default:"/data/media") The remote directory.
push() {
    if [ -z "${input}" ]; then
        _echo_error 'some mandatory parameter is missing\n'
        return 1
    fi

    if [ ! -f "${input}" ]; then
        _echo_error "file not found: \"${input}\"\n"
        return 1
    fi

    input="$(realpath "${input}")"

    _echo_info "adb push \"$(_file_link "${input}")\" \"${destination}\"\n"
    adb push "${input}" "${destination}"
}

