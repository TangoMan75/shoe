#!/bin/bash

## Print total size of file and folders
##
## @namespace recipes/bash_aliases/utils
## @requires du realpath tail
## @depends src/shell/colors/_echo_danger.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_primary.sh
## @depends src/shell/colors/_echo_success.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/strings/_file_link.sh
## @assumes LBOUND
## @param {str} <source> (required) Path of the file or folder to measure.
function size() {
    function _usage() {
        _echo_success 'usage:' "$1" "$2"; _echo_primary 'size [file/folder] -h (help)\n'
    }

    #--------------------------------------------------
    # Variables
    #--------------------------------------------------

    local source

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
                h) _echo_warning 'size\n';
                    _echo_success 'description:' 2 14; _echo_primary 'Print total size of file and folders\n'
                    _usage 2 14
                    return 0;;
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

    if [ "${#arguments[@]}" -lt 1 ]; then
        _echo_danger 'error: some mandatory parameter is missing\n'
        _usage 2 8
        return 1
    fi

    if [ "${#arguments[@]}" -gt 2 ]; then
        _echo_danger "error: too many arguments (${#arguments[@]})\n"
        _usage 2 8
        return 1
    fi

    #--------------------------------------------------
    # Get argument
    #--------------------------------------------------

    # excluding last forward slash if any
    if [ ! -f "${arguments[${LBOUND}]}" ] && [ ! -d "${arguments[${LBOUND}]}" ]; then
        _echo_danger "error: source: \"${arguments[${LBOUND}]}\" is invalid\n"
        _usage 2 8
        return 1
    fi
    source="$(realpath "${arguments[${LBOUND}]}")"

    #--------------------------------------------------
    # Execute command
    #--------------------------------------------------

    _echo_info "du -h \"$(_file_link "${source}")\" | tail -n1\n"
    du -h "${source}" | tail -n1
}

