#!/bin/sh

## Backup gnome dconf
##
## @namespace recipes/ssh_manager/backup
## @requires dconf lsb_release
## @depends recipes/ssh_manager/_create_backup_dir.sh
## @depends src/shell/colors/_alert_primary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/compatibility/_is_gnome.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
backup_gnome_dconf() {
    _alert_primary 'backup gnome dconf'

    _check_installed dconf || return 0

    # check system uses gnome
    if ! _is_gnome; then
        _echo_warning "$(lsb_release -cs 2>/dev/null) not supported\n"

        return 0
    fi

    set -- "$(_create_backup_dir dconf)"

    __destination__="$(_file_link "$1/org_gnome.conf")"
    _echo_info "dconf dump /org/gnome/ > \"${__destination__}\"\n"
    dconf dump /org/gnome/ > "$1/org_gnome.conf"
}

