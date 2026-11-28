#!/bin/sh

## Open in default browser
##
## @namespace recipes/groceries/app
## @requires nohup
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_link.sh
## @depends src/shell/compatibility/_open.sh
open() {
    __url__="$(_echo_link "https://tangoman75.github.io/groceries")"
    _echo_info "nohup $(_open) ${__url__} >/dev/null 2>&1\n"
    nohup "$(_open)" https://tangoman75.github.io/groceries >/dev/null 2>&1
}

