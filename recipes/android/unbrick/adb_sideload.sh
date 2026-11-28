#!/bin/sh

## Sideload given full OTA package to connected device
##
## @namespace recipes/android/unbrick
## @depends src/shell/android/_adb_sideload.sh
## @param {file} <input> /^~?[a-zA-Z0-9/._-]+$/ (required) Path to the input file.
adb_sideload() {
    _adb_sideload "${input}"
}

