#!/bin/sh

## Load Alice fixtures
##
## @namespace recipes/tangoman.io/fixtures
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes env
alice() {
    __console__="$(_file_link "./bin/console")"

    _echo_info "${__console__} hautelook:fixtures:load --no-bundles --no-interaction --env \"${env}\"\n"
    ./bin/console hautelook:fixtures:load --no-bundles --no-interaction --env "${env}"
}

