#!/bin/sh

## Install VLC plugin
##
## @namespace recipes/delete_current_playing_title
## @requires cp
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes destination file
install() {
    __source__="$(_file_link "${file}")"
    __destination__="$(_file_link "${destination}")"
    _echo_info "cp \"${__source__}\" \"${__destination__}\"\n"
    cp "${file}" "${destination}"
}

