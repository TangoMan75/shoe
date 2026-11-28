#!/bin/sh

## Set Let's Encrypt email
##
## @namespace recipes/traefik/letsencrypt
## @requires read yq
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_success.sh
## @depends src/shell/reflexion/_get_parameter.sh
## @depends src/shell/reflexion/_set_parameter.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
## @option {str} <email> /^.+@.+\\..+$/ Let's Encrypt email.
email() {
    _check_installed yq

    # command-line option takes precedence over environment variable
    if [ -n "${email}" ]; then
        TRAEFIK_EMAIL="${email}"
    fi

    # environment variable take precedence over config file
    if [ -z "${TRAEFIK_EMAIL}" ]; then
        TRAEFIK_EMAIL="$(_get_parameter .env TRAEFIK_EMAIL)"
    fi

    # default fallback to user prompt
    while [ -z "${TRAEFIK_EMAIL}" ]; do
        _echo_success "Enter let's encrypt email (eg: admin@yopmail.com): "
        read -r TRAEFIK_EMAIL
    done

    _set_parameter .env TRAEFIK_EMAIL "\"${TRAEFIK_EMAIL}\""

    __traefik__="$(_file_link "./config/traefik.yaml")"

    _echo_info "TRAEFIK_EMAIL=\"${TRAEFIK_EMAIL}\" yq -i '.certificatesResolvers.letsencrypt.acme.email = strenv(TRAEFIK_EMAIL)' ${__traefik__}\n"
    TRAEFIK_EMAIL="${TRAEFIK_EMAIL}" yq -i '.certificatesResolvers.letsencrypt.acme.email = strenv(TRAEFIK_EMAIL)' ./config/traefik.yaml
}

