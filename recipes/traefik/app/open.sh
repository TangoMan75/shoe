#!/bin/sh

## Open all configured domains in default browser
##
## @namespace recipes/traefik/app
## @requires nohup
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_link.sh
## @depends src/shell/compatibility/_open.sh
## @depends src/shell/reflexion/_get_parameter.sh
open() {
    DOMAINS="$(_get_parameter .env DOMAINS)"

    for _domain in ${DOMAINS}; do
        __url__="$(_echo_link "https://${_domain}.localhost")"
        _echo_info "nohup \"$(_open)\" \"${__url__}\" >/dev/null 2>&1\n"
        nohup "$(_open)" "https://${_domain}.localhost" >/dev/null 2>&1
    done

    __url__="$(_echo_link "https://traefik.localhost/api/rawdata")"
    _echo_info "nohup \"$(_open)\" ${__url__} >/dev/null 2>&1\n"
    nohup "$(_open)" https://traefik.localhost/api/rawdata >/dev/null 2>&1
}

