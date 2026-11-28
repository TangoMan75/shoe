#!/bin/sh

## Backup remmina
##
## @namespace recipes/ssh_manager/backup
## @requires cp
## @depends recipes/ssh_manager/_create_backup_dir.sh
## @depends src/shell/colors/_alert_primary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/strings/_file_link.sh
## @assumes HOME
backup_remmina() {
    _alert_primary 'backup remmina'

    if [ ! -d "${HOME}/.config/remmina" ]; then
        _echo_warning "error: ${HOME}/.config/remmina/ folder not found\n"

        return 0
    fi

    if [ ! -d "${HOME}/.local/share/remmina" ]; then
        _echo_warning "error: ${HOME}/.local/share/remmina/ folder not found\n"

        return 0
    fi

    set -- "$(_create_backup_dir .config/remmina)" "$(_create_backup_dir .local/share/remmina)"

    __source__="$(_file_link "${HOME}/.config/remmina/")"
    __destination__="$(_file_link "$1")"
    _echo_info "cp -RfvT \"${__source__}\" \"${__destination__}\"\n"
    cp -RfvT "${HOME}/.config/remmina/" "$1"

    __source__="$(_file_link "${HOME}/.local/share/remmina/")"
    __destination__="$(_file_link "$2")"
    _echo_info "cp -RfvT \"${__source__}\" \"${__destination__}\"\n"
    cp -RfvT "${HOME}/.local/share/remmina/" "$2"
}

