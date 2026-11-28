#!/bin/sh

## Run integration tests
##
## @namespace recipes/tangoman.io/ci_cd
## @requires php
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/symfony/_phpunit.sh
## @option {path} <file> /^~?[a-zA-Z0-9.\/_-]+$/ File to test.
tests_integration() {
    # force test environment
    env='test'

    if [ "${file}" ]; then
        __file__="$(_file_link "${file}")"
        _echo_info "php -d memory-limit=-1 \"$(_phpunit)\" --stop-on-failure --testdox --testdox \"${__file__}\"\n"
        php -d memory-limit=-1 "$(_phpunit)" --stop-on-failure --testdox --testdox "${file}"
        return 0
    fi

    __folder__="$(_file_link "tests/Integration")"

    _echo_info "php -d memory-limit=-1 \"$(_phpunit)\" --stop-on-failure --testdox ${__folder__}\n"
    php -d memory-limit=-1 "$(_phpunit)" --stop-on-failure --testdox tests/Integration
}

