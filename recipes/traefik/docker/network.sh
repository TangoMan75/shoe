#!/bin/sh

## Create network
##
## @namespace recipes/traefik/docker
## @requires docker read true yq
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_success.sh
## @depends src/shell/reflexion/_get_parameter.sh
## @depends src/shell/reflexion/_set_parameter.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
## @option {str} <network> /^[a-z0-9_-]+$/ Traefik network.
network() {
    _check_installed docker
    _check_installed yq

    # command-line option takes precedence over environment variable
    if [ -n "${network}" ]; then
        TRAEFIK_NETWORK="${network}"
    fi

    # environment variable take precedence over config file
    if [ -z "${TRAEFIK_NETWORK}" ]; then
        TRAEFIK_NETWORK="$(_get_parameter .env TRAEFIK_NETWORK)"
    fi

    # default fallback to user prompt
    if [ -z "${TRAEFIK_NETWORK}" ]; then
        _echo_success 'Enter traefik network name : [traefik] '
        user_prompt=''
        read -r user_prompt
        if [ -z "${user_prompt}" ]; then
            TRAEFIK_NETWORK=traefik
        else
            TRAEFIK_NETWORK="${user_prompt}"
        fi
    fi

    _set_parameter .env TRAEFIK_NETWORK "\"${TRAEFIK_NETWORK}\""

    _echo_info "docker network create \"${TRAEFIK_NETWORK}\" || true\n"
    docker network create "${TRAEFIK_NETWORK}" || true

    __compose__="$(_file_link "./compose.yaml")"

    _echo_info "TRAEFIK_NETWORK=\"${TRAEFIK_NETWORK}\" yq -i '.services[].networks = [strenv(TRAEFIK_NETWORK)]' \"${__compose__}\"\n"
    TRAEFIK_NETWORK="${TRAEFIK_NETWORK}" yq -i '.services[].networks = [strenv(TRAEFIK_NETWORK)]' "./compose.yaml"

    _echo_info "yq -i '.networks = null' \"${__compose__}\"\n"
    yq -i '.networks = null' "./compose.yaml"

    _echo_info "TRAEFIK_NETWORK=\"${TRAEFIK_NETWORK}\" yq -i '.networks.[strenv(TRAEFIK_NETWORK)].external = true' \"${__compose__}\"\n"
    TRAEFIK_NETWORK="${TRAEFIK_NETWORK}" yq -i '.networks.[strenv(TRAEFIK_NETWORK)].external = true' "./compose.yaml"
}

