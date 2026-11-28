#!/bin/sh

## Backup gpg
##
## @namespace recipes/ssh_manager/backup
## @requires cp find
## @depends recipes/ssh_manager/_create_backup_dir.sh
## @depends src/shell/colors/_alert_primary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/strings/_file_link.sh
## @assumes HOME
backup_gpg() {
    _alert_primary 'backup gpg'

    if [ ! -d "${HOME}/.gnupg" ]; then
        _echo_warning "error: \"${HOME}/.gnupg/\" folder not found\n"

        return 0
    fi

    set -- "$(_create_backup_dir .gnupg)"

    __source__="$(_file_link "${HOME}/.gnupg/")"
    __destination__="$(_file_link "$1")"
    _echo_info "cp -RfvT \"${__source__}\" \"${__destination__}\"\n"
    cp -RfvT "${HOME}/.gnupg/" "$1"

    find "$1" -type s -delete
}

