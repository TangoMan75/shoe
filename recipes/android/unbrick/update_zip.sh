#!/bin/sh

## Flash all partitions from an update.zip package
##
## @namespace recipes/android/unbrick
## @requires fastboot realpath
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @param {file} <input> /^~?[a-zA-Z0-9/._-]+$/ (required) Path to the input file.
update_zip() {
    if [ -z "${input}" ]; then
        _echo_error 'some mandatory parameter is missing\n'
        return 1
    fi

    if [ ! -f "${input}" ]; then
        _echo_error "file not found: \"${input}\"\n"
        return 1
    fi

    input=$(realpath "${input}")

    _echo_info "fastboot update \"$(_file_link "${input}")\"\n"
    fastboot update "${input}"
}

