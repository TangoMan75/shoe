#!/bin/sh

## Uninstall
##
## @namespace recipes/datadome/install
## @requires rm
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/docker/_docker_compose_stop.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/symfony/_db_drop.sh
## @assumes env
uninstall() {
    _db_drop "${env}"
    _docker_compose_stop
    for _file in \
        ./var/*.db \
        .env.dev.local \
        .env.local \
        .env.prod.local \
        .php-cs-fixer.cache \
        .php_cs.cache \
        .phpcs-cache \
        .phpunit.result.cache \
    ; do
        _echo_info "rm -f \"$(_file_link "${_file}")\"\n"
        rm -f "${_file}"
    done

    for _folder in \
        ./bin/.phpunit \
        ./coverage \
        ./logs/* \
        ./node_modules \
        ./public/bundles \
        ./var/cache \
        ./var/log \
        ./vendor \
        ./volumes/postgres_data \
    ; do
        _echo_info "rm -rf \"$(_file_link "${_folder}")\"\n"
        rm -rf "${_folder}"
    done
}

