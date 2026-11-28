#!/bin/sh

## Scan shapecode cron
##
## @namespace recipes/tangoman.io/development
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes env
cron_scan() {
    __console__="$(_file_link "./bin/console")"

    _echo_info "${__console__} shapecode:cron:scan --env \"${env}\"\n"
    ./bin/console shapecode:cron:scan --env "${env}"
}

