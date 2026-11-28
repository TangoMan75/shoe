#!/bin/sh

## Check drivers installation
##
## @namespace recipes/tangoman.io/ci_cd
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
check_drivers() {
    _echo_info "$(_file_link "./vendor/bin/bdi") detect drivers\n"
    ./vendor/bin/bdi detect drivers
}

