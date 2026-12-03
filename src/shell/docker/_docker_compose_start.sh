#!/bin/sh

## Build and start container stack with docker compose
##
## @namespace src/shell/docker
## @requires realpath
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/docker/_docker_compose.sh
## @depends src/shell/strings/_file_link.sh
## @param {file} <FILE_PATH> The path to the compose.yaml file.
## @param {file} <ENV_FILE> The path to the env file.
_docker_compose_start() {
    if [ $# -gt 2 ]; then _echo_error "_docker_compose_start: too many arguments ($#)\n"; return 1; fi

    if [ $# -eq 2 ]; then
        if [ ! -f "$1" ]; then _echo_error "_docker_compose_start: \"$1\" file not found\n"; return 1; fi
        if [ ! -f "$2" ]; then _echo_error "_docker_compose_start: \"$2\" file not found\n"; return 1; fi
        set -- "$(realpath "$1")" "$(realpath "$2")"

        _echo_info "$(_docker_compose) --file \"$(_file_link "$1")\" --env-file \"$(_file_link "$2")\" up --detach --remove-orphans\n"
        $(_docker_compose) --file "$1" --env-file "$2" up --detach --remove-orphans

        return 0
    fi

    if [ $# -eq 1 ]; then
        if [ ! -f "$1" ]; then _echo_error "_docker_compose_start: \"$1\" file not found\n"; return 1; fi
        set -- "$(realpath "$1")"

        _echo_info "$(_docker_compose) --file \"$(_file_link "$1")\" up --detach --remove-orphans\n"
        $(_docker_compose) --file "$1" up --detach --remove-orphans

        return 0
    fi

    _echo_info "$(_docker_compose) up --detach --remove-orphans\n"
    $(_docker_compose) up --detach --remove-orphans
}

