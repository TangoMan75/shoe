#!/bin/sh

## Get correct PHPUnit binary path
##
## @namespace src/shell/symfony
## @requires basename printf
## @depends src/shell/colors/_echo_error.sh
_phpunit() {
    if [ -f ./vendor/bin/phpunit ]; then
        printf '%s\n' ./vendor/bin/phpunit

        return 0
    fi

    if [ -f ./vendor/bin/simple-phpunit ]; then
        printf '%s\n' ./vendor/bin/simple-phpunit

        return 0
    fi

    if [ -f ./vendor/symfony/phpunit-bridge/bin/simple-phpunit ]; then
        printf '%s\n' './vendor/symfony/phpunit-bridge/bin/simple-phpunit'

        return 0
    fi

    if [ -f ./bin/phpunit ]; then
        printf '%s\n' './bin/phpunit'

        return 0
    fi

    _echo_error "\"$(basename "${0}")\" requires phpunit, try: 'composer install'\n"

    return 1
}

