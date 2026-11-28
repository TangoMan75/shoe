#!/bin/sh

## Generate schema from yaml (api-platform)
##
## @namespace recipes/rick_and_morty/development
## @requires php
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_pwd.sh
generate_schema() {
    if [ -f ./vendor/bin/schema ]; then
        __schema__="$(_file_link "./vendor/bin/schema")"
        __source__="$(_file_link "$(_pwd)/src/")"
        __config__="$(_file_link "./config/schema.yaml")"
        _echo_info "php -d memory-limit=-1 ${__schema__} generate \"${__source__}\" ${__config__}\n"
        php -d memory-limit=-1 ./vendor/bin/schema generate "$(_pwd)/src/" ./config/schema.yaml

        return 0
    fi

    if [ -x "$(command -v schema.phar)" ]; then
        __source__="$(_file_link "$(_pwd)/src/")"
        __config__="$(_file_link "./config/schema.yaml")"
        _echo_info "schema.phar generate \"${__source__}\" ${__config__}\n"
        schema.phar generate "$(_pwd)/src/" ./config/schema.yaml

        return 0
    fi

    _echo_error 'schema-generator executable not found\n'
    return 1
}

