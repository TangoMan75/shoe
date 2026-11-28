#!/bin/sh

## Backup git user
##
## @namespace recipes/ssh_manager/backup
## @requires chmod git tee
## @depends recipes/ssh_manager/_create_backup_dir.sh
## @depends src/shell/colors/_alert_primary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
backup_git_user() {
    _alert_primary 'backup git user'

    _check_installed git || return 0

    set -- "$(_create_backup_dir git)"

    tee > "$1/config_git_user.sh"<<EOL
#!/bin/sh

# restore git user
# ----------------

git config --replace-all --global user.name "$(git config --get user.name)"
git config --replace-all --global user.email "$(git config --get user.email)"

echo 'Restored git user:'
git config --global --get user.name
git config --global --get user.email
EOL

    __file_path__="$(_file_link "$1/config_git_user.sh")"
    _echo_info "chmod a+x \"${__file_path__}\"\n"
    chmod a+x "$1/config_git_user.sh"
}

