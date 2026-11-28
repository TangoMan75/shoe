#!/bin/sh

## Install local SSL certificates
##
## @namespace recipes/tangoman.io/network
## @requires mkcert mkdir
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
certificates() {
    _check_installed mkcert

    if [ ! -d ./certs ]; then
        _echo_info "mkdir $(_file_link "certs")\n"
        mkdir certs
    fi

    _install=''
    for domain in \
        tangoman \
        maildev \
        phpmyadmin \
        traefik \
    ; do
        _install="${_install} ${domain}.localhost *.${domain}.localhost"
    done

    if [ ! -f ./certs/local-key.pem ] && [ ! -f ./certs/local-cert.pem ]; then
        __key__="$(_file_link "./certs/local-key.pem")"
        __cert__="$(_file_link "./certs/local-cert.pem")"
        _echo_info "mkcert -key-file ${__key__} -cert-file ${__cert__} ${_install}\n"
        # shellcheck disable=SC2086
        mkcert -key-file ./certs/local-key.pem -cert-file ./certs/local-cert.pem ${_install}

        _echo_info 'mkcert -install\n'
        mkcert -install
    fi
}

