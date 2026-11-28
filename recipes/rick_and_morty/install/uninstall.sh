#!/bin/sh

## Uninstall
##
## @namespace recipes/rick_and_morty/install
## @requires rm true
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes force
uninstall() {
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

    if [ "${force}" = true ]; then
        _echo_info "rm -f $(_file_link "composer.lock")\n"
        rm -f composer.lock

        _echo_info "rm -f $(_file_link "symfony.lock")\n"
        rm -f symfony.lock
    fi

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

