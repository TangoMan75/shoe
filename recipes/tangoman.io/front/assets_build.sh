#!/bin/sh

## Build Sass and compiled assets
##
## @namespace recipes/tangoman.io/front
## @requires php
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes env
assets_build() {
    __console__="$(_file_link "bin/console")"

    _echo_info "php ${__console__} sass:build --env=\"${env}\"\n"
    php bin/console sass:build --env="${env}"

    if [ "${env}" = prod ]; then
        _echo_info "php ${__console__} asset-map:compile --env=\"${env}\"\n"
        php bin/console asset-map:compile --env="${env}"
    fi
}

