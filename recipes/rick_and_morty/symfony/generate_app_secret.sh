#!/bin/sh

## Generate APP_SECRET
##
## @namespace recipes/rick_and_morty/symfony
## @requires openssl sed
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
generate_app_secret() {
    _check_installed openssl

    if [ -f .env.local ]; then
        __env__="$(_file_link ".env.local")"
        _echo_info "sed -i -r \"/APP_SECRET=/s/[a-z0-9]+/\$(openssl rand -hex 16)/\" \"${__env__}\"\n"
        sed -i -r "/APP_SECRET=/s/[a-z0-9]+/$(openssl rand -hex 16)/" ".env.local"
    fi
}

