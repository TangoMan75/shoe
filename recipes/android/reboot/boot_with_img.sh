#!/bin/sh

## Boot to given image temporarily
##
## @namespace recipes/android/reboot
## @depends src/shell/android/_reboot_with_img.sh
## @param {file} <input> /^~?[a-zA-Z0-9/._-]+$/ (required) The path to the input file.
boot_with_img() {
    _reboot_with_img "${input}"
}

