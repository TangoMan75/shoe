#!/bin/bash

## Edit hosts with default text editor
##
## @namespace recipes/bash_aliases/network
## @requires sudo
## @depends src/shell/colors/_echo_danger.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes VISUAL
function hosts() {
    #--------------------------------------------------
    # Check default text editor
    #--------------------------------------------------

    if [ ! -x "${VISUAL}" ]; then
        _echo_danger "error: cannot open ${VISUAL}\n"
        return 1
    fi

    #--------------------------------------------------

    _echo_info "sudo \"${VISUAL}\" $(_file_link /etc/hosts)\n"
    sudo "${VISUAL}" /etc/hosts
}

