#!/bin/sh

## Generate migration script
##
## @namespace recipes/rick_and_morty/doctrine
## @requires diff
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes env
migration_diff() {
    __console__="$(_file_link "./bin/console")"

    _echo_info "${__console__} doctrine:migrations:diff --no-interaction --env \"${env}\"\n"
    ./bin/console doctrine:migrations:diff --no-interaction --env "${env}"
}

