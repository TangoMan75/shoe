#!/bin/sh

## Uninstall app
##
## @namespace recipes/calculatrice-salaire-net/install
## @requires rm
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
uninstall() {
    _echo_info "rm -rf $(_file_link "node_modules")\n"
    rm -rf node_modules

    _echo_info "rm -rf $(_file_link "dist")\n"
    rm -rf dist
}

