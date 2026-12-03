#!/bin/sh

## Run tests in Ubuntu Docker container
##
## @namespace recipes/entrypoint/app
## @requires docker sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
## @depends src/shell/system/_pwd.sh
ubuntu() {
    _check_installed docker

    _docker_command='export DEBIAN_FRONTEND=noninteractive &&
        apt-get update &&
        apt-get install -y --no-install-recommends \
            bash bsdextrautils gawk git openssl python3 shellcheck &&
        sh entrypoint.sh tests'

    __pwd__="$(_file_link "$(_pwd)")"
    _echo_info "docker run --rm --volume=\"${__pwd__}:/home:ro\" --workdir=\"/home\" ubuntu sh -c \"${_docker_command}\"\n"
    docker run --rm --volume="$(_pwd):/home:ro" --workdir="/home" ubuntu sh -c "${_docker_command}"
}

