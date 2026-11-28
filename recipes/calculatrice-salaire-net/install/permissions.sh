#!/bin/sh

## Fix permissions
##
## @namespace recipes/calculatrice-salaire-net/install
## @requires chown sudo
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes USER
permissions() {
    _echo_info "sudo chown \"${USER}:${USER}\" -R $(_file_link "./dist")\n"
    sudo chown "${USER}:${USER}" -R ./dist
}

