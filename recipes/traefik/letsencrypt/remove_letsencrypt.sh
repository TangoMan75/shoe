#!/bin/sh

## Remove Let's Encrypt SSL Certificates
##
## @namespace recipes/traefik/letsencrypt
## @requires rm
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
remove_letsencrypt() {
    _echo_info "rm -f $(_file_link "./config/acme.json")\n"
    rm -f ./config/acme.json
}

