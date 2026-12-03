#!/bin/sh

## Extract file based on its extension
##
## @namespace src/shell/files
## @requires dirname realpath tar unzip zip
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
## @param {file} <FILE_PATH> (required) The path to the input file.
## @param {folder} <DESTINATION> The path to the destination folder. Defaults to file parent.
_extract() {
    if [ -z "$1" ]; then _echo_error '_extract: some mandatory parameter is missing\n'; return 1; fi
    if [ $# -gt 2 ]; then _echo_error "_extract: too many arguments ($#)\n"; return 1; fi

    if [ ! -f "$1" ]; then _echo_error "_extract: \"$1\" file not found\n"; return 1; fi
    if [ -n "$2" ] && [ ! -d "$2" ]; then _echo_error "_extract: \"$2\" folder not found\n"; return 1; fi

    set -- "$(realpath "$1")" "${2:-"$(realpath "$(dirname "$1")")"}"

    # $3: linked archive, $4: linked destination.
    set -- "$1" "$2" "$(_file_link "$1")" "$(_file_link "$2")"

    # ${1##*.} : This is a parameter expansion expression
    #       ## : Removes the shortest pattern that matches the entire string from the end of the value
    #        * : Matches zero or more characters
    #        . : Matches a literal dot (.)
    if [ "${1##*.}" = gz ]; then
        _check_installed tar

        # extract with tar
        # -x, --extract
        # -v, --verbose
        # -z, --gzip, --gunzip --ungzip
        # -f, --file [ARCHIVE]
        # -C, --directory [DIR] : destination directory
        _echo_info "tar -xvzf \"$3\" -C \"$4\"\n"
        if ! tar -xvzf "$1" -C "$2"; then
            _echo_error "_extract: could not extract \"$1\"\n"

            return 1
        fi

        return 0
    fi

    if [ "${1##*.}" = zip ]; then
        _check_installed unzip

        _echo_info "unzip \"$3\" -d \"$4\"\n"
        if ! unzip "$1" -d "$2"; then
            _echo_error "_extract: could not extract \"$1\"\n"

            return 1
        fi

        return 0
    fi

    _echo_error "Unsupported archive format \"${1##*.}\".\n"

    return 1
}

