#!/bin/sh

## Remove given APK from connected device
##
## @namespace recipes/android/apk
## @depends src/shell/android/_remove_apk.sh
## @param <apk_name> /^[a-zA-Z0-9/._-]+$/ apk to remove from device.
## @flag <force> [-f|--force] Force remove without asking.
remove_apk() {
    _remove_apk "${apk_name}" "${force}"
}

