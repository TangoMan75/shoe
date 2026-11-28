#!/bin/bash

## Create symlink
##
## @namespace recipes/bash_aliases/system
## @requires basename ln
## @depends src/shell/colors/_echo_danger.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_primary.sh
## @depends src/shell/colors/_echo_success.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/strings/_file_link.sh
## @assumes LBOUND
## @param {str} <target> (required) Target path to link.
function symlink() {
    function _usage() {
        _echo_success 'usage:' "$1" "$2"; _echo_primary 'symlink [target] -h (help)\n'
    }

    #--------------------------------------------------
    # Variables
    #--------------------------------------------------

    local target

    #--------------------------------------------------
    # Parse parameters
    #--------------------------------------------------

    local arguments=()
    local OPTARG
    local option
    while [ "$#" -gt 0 ]; do
        OPTIND=0
        while getopts :h option; do
            case "${option}" in
                h) _echo_warning 'symlink\n';
                    _echo_success 'description:' 2 14; _echo_primary 'Create or remove symbolic link\n'
                    _usage 2 14
                    return 0;;
                :) _echo_danger "error: \"${OPTARG}\" requires value\n"
                    return 1;;
                \?) _echo_danger "error: invalid option \"${OPTARG}\"\n"
                    return 1;;
            esac
        done
        if [ "${OPTIND}" -gt 1 ]; then
            shift $(( OPTIND-1 ))
        fi
        if [ "${OPTIND}" -eq 1 ]; then
            arguments+=("$1")
            shift
        fi
    done

    #--------------------------------------------------
    # Validate argument count
    #--------------------------------------------------

    if [ -z "${arguments[${LBOUND}]}" ]; then
        _echo_danger 'error: some mandatory parameter is missing\n'
        _usage 2 8
        return 1
    fi

    if [ "${#arguments[@]}" -gt 1 ]; then
        _echo_danger "error: too many arguments (${#arguments[@]})\n"
        _usage 2 8
        return 1
    fi

    #--------------------------------------------------
    # Get argument
    #--------------------------------------------------

    target=${arguments[${LBOUND}]}

    #--------------------------------------------------

    __target__="$(_file_link "${target}")"
    __link__="$(_file_link "$(basename "${target}")")"
    _echo_info "ln -s \"${__target__}\" ./\"${__link__}\"\n"
    ln -s "${target}" ./"$(basename "${target}")"
}

