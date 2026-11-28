#!/bin/sh

## Generate schema from yaml (api-platform)
##
## @namespace recipes/tangoman.io/database
## @requires php
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @option {folder} <destination> (default:"src/") The destination folder.
generate_schema() {
    if [ -f ./vendor/bin/schema ]; then
        _echo_info "php -d memory-limit=-1 ./vendor/bin/schema generate \"${destination}\" ./config/schema.yaml\n"
        php -d memory-limit=-1 ./vendor/bin/schema generate "${destination}" ./config/schema.yaml

        return 0
    fi

    if [ -x "$(command -v schema.phar)" ]; then
        _echo_info "schema.phar generate \"${destination}\" ./config/schema.yaml\n"
        schema.phar generate "${destination}" ./config/schema.yaml

        return 0
    fi

    _echo_error 'schema-generator executable not found\n'
    return 1
}

