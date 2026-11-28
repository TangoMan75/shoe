#!/bin/sh

## Create database
##
## @namespace recipes/rick_and_morty/doctrine
## @requires true
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes env
create_db() {
    __console__="$(_file_link "./bin/console")"

    # following command will not break script execution on failure even with `-e` option enabled
    _echo_info "${__console__} doctrine:database:create --env \"${env}\" || true\n"
    ./bin/console doctrine:database:create --env "${env}" || true
}

