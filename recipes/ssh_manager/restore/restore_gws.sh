#!/bin/sh

## Restore gws
##
## @namespace recipes/ssh_manager/restore
## @requires chmod cp
## @depends recipes/ssh_manager/_get_latest_backup_dir.sh
## @depends src/shell/colors/_alert_secondary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/prompts/_yes_no.sh
## @depends src/shell/strings/_file_link.sh
## @assumes HOME
restore_gws() {
    _alert_secondary 'config gws'

    if [ -d "${HOME}/.config/gws" ]; then
        _echo_warning "\"${HOME}/.config/gws\" folder already exists, config with remove it. This cannot be undone\n"
        if ! _yes_no "Are you sure you want to remove \"${HOME}/.config/gws\" folder?"; then
            _echo_warning 'operation canceled\n'

            return 1
        fi
    fi

    set -- "$(_get_latest_backup_dir)/.config/gws"

    __source__="$(_file_link "$1")"
    __destination__="$(_file_link "${HOME}/.config/gws")"
    _echo_info "cp -RfvT \"${__source__}\" \"${__destination__}\"\n"
    cp -RfvT "$1" "${HOME}/.config/gws"

    _echo_warning 'config gws file permissions'

    if [ ! -d "${HOME}/.config/gws" ]; then

        return 0
    fi

    # the gws directory should be 700 (drwx-----)
    _echo_info "chmod 700 \"$(_file_link "${HOME}/.config/gws")\"\n"
    chmod 700 "${HOME}/.config/gws"

    # restore copies files with the default umask, which leaves them group
    # and world readable (gws then warns about the encryption key mode);
    # the encryption key, encrypted credentials, oauth client secret and
    # token cache should be 600 (-rw-------)
    for __file__ in .encryption_key client_secret.json credentials.enc token_cache.json; do
        if [ -f "${HOME}/.config/gws/${__file__}" ]; then
            __gws_file__="$(_file_link "${HOME}/.config/gws/${__file__}")"
            _echo_info "chmod 600 \"${__gws_file__}\"\n"
            chmod 600 "${HOME}/.config/gws/${__file__}"
        fi
    done
}

