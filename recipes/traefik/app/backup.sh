#!/bin/sh

## Backup traefik configuration
##
## @namespace recipes/traefik/app
## @requires cp mkdir true
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes HOME
## @option {folder} <destination> The backup folder.
backup() {
    if [ -z "${destination}" ]; then
        destination=${HOME}/.tangoman75/traefik-partner/backup
    fi

    _echo_info "mkdir -p \"$(_file_link "${destination}/config")\"\n"
    mkdir -p "${destination}/config"

    for _file in \
        .env \
        compose.yaml \
    ; do
        __source__="$(_file_link "./${_file}")"
        __destination__="$(_file_link "${destination}")"
        _echo_info "cp \"${__source__}\" \"${__destination__}\" || true\n"
        cp "./${_file}" "${destination}" || true
    done

    for _file in \
        acme.json \
        traefik.yaml \
    ; do
        __source__="$(_file_link "./config/${_file}")"
        __destination__="$(_file_link "${destination}/config")"
        _echo_info "cp \"${__source__}\" \"${__destination__}\" || true\n"
        cp "./config/${_file}" "${destination}/config" || true
    done
}

