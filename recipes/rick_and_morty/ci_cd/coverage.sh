#!/bin/sh

## Output test coverage (phpunit)
##
## @namespace recipes/rick_and_morty/ci_cd
## @requires php
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/symfony/_phpunit.sh
coverage() {
    __coverage__="$(_file_link "./coverage")"

    _echo_info "XDEBUG_MODE=coverage php -d memory-limit=-1 \"$(_phpunit)\" --coverage-html ${__coverage__}\n"
    XDEBUG_MODE=coverage php -d memory-limit=-1 "$(_phpunit)" --coverage-html ./coverage
}

