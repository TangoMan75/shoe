#!/bin/sh

## Get container full name
##
## @namespace recipes/tangoman.io/docker
## @requires basename docker grep head ps pwd sed
## @depends src/shell/system/_check_installed.sh
## @option {str} <container> /^[A-Za-z0-9_-]+$/ The name of the docker container.
container_name() {
    _check_installed docker

    # if [ -z "${container}" ]; then
    #     _echo_error 'container name cannot be empty\n'
    #     return 1
    # fi

    # sed to remove forbidden characters
    _project_name=$(basename "$(pwd)" | sed 's/[^a-zA-Z0-9_-]//g')

    # get container names
    # shellcheck disable=SC2046
    docker inspect --format '{{slice .Name 1}}' $(docker ps --all --quiet) | grep "${_project_name}" | grep "${container}" | head -n1

    # get container names withg docker compose
    # docker compose ps --format '{{.Name}}' | grep "${_project_name}" | grep "${container}" | head -n1
}

