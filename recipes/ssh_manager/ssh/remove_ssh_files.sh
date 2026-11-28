#!/bin/sh

## Remove ssh files
##
## @namespace recipes/ssh_manager/ssh
## @requires mkdir rm
## @depends src/shell/colors/_alert_danger.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/prompts/_yes_no.sh
## @depends src/shell/strings/_file_link.sh
## @assumes HOME
remove_ssh_files() {
    _alert_danger 'remove ssh files'

    if [ -d "${HOME}/.ssh" ]; then
        if ! _yes_no "Are you sure you want to remove \"${HOME}/.ssh\" folder?"; then
            _echo_warning 'operation canceled\n'

            return 1
        fi
    fi

    _echo_info "rm -rf \"$(_file_link "${HOME}/.ssh")\"\n"
    rm -rf "${HOME}/.ssh"

    _echo_info "mkdir -p \"$(_file_link "${HOME}/.ssh")\"\n"
    mkdir -p "${HOME}/.ssh"
}

