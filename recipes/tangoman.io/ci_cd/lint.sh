#!/bin/sh

## Run linter (sniff)
##
## @namespace recipes/tangoman.io/ci_cd
## @requires composer find php yes
## @depends src/shell/colors/_alert_secondary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
lint() {
    _alert_secondary 'check composer validity'
    _echo_info 'composer validate\n'
    composer validate

    _alert_secondary 'check local requirements'
    _echo_info "$(_file_link "./vendor/bin/requirements-checker")\n"
    ./vendor/bin/requirements-checker

    _alert_secondary 'check php files syntax'
    _echo_info "php -l -d memory-limit=-1 -d display_errors=0 \"...\"\n"
    find ./src ./tests -type f -name '*.php' | while read -r _file; do
        php -l -d memory-limit=-1 -d display_errors=0 "${_file}"
    done

    _alert_secondary 'PHP CS Fixer'
    # PHP CS Fixer https://cs.symfony.com/doc/usage.html
    __php_cs_fixer__="$(_file_link "./vendor/bin/php-cs-fixer")"
    _echo_info "${__php_cs_fixer__} fix --dry-run --diff --allow-risky=yes --verbose --show-progress=dots\n"
    ./vendor/bin/php-cs-fixer fix --dry-run --diff --allow-risky=yes --verbose --show-progress=dots

    _alert_secondary 'Console Lint Container'
    _echo_info "$(_file_link "./bin/console") lint:container\n"
    ./bin/console lint:container

    if [ -d ./templates ]; then
        _alert_secondary 'Console Lint Twig'
        __console__="$(_file_link "./bin/console")"
        __templates__="$(_file_link "./templates")"
        _echo_info "${__console__} lint:twig ${__templates__} --show-deprecations\n"
        ./bin/console lint:twig ./templates --show-deprecations
    fi

    _alert_secondary 'Console Lint Yaml'
    _echo_info "$(_file_link "./bin/console") lint:yaml $(_file_link "./config")\n"
    ./bin/console lint:yaml ./config

    if [ -d ./fixtures ]; then
        _alert_secondary 'Console Lint Yaml'
        _echo_info "$(_file_link "./bin/console") lint:yaml $(_file_link "./fixtures")\n"
        ./bin/console lint:yaml ./fixtures
    fi
}

