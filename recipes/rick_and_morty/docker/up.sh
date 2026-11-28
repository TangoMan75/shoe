#!/bin/sh

## Create network, start container, composer install, import data, open in browser
##
## @namespace recipes/rick_and_morty/docker
## @requires basename docker open php sh
## @depends recipes/rick_and_morty/docker/build.sh
## @depends recipes/rick_and_morty/docker/network.sh
## @depends recipes/rick_and_morty/docker/open.sh
## @depends recipes/rick_and_morty/docker/start.sh
## @depends src/shell/colors/_alert_primary.sh
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes env
up() {
    _alert_primary "Spawning project with \"${env}\" environment"

    if [ -z "$(docker compose -v)" ]; then
        _echo_error "\"$(basename "${0}")\" requires docker compose plugin\n"
        return 1
    fi

    network
    build
    start

    __compose__="$(_file_link "./compose.${env}.yaml")"

    _echo_info "docker compose --file \"${__compose__}\" exec php sh -c \"sh entrypoint.sh install --env ${env}\"\n"
    docker compose --file "./compose.${env}.yaml" exec php sh -c "sh entrypoint.sh install --env ${env}"

    _echo_info "docker compose --file \"${__compose__}\" exec php sh -c \"sh entrypoint.sh import_data --env ${env}\"\n"
    docker compose --file "./compose.${env}.yaml" exec php sh -c "sh entrypoint.sh import_data --env ${env}"

    open
}

