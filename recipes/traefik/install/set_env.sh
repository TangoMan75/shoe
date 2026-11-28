#!/bin/sh

## Set dev or prod configuration
##
## @namespace recipes/traefik/install
## @requires cp false true
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/prompts/_yes_no.sh
## @depends src/shell/strings/_file_link.sh
## @assumes env
set_env() {
    _overwrite=false
    if [ -f "./.env" ] || [ -f "./compose.yaml" ] || [ -f "./config/traefik.yaml" ] || [ -f "./config/dynamic/dynamic.yaml" ]; then
        if _yes_no 'Config file(s) already present, reset traefik ?'; then
            _overwrite=true
        fi
    fi

    if [ -f "./.env" ] && [ "${_overwrite}" = false ]; then
        _echo_warning "file \"./.env\" already present: skipping\n"
    else
        __source__="$(_file_link "./.env.${env}.dist")"
        __destination__="$(_file_link "./.env")"
        _echo_info "cp -f \"${__source__}\" ${__destination__}\n"
        cp -f "./.env.${env}.dist" ./.env
    fi

    if [ -f "./compose.yaml" ] && [ "${_overwrite}" = false ]; then
        _echo_warning "file \"./compose.yaml\" already present: skipping\n"
    else
        __source__="$(_file_link "./compose.${env}.yaml")"
        __destination__="$(_file_link "./compose.yaml")"
        _echo_info "cp -f \"${__source__}\" ${__destination__}\n"
        cp -f "./compose.${env}.yaml" ./compose.yaml
    fi

    if [ -f "./config/traefik.yaml" ] && [ "${_overwrite}" = false ]; then
        _echo_warning "file \"./config/traefik.yaml\" already present: skipping\n"
    else
        __source__="$(_file_link "./config/traefik.${env}.yaml")"
        __destination__="$(_file_link "./config/traefik.yaml")"
        _echo_info "cp -f \"${__source__}\" ${__destination__}\n"
        cp -f "./config/traefik.${env}.yaml" ./config/traefik.yaml
    fi

    if [ -f "./config/dynamic/dynamic.yaml" ] && [ "${_overwrite}" = false ]; then
        _echo_warning "file \"./config/dynamic/dynamic.yaml\" already present: skipping\n"
    else
        __source__="$(_file_link "./config/dynamic.${env}.yaml")"
        __destination__="$(_file_link "./config/dynamic/dynamic.yaml")"
        _echo_info "cp -f \"${__source__}\" ${__destination__}\n"
        cp -f "./config/dynamic.${env}.yaml" ./config/dynamic/dynamic.yaml
    fi
}

