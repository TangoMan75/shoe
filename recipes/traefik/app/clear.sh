#!/bin/sh

## Clear logs
##
## @namespace recipes/traefik/app
## @requires rm true
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
clear() {
    _echo_info "rm -f $(_file_link "./logs")/*.log || true\n"
    rm -f ./logs/*.log || true
}

