#!/bin/sh

## Remove local SSL certificates
##
## @namespace recipes/tangoman.io/network
## @requires mkcert rm
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
certificates_remove() {
    _check_installed mkcert

    _echo_info "rm -f $(_file_link "./certs/local-key.pem")\n"
    rm -f ./certs/local-key.pem

    _echo_info "rm -f $(_file_link "./certs/local-cert.pem")\n"
    rm -f ./certs/local-cert.pem

    _echo_info 'mkcert -uninstall\n'
    mkcert -uninstall
}

