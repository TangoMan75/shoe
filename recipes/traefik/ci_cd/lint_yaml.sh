#!/bin/sh

## Sniff errors with yamllint
##
## @namespace recipes/traefik/ci_cd
## @requires find read sort yamllint
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
lint_yaml() {
    _check_installed yamllint

    # https://yamllint.readthedocs.io
    find . -type f -iregex '.+\.ya?ml' | sort -t '\0' -n | while read -r _file; do
        _echo_info "yamllint \"$(_file_link "${_file}")\"\n"
        yamllint "${_file}"
    done
}

