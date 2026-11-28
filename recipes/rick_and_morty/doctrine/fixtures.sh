#!/bin/sh

## Load fixtures
##
## @namespace recipes/rick_and_morty/doctrine
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes env
fixtures() {
    __console__="$(_file_link "./bin/console")"

    _echo_info "${__console__} doctrine:fixtures:load --no-interaction --env \"${env}\"\n"
    ./bin/console doctrine:fixtures:load --no-interaction --env "${env}"
}

