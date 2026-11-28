#!/bin/sh

## Remove ".env.local" and ".env.dev.local" files
##
## @namespace recipes/rick_and_morty/install
## @requires rm
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
rm_env() {
    _echo_info "rm -f $(_file_link ".env.local")\n"
    rm -f .env.local

    _echo_info "rm -f $(_file_link ".env.dev.local")\n"
    rm -f .env.dev.local
}

