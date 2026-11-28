#!/bin/sh

## Backup opencode
##
## @namespace recipes/ssh_manager/backup
## @requires cp
## @depends recipes/ssh_manager/_create_backup_dir.sh
## @depends src/shell/colors/_alert_primary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/strings/_file_link.sh
## @assumes HOME
backup_opencode() {
    _alert_primary 'backup opencode'

    if [ ! -d "${HOME}/.config/opencode" ]; then
        _echo_warning "error: ${HOME}/.config/opencode/ folder not found\n"

        return 0
    fi

    set -- "$(_create_backup_dir .config/opencode)"

    __source__="$(_file_link "${HOME}/.config/opencode/")"
    __destination__="$(_file_link "$1")"
    _echo_info "cp -RfvT \"${__source__}\" \"${__destination__}\"\n"
    cp -RfvT "${HOME}/.config/opencode/" "$1"
}

