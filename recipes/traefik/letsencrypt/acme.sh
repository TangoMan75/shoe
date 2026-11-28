#!/bin/sh

## Create empty Let's Encrypt acme.json file
##
## @namespace recipes/traefik/letsencrypt
## @requires chmod touch
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
acme() {
    _echo_info "touch $(_file_link "./config/acme.json")\n"
    touch ./config/acme.json

    _echo_info "chmod 600 $(_file_link "./config/acme.json")\n"
    chmod 600 ./config/acme.json
}

