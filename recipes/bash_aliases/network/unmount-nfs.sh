#!/bin/bash

## Unmount nfs share
##
## @namespace recipes/bash_aliases/network
## @requires df rm sudo umount
## @depends src/shell/colors/_echo_danger.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_primary.sh
## @depends src/shell/colors/_echo_success.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/strings/_file_link.sh
## @param {folder} <mount_point> (default:"/media/nfs") Mount point to unmount and remove.
function unmount-nfs() {
    function _usage() {
        _echo_success 'usage:' "$1" "$2"; _echo_primary 'unmount-nfs (mount_point) -h (help)\n'
    }

    #--------------------------------------------------
    # Variables
    #--------------------------------------------------

    local mount_point=/media/nfs

    #--------------------------------------------------
    # Parse options
    #--------------------------------------------------

    local option
    while getopts :h option; do
        case "${option}" in
            h) _echo_warning 'unmount-nfs\n';
                _echo_success 'description:' 2 14; _echo_primary 'unmount nfs share\n'
                _usage 2 14
            return 0;;
            \?) _echo_danger "error: invalid option \"${OPTARG}\"\n"
            return 1;;
        esac
    done

    #--------------------------------------------------
    # Validate argument count
    #--------------------------------------------------

    if [ "$#" -gt 1 ]; then
        _echo_danger "error: too many arguments ($#)\n"
        _usage 2 8
        return 1
    fi

    #--------------------------------------------------

    if [ -n "$1" ]; then
        mount_point=$1
    fi

    #--------------------------------------------------

    _echo_info "sudo umount -flv \"$(_file_link "${mount_point}")\"\n"
    sudo umount -flv "${mount_point}"

    _echo_info "sudo rm -rf \"$(_file_link "${mount_point}")\"\n"
    sudo rm -rf "${mount_point}"

    _echo_info 'df -h\n'
    df -h
}

