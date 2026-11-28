#!/bin/sh

## Execute migration
##
## @namespace recipes/rick_and_morty/doctrine
## @requires true
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes env
migrate() {
    __console__="$(_file_link "./bin/console")"

    # following command prints SQL to be executed in the command line
    _echo_info "${__console__} doctrine:migrations:migrate --no-interaction --env \"${env}\"\n"
    ./bin/console doctrine:migrations:migrate --no-interaction --env "${env}"

    # following command will not break script execution on failure even with `-e` option enabled
    _echo_info "${__console__} doctrine:schema:validate --env \"${env}\" || true\n"
    ./bin/console doctrine:schema:validate --env "${env}" || true
}

