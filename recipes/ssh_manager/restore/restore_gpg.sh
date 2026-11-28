#!/bin/sh

## Restore gpg
##
## @namespace recipes/ssh_manager/restore
## @requires chmod cp gpg-agent gpgconf
## @depends recipes/ssh_manager/_get_latest_backup_dir.sh
## @depends src/shell/colors/_alert_secondary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/prompts/_yes_no.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_is_installed.sh
## @assumes HOME
restore_gpg() {
    _alert_secondary 'config gpg'

    set -- "$(_get_latest_backup_dir)/.gnupg"

    if [ ! -d "$1" ]; then
        _echo_warning "error: \"$1\" folder not found\n"

        return 0
    fi

    if [ -d "${HOME}/.gnupg" ]; then
        _echo_warning "\"${HOME}/.gnupg\" folder already exists, config with remove it. This cannot be undone\n"
        if ! _yes_no "Are you sure you want to remove \"${HOME}/.gnupg\" folder?"; then
            _echo_warning 'operation canceled\n'

            return 1
        fi
    fi

    __source__="$(_file_link "$1")"
    __destination__="$(_file_link "${HOME}/.gnupg")"
    _echo_info "cp -RfvT \"${__source__}\" \"${__destination__}\"\n"
    cp -RfvT "$1" "${HOME}/.gnupg"

    _echo_info "chmod 700 \"$(_file_link "${HOME}/.gnupg")\"\n"
    chmod 700 "${HOME}/.gnupg"

    if _is_installed gpgconf; then
        _echo_info 'gpgconf --kill gpg-agent\n'
        gpgconf --kill gpg-agent
    fi
}

