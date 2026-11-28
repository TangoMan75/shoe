#!/bin/sh

## Restore ssh files
##
## @namespace recipes/ssh_manager/ssh
## @requires cp mkdir
## @depends recipes/ssh_manager/_get_latest_backup_dir.sh
## @depends src/shell/colors/_alert_secondary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/strings/_file_link.sh
## @assumes HOME
restore_ssh_files() {
    _alert_secondary 'Restore ssh files'

    set -- "$(_get_latest_backup_dir)/.ssh"

    if [ ! -d "$1" ]; then
        _echo_warning "error: \"$1\" folder not found\n"

        return 0
    fi

    _echo_info "mkdir -p \"$(_file_link "${HOME}/.ssh")\"\n"
    mkdir -p "${HOME}/.ssh"

    # Merge the backup into ~/.ssh instead of replacing the folder. This
    # keeps unrelated files (known_hosts, extra keys, sockets, ...) and
    # avoids triggering the gcr-ssh-agent file tracker crash.
    __source__="$(_file_link "$1")"
    __destination__="$(_file_link "${HOME}/.ssh")"
    _echo_info "cp -RfvT \"${__source__}\" \"${__destination__}\"\n"
    cp -RfvT "$1" "${HOME}/.ssh"
}

