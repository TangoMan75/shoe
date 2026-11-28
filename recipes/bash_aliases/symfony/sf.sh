#!/bin/bash

## Returns appropriate symfony console location
##
## @namespace recipes/bash_aliases/symfony
## @requires php
## @depends src/shell/colors/_echo_danger.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @param {str} <console_arguments> (default:"") Arguments passed to the symfony console command.
function sf() {
    #--------------------------------------------------
    # Check php installation
    #--------------------------------------------------

    if [ ! -x "$(command -v php)" ]; then
        _echo_danger 'error: php required, enter: "sudo apt-get install -y php" to install\n'
        return 1
    fi

    #--------------------------------------------------

    if [ -x ./app/console ]; then
        _echo_info "php -d memory-limit=-1 $(_file_link ./app/console) \"$*\"\n"
        php -d memory-limit=-1 ./app/console "$@"

    elif [ -x ./bin/console ]; then
        _echo_info "php -d memory-limit=-1 $(_file_link ./bin/console) \"$*\"\n"
        php -d memory-limit=-1 ./bin/console "$@"
    else
        _echo_danger 'error: no symfony console executable found\n'
        return 1
    fi
}

