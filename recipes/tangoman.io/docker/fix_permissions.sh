#!/bin/sh

## Fix permission issue (777 hack)
##
## @namespace recipes/tangoman.io/docker
## @requires chmod mkdir
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/system/_check_installed.sh
fix_permissions() {
    _check_installed mkdir
    _check_installed chmod

    for _folder in \
        ./assets \
        ./certs \
        ./drivers \
        ./logs \
        ./migrations \
        ./public \
        ./var \
        ./var/cache \
        ./var/log \
        ./vendor \
        ./volumes \
    ; do
        if [ ! -d "${_folder}" ]; then
            _echo_info "mkdir \"${_folder}\"\n"
            mkdir "${_folder}"
        fi

        _echo_info "chmod -R 777 \"${_folder}\"\n"
        chmod -R 777 "${_folder}"
    done
}

