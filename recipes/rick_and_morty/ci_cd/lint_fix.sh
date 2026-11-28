#!/bin/sh

## Run linter (php-cs-fixer fix)
##
## @namespace recipes/rick_and_morty/ci_cd
## @requires php yes
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
lint_fix() {
    # PHP CS Fixer https://cs.symfony.com/doc/usage.html
    __php_cs_fixer__="$(_file_link "./vendor/bin/php-cs-fixer")"

    _echo_info "php -d memory-limit=-1 ${__php_cs_fixer__} fix --allow-risky=yes --verbose --show-progress=dots\n"
    php -d memory-limit=-1 ./vendor/bin/php-cs-fixer fix --allow-risky=yes --verbose --show-progress=dots
}

