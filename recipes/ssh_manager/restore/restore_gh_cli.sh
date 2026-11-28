#!/bin/sh

## Restore gh-cli
##
## @namespace recipes/ssh_manager/restore
## @requires cp
## @depends recipes/ssh_manager/_get_latest_backup_dir.sh
## @depends src/shell/colors/_alert_secondary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/prompts/_yes_no.sh
## @depends src/shell/strings/_file_link.sh
## @assumes HOME
restore_gh_cli() {
    _alert_secondary 'config gh-cli'

    if [ -d "${HOME}/.config/gh" ]; then
        _echo_warning "\"${HOME}/.config/gh\" folder already exists, config with remove it. This cannot be undone\n"
        if ! _yes_no "Are you sure you want to remove \"${HOME}/.config/gh\" folder?"; then
            _echo_warning 'operation canceled\n'

            return 1
        fi
    fi

    set -- "$(_get_latest_backup_dir)/.config/gh"

    __source__="$(_file_link "$1")"
    __destination__="$(_file_link "${HOME}/.config/gh")"
    _echo_info "cp -RfvT \"${__source__}\" \"${__destination__}\"\n"
    cp -RfvT "$1" "${HOME}/.config/gh"
}

