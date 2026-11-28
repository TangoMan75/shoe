#!/bin/sh

## Config ssh file permissions
##
## @namespace recipes/ssh_manager/ssh
## @requires chmod chown find
## @depends src/shell/colors/_alert_secondary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes HOME USER
config_ssh_file_permissions() {
    _alert_secondary 'config ssh file permissions'

    # correct ssh permissions
    __ssh_dir__="$(_file_link "${HOME}/.ssh")"
    _echo_info "chown \"${USER}\":\"${USER}\" -R \"${__ssh_dir__}\"\n"
    chown "${USER}":"${USER}" -R "${HOME}/.ssh"

    # the .ssh directory should be 700 (drwx----)
    _echo_info "chmod 700 \"${__ssh_dir__}\"\n"
    chmod 700 "${HOME}/.ssh"

    # the private keys should be 600 (-rw-------)
    # only apply this to regular files, never to directories or sockets
    _echo_info "find \"${__ssh_dir__}\" -maxdepth 1 -type f ! -name '*.pub' -exec chmod 600 {} +\n"
    find "${HOME}/.ssh" -maxdepth 1 -type f ! -name '*.pub' -exec chmod 600 {} +

    # the public keys (.pub) should be 644 (-rw-r--r--)
    _echo_info "find \"${__ssh_dir__}\" -maxdepth 1 -type f -name '*.pub' -exec chmod 644 {} +\n"
    find "${HOME}/.ssh" -maxdepth 1 -type f -name '*.pub' -exec chmod 644 {} +

    # authorized_keys, config and known_hosts should be 644 as well
    for __file__ in authorized_keys config known_hosts; do
        if [ -f "${HOME}/.ssh/${__file__}" ]; then
            __ssh_file__="$(_file_link "${HOME}/.ssh/${__file__}")"
            _echo_info "chmod 644 \"${__ssh_file__}\"\n"
            chmod 644 "${HOME}/.ssh/${__file__}"
        fi
    done
}

