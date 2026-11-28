#!/bin/sh

## Serve locally with PHP or symfony-cli
##
## @namespace recipes/rick_and_morty/development
## @requires php symfony
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
## @assumes port
serve() {
    if _check_installed symfony; then
        _echo_info "symfony serve --port=\"${port}\" --no-tls\n"
        symfony serve --port="${port}" --no-tls
    else
        __docroot__="$(_file_link "./public")"
        _echo_info "php -d memory-limit=-1 -S \"127.0.0.1:${port}\" -t ${__docroot__}\n"
        php -d memory-limit=-1 -S "127.0.0.1:${port}" -t ./public
    fi
}

