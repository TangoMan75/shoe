#!/bin/bash

## Convert Markdown to html or pdf format
##
## @namespace recipes/bash_aliases/multimedia
## @requires basename dirname false find pandoc realpath sed true
## @depends src/shell/colors/_echo_danger.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_primary.sh
## @depends src/shell/colors/_echo_success.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/strings/_file_link.sh
## @assumes LBOUND
## @param {str} <SOURCE> (required) Source markdown file or folder.
## @flag <pdf> [-p] Convert to pdf format instead of html.
## @flag <recursive> [-r] Convert files recursively.
function convert-md() {
    function _usage() {
        _echo_success 'usage:' "$1" "$2"; _echo_primary 'convert-md [file/folder] -p (pdf) -r (recursive) -h (help)\n'
    }

    #--------------------------------------------------
    # Declare subfunction
    #--------------------------------------------------

    function _convert() {
        set -- "$1" "$(dirname "$1")/$(basename "$1" .md).${extension}"
        __source__="$(_file_link "$1")"
        __destination__="$(_file_link "$2")"

        if [ "${extension}" = html ]; then
            _echo_info "pandoc \"${__source__}\" --from gfm --to html --standalone --output \"${__destination__}\"\n"
            pandoc "$1" --from gfm --to html --standalone --output "$2"
            # set font to sans serif
            sed -i '14i\      font-family: sans-serif;' "$2"

            return 0
        fi

        _echo_info "pandoc \"${__source__}\" --to pdf --output \"${__destination__}\"\n"
        pandoc "$1" --to pdf --output "$2"
    }

    #--------------------------------------------------
    # Variables
    #--------------------------------------------------

    local extension=html
    local file_path
    local recursive=false

    #--------------------------------------------------
    # Parse parameters
    #--------------------------------------------------

    local arguments=()
    local OPTARG
    local option
    while [ "$#" -gt 0 ]; do
        OPTIND=0
        while getopts :prh option; do
            case "${option}" in
                h) _echo_warning 'convert-md\n';
                    _echo_success 'description:' 2 14; _echo_primary 'Convert Markdown to html or pdf format\n'
                    _usage 2 14
                    return 0;;
                p) extension=pdf;;
                r) recursive=true;;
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
    # Check convert installation
    #--------------------------------------------------

    if [ -z "$(command -v 'pandoc')" ]; then
        _echo_danger 'error: pandoc not installed, try "sudo apt-get install -y pandoc"\n'
        return 1
    fi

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

    # excluding last forward slash if any
    source="${arguments[${LBOUND}]}"

    #--------------------------------------------------
    # Validate argument type
    #--------------------------------------------------

    # Check source validity
    if [ ! -f "${source}" ] && [ ! -d "${source}" ]; then
        _echo_danger "error: source: \"${source}\" is invalid\n"
        _usage 2 8

        return 1
    fi

    if [ ! -d "${source}" ] && [ "${recursive}" = true ]; then
        _echo_danger "error: source: \"${source}\" is not a valid directory\n"
        _usage 2 8

        return 1
    fi

    source="$(realpath "${source}")"

    #--------------------------------------------------
    # Execute command
    #-------------------------------------------------

    if [ -d "${source}" ] && [ "${recursive}" = true ]; then
        find "${source}" -type f -name '*.md' | while read -r file_path; do
            _convert "${file_path}"
        done

        return 0
    fi

    if [ -d "${source}" ]; then
        find "${source}" -maxdepth 1 -type f -name '*.md' | while read -r file_path; do
            _convert "${file_path}"
        done

        return 0
    fi

    if [ -f "${source}" ]; then
        _convert "${source}"

        return 0
    fi

    _echo_danger "error: \"${source}\" is not a valid input\n"
    _usage 2 8
    return 1
}

