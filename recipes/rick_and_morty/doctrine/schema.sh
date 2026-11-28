#!/bin/sh

## Create schema with Doctrine
##
## @namespace recipes/rick_and_morty/doctrine
## @requires true
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes env
schema() {
    __console__="$(_file_link "./bin/console")"

    # following command prints SQL to be executed in the terminal
    _echo_info "${__console__} doctrine:schema:create --dump-sql --env \"${env}\"\n"
    ./bin/console doctrine:schema:create --dump-sql --env "${env}"

    # following command will not break script execution on failure even with `-e` option enabled
    _echo_info "${__console__} doctrine:schema:create --env \"${env}\" || true\n"
    ./bin/console doctrine:schema:create --env "${env}" || true
}

