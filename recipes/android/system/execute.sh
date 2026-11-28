#!/bin/sh

## Execute script in phone
##
## @namespace recipes/android/system
## @requires adb realpath sh
## @depends src/shell/colors/_echo_info.sh
## @param {file} <input> (required) Path to the input file.
execute() {
    input=$(adb shell realpath "${input}")

    _echo_info "adb shell sh \"${input}\"\n"
    adb shell sh "${input}"
}

