#!/bin/sh

## Generate JWT keys (jwt bundle)
##
## @namespace recipes/tangoman.io/development
## @requires cut grep mkdir openssl rm
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
generate_jwt() {
    _echo_info "rm -rf $(_file_link "./config/jwt")\n"
    rm -rf ./config/jwt

    _echo_info "mkdir -p $(_file_link "./config/jwt")\n"
    mkdir -p ./config/jwt

    __env__="$(_file_link ".env")"
    __private__="$(_file_link "./config/jwt/private.pem")"
    __public__="$(_file_link "./config/jwt/public.pem")"

    _echo_info "grep ^JWT_PASSPHRASE ${__env__} | cut -f 2 -d= | openssl genpkey -out ${__private__} -pass stdin -aes256 -algorithm rsa -pkeyopt rsa_keygen_bits:4096\n"
    grep ^JWT_PASSPHRASE .env | cut -f 2 -d= | openssl genpkey -out ./config/jwt/private.pem -pass stdin -aes256 -algorithm rsa -pkeyopt rsa_keygen_bits:4096

    _echo_info "grep ^JWT_PASSPHRASE ${__env__} | cut -f 2 -d= | openssl pkey -in ${__private__} -passin stdin -out ${__public__} -pubout\n"
    grep ^JWT_PASSPHRASE .env | cut -f 2 -d= | openssl pkey -in ./config/jwt/private.pem -passin stdin -out ./config/jwt/public.pem -pubout
}

