#!/bin/sh

## Backup ssh
##
## @namespace recipes/ssh_manager/backup
## @requires cp find
## @depends recipes/ssh_manager/_create_backup_dir.sh
## @depends src/shell/colors/_alert_primary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/strings/_file_link.sh
## @assumes HOME
backup_ssh() {
    _alert_primary 'backup ssh'

    if [ ! -d "${HOME}/.ssh" ]; then
        _echo_warning "error: \"${HOME}/.ssh/\" folder not found\n"

        return 0
    fi

    set -- "$(_create_backup_dir .ssh)"

    # copy every entry, but skip sockets and other special files
    __source__="$(_file_link "${HOME}/.ssh")"
    __destination__="$(_file_link "$1")"
    _echo_info "find \"${__source__}\" -mindepth 1 -maxdepth 1 ! -type s -exec cp -Rfv {} \"${__destination__}\" \\;\n"
    find "${HOME}/.ssh" -mindepth 1 -maxdepth 1 ! -type s -exec cp -Rfv {} "$1" \;
}

