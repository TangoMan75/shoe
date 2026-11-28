#!/bin/sh

## Restore traefik configuration
##
## @namespace recipes/traefik/app
## @requires cp
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes HOME
## @option {folder} <source> The backup folder.
restore() {
    if [ -z "${source}" ]; then
        destination=${HOME}/.tangoman75/traefik-partner/backup
    fi

    _echo_info "cp -rfvT \"$(_file_link "${source}")\" .\n"
    cp -rfvT "${source}" .
}

