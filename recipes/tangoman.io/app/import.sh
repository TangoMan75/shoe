#!/bin/sh

## Import data
##
## Imports MUST run in a specific order to avoid "UNIQUE Integrity constraint violation"
##
## @namespace recipes/tangoman.io/app
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/symfony/_console.sh
## @assumes env
import() {
    for _item in \
        categories \
        organizations \
        people \
        skills \
        certificates \
        experiences \
        portfolio_items \
        study \
    ; do
        if [ -f "./assets/imports/${_item}.json" ]; then

            __file__="$(_file_link "${_item}.json")"
            _echo_info "$(_console) app:import -f \"${__file__}\" --env \"${env}\"\n"
            $(_console) app:import -f "${_item}.json" --env "${env}"

        elif [ -f "./assets/imports/${_item}.csv" ]; then

            __file__="$(_file_link "${_item}.csv")"
            _echo_info "$(_console) app:import -f \"${__file__}\" --env \"${env}\"\n"
            $(_console) app:import -f "${_item}.csv" --env "${env}"
        fi
    done

    __file__="$(_file_link "diplomas.csv")"
    _echo_info "$(_console) app:import -f ${__file__} -x certificate:csv --env \"${env}\"\n"
    $(_console) app:import -f diplomas.csv -x certificate:csv --env "${env}"
}

