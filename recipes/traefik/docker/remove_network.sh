#!/bin/sh

## Remove network
##
## @namespace recipes/traefik/docker
## @requires docker rm true
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/reflexion/_get_parameter.sh
## @depends src/shell/system/_check_installed.sh
## @option {str} <network> /^[a-z0-9_-]+$/ Traefik network.
remove_network() {
    _check_installed docker

    # command-line option takes precedence over environment variable
    if [ -n "${network}" ]; then
        TRAEFIK_NETWORK="${network}"
    fi

    # environment variable take precedence over config file
    if [ -z "${TRAEFIK_NETWORK}" ]; then
        TRAEFIK_NETWORK="$(_get_parameter .env TRAEFIK_NETWORK)"
    fi

    _echo_info "docker network rm \"${TRAEFIK_NETWORK}\" || true\n"
    docker network rm "${TRAEFIK_NETWORK}" || true
}

