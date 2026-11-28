#!/bin/sh

## Install apks from input folder
##
## @namespace recipes/android/apk
## @requires find realpath sort true
## @depends src/shell/android/_install_apk.sh
## @depends src/shell/colors/_echo_error.sh
## @param {path} <input> /^~?[a-zA-Z0-9/._-]+$/ (required) The path to the input file or folder.
install() {
    if [ -z "${input}" ]; then _echo_error 'some mandatory parameter is missing\n'; return 1; fi

    input="$(realpath "${input}")"

    if [ -f "${input}" ]; then
        _install_apk "${input}" true

        return 0
    fi

    if [ ! -d "${input}" ]; then
        _echo_error "invalid source\n"

        return 1
    fi

    find "${input}" -type f -name '*.apk' | sort -t '\0' -n | while read -r apk
    do
        _install_apk "${apk}" true
    done
}

