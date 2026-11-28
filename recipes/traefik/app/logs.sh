#!/bin/sh

## Show traefik error log
##
## @namespace recipes/traefik/app
## @requires tail
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
logs() {
    _echo_info "tail -n 50 -f $(_file_link "./logs/error.log")\n"
    tail -n 50 -f ./logs/error.log
}

