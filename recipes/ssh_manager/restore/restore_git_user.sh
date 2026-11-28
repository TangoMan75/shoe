#!/bin/sh

## Restore git user config
##
## @namespace recipes/ssh_manager/restore
## @requires sh
## @depends recipes/ssh_manager/_get_latest_backup_dir.sh
## @depends src/shell/colors/_alert_secondary.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
restore_git_user() {
    _alert_secondary 'config git user'

    set -- "$(_get_latest_backup_dir)/git"

    _echo_info "sh \"$(_file_link "$1/config_git_user.sh")\"\n"
    sh "$1/config_git_user.sh"
}

