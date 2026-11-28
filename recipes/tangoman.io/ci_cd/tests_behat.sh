#!/bin/sh

## Run behat tests
##
## @namespace recipes/tangoman.io/ci_cd
## @requires php
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
tests_behat() {
    # force test environment
    env='test'

    __behat__="$(_file_link "./vendor/bin/behat")"

    _echo_info "php -d memory-limit=-1 ${__behat__} --format=progress\n"
    php -d memory-limit=-1 ./vendor/bin/behat --format=progress
}

