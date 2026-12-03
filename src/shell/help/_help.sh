#!/bin/sh

## Print help for a shoe script or one of its commands
##
## @namespace src/shell/help
## @requires realpath
## @depends src/shell/colors/_alert_primary.sh
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_escape_printf.sh
## @depends src/shell/help/_print_command_details.sh
## @depends src/shell/help/_print_commands.sh
## @depends src/shell/help/_print_constants.sh
## @depends src/shell/help/_print_description.sh
## @depends src/shell/help/_print_flags.sh
## @depends src/shell/help/_print_infos.sh
## @depends src/shell/help/_print_options.sh
## @depends src/shell/help/_print_usage.sh
## @depends src/shell/reflexion/_get_constants.sh
## @depends src/shell/reflexion/_get_flags.sh
## @depends src/shell/reflexion/_get_options.sh
## @depends src/shell/reflexion/_get_padding.sh
## @depends src/shell/shoedoc/_get_function_shoedoc.sh
## @depends src/shell/shoedoc/_get_script_shoedoc.sh
## @depends src/shell/shoedoc/_get_shoedoc_description.sh
## @depends src/shell/shoedoc/_get_shoedoc_title.sh
## @param {file} <FILE_PATH> (required) The path to the input file.
## @param {str} <COMMAND_NAME> The command name to get detailed help for.
_help() {
    if [ -z "$1" ]; then _echo_error '_help: some mandatory parameter is missing\n'; return 1; fi
    if [ $# -gt 2 ]; then _echo_error "_help: too many arguments ($#)\n"; return 1; fi

    if [ ! -f "$1" ]; then _echo_error "_help: \"$1\" file not found\n"; return 1; fi

    if ! __resolved_path__=$(realpath "$1"); then
        _echo_error "_help: could not resolve \"$1\"\n"

        return 1
    fi

    set -- "${__resolved_path__}" "$2"

    if [ -z "$2" ]; then
        __padding__=$(_get_padding "$1")
        __annotations__=$(_get_script_shoedoc "$1")

        _alert_primary "$(_get_shoedoc_title "${__annotations__}")"

        _print_infos "$1"
        _print_description "$(_get_shoedoc_description "${__annotations__}")"
        _print_usage "$1"

        if [ -n "$(_get_constants "$1")" ]; then
            _print_constants "$1" "${__padding__}"
        fi

        if [ -n "$(_get_flags "$1")" ]; then
            _print_flags "$1" "${__padding__}"
        fi

        if [ -n "$(_get_options "$1")" ]; then
            _print_options "$1" "${__padding__}"
        fi

        _print_commands "$1" "${__padding__}"
        exit 0
    fi

    __target__="$(_escape_printf "$2")"
    _alert_primary "${__target__}"
    __annotations__="$(_get_function_shoedoc "$1" "$2")"
    if [ -n "${__annotations__}" ]; then
        _print_command_details "$1" "$2" "${__annotations__}"
        exit 0
    fi
    _echo_error "no documentation found for command \"${__target__}\"\n"

    return 1
}

