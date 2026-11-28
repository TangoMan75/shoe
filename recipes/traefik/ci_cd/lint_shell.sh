#!/bin/sh

## Sniff errors with shellcheck
##
## @namespace recipes/traefik/ci_cd
## @requires find shellcheck sort
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
lint_shell() {
    _check_installed shellcheck

    find . -type f -name '*.sh' | sort -t '\0' -n | while read -r _file
    do
        _echo_info "shellcheck \"$(_file_link "${_file}")\"\n"
        shellcheck "${_file}"
    done
}

