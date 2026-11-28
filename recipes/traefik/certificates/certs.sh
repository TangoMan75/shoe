#!/bin/sh

## Install local SSL certificates
##
## @namespace recipes/traefik/certificates
## @requires mkcert yq
## @depends recipes/traefik/certificates/print_domains.sh
## @depends src/shell/colors/_echo_danger.sh
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/reflexion/_get_parameter.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
## @assumes env
certs() {
    _check_installed mkcert
    _check_installed yq

    if [ "${env}" = prod ]; then
        _echo_error 'This command should not be executed in production environement!\n'

        return 0
    fi

    if [ ! -f ./config/dynamic/dynamic.yaml ]; then
        _echo_danger "error: \"./config/dynamic/dynamic.yaml\" file not found\n"
        return 1
    fi

    __dynamic__="$(_file_link "./config/dynamic/dynamic.yaml")"

    _echo_info "yq -i '.tls.certificates[0].certFile = \"/etc/traefik/certs/cert.pem\"' ${__dynamic__}\n"
    yq -i '.tls.certificates[0].certFile = "/etc/traefik/certs/cert.pem"' ./config/dynamic/dynamic.yaml

    _echo_info "yq -i '.tls.certificates[0].keyFile = \"/etc/traefik/certs/key.pem\"' ${__dynamic__}\n"
    yq -i '.tls.certificates[0].keyFile = "/etc/traefik/certs/key.pem"' ./config/dynamic/dynamic.yaml

    DOMAINS="$(_get_parameter .env DOMAINS)"
    _install=''
    for _domain in ${DOMAINS}; do
        _install="${_install} ${_domain}.localhost *.${_domain}.localhost"
    done

    __key__="$(_file_link "./certs/key.pem")"
    __cert__="$(_file_link "./certs/cert.pem")"

    _echo_info "mkcert -key-file ${__key__} -cert-file ${__cert__} ${_install}\n"
    # shellcheck disable=SC2086
    mkcert -key-file ./certs/key.pem -cert-file ./certs/cert.pem ${_install}

    _echo_info 'mkcert -install\n'
    mkcert -install

    print_domains
}

