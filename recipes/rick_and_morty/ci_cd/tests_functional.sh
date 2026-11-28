#!/bin/sh

## Run functional tests
##
## @namespace recipes/rick_and_morty/ci_cd
## @requires php
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/symfony/_phpunit.sh
## @assumes file
tests_functional() {
    # force test environment
    env='test'

    if [ "${file}" ]; then
        __file__="$(_file_link "${file}")"
        _echo_info "php -d memory-limit=-1 \"$(_phpunit)\" --stop-on-failure --testdox --testdox \"${__file__}\"\n"
        php -d memory-limit=-1 "$(_phpunit)" --stop-on-failure --testdox --testdox "${file}"
        return 0
    fi

    __folder__="$(_file_link "tests/Functional")"

    _echo_info "php -d memory-limit=-1 \"$(_phpunit)\" --stop-on-failure --testdox ${__folder__}\n"
    php -d memory-limit=-1 "$(_phpunit)" --stop-on-failure --testdox tests/Functional
}

