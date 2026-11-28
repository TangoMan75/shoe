#!/bin/sh

## Create ".env.local" file
##
## @namespace recipes/rick_and_morty/install
## @requires cp
## @depends recipes/rick_and_morty/symfony/generate_app_secret.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes env
set_env() {
    __source__="$(_file_link ".env.${env}")"
    __destination__="$(_file_link ".env.local")"

    _echo_info "cp -f \"${__source__}\" ${__destination__}\n"
    cp -f ".env.${env}" .env.local

    generate_app_secret
}

