#!/bin/sh

## Run code analysis with PHPStan
##
## @namespace recipes/tangoman.io/ci_cd
## @requires php
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
lint_phpstan() {
    __phpstan__="$(_file_link "./vendor/bin/phpstan")"

    _echo_info "php -d memory-limit=-1 ${__phpstan__} analyse -l 0 $(_file_link "./src") $(_file_link "./tests")\n"
    php -d memory-limit=-1 ./vendor/bin/phpstan analyse -l 0 ./src ./tests
}

