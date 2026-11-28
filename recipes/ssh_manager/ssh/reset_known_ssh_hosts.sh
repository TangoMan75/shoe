#!/bin/sh

## Reset known_ssh_hosts
##
## @namespace recipes/ssh_manager/ssh
## @requires echo
## @depends src/shell/colors/_alert_danger.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/prompts/_yes_no.sh
## @depends src/shell/strings/_file_link.sh
## @assumes HOME
reset_known_ssh_hosts() {
    _alert_danger 'reset known_ssh_hosts'

    if ! _yes_no 'Are you sure you want to remove known_ssh_hosts?'; then
        _echo_warning 'operation canceled\n'

        return 1
    fi

    _echo_info "echo > \"$(_file_link "${HOME}/.ssh/known_ssh_hosts")\"\n"
    echo > "${HOME}/.ssh/known_ssh_hosts"
}

