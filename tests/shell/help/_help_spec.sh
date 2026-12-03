# shellcheck shell=sh

Describe '_help'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_escape_printf.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_alert_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/help/_help.sh"

    # The rendering functions are covered by their own specs; only the
    # orchestration performed by _help is tested here.
    _alert_primary() { printf 'alert:%s\n' "$1"; }
    _get_constants() { printf '%s' "${__constants__:-}"; }
    _get_flags() { printf '%s' "${__flags__:-}"; }
    _get_function_shoedoc() { printf '%s' "${__function_annotations__:-}"; }
    _get_options() { printf '%s' "${__options__:-}"; }
    _get_padding() { printf '12'; }
    _get_script_shoedoc() { printf 'annotations'; }
    _get_shoedoc_description() { printf 'Description text'; }
    _get_shoedoc_title() { printf 'Script title'; }
    _print_command_details() { printf 'details:%s:%s:%s\n' "$1" "$2" "$3"; }
    _print_commands() { printf 'commands:%s:%s\n' "$1" "$2"; }
    _print_constants() { printf 'constants:%s:%s\n' "$1" "$2"; }
    _print_description() { printf 'description:%s\n' "$1"; }
    _print_flags() { printf 'flags:%s:%s\n' "$1" "$2"; }
    _print_infos() { printf 'infos:%s\n' "$1"; }
    _print_options() { printf 'options:%s:%s\n' "$1" "$2"; }
    _print_usage() { printf 'usage:%s\n' "$1"; }

    Before '__constants__="constant"'
    Before '__flags__="flag"'
    Before '__options__="option"'
    Before '__function_annotations__=""'

    fixture="${FIXTURES_DIR}/fixture1.sh"

    It 'prints the full help of the script'
        __fixture__="$(realpath "${fixture}")"

        expected="alert:Script title
infos:${__fixture__}
description:Description text
usage:${__fixture__}
constants:${__fixture__}:12
flags:${__fixture__}:12
options:${__fixture__}:12
commands:${__fixture__}:12"

        When run _help "${fixture}"
        The output should equal "${expected}"
        The status should be success
    End

    Context 'when the script has no constant, flag or option'
        Before '__constants__=""; __flags__=""; __options__=""'

        It 'skips the corresponding sections'
            __fixture__="$(realpath "${fixture}")"

            expected="alert:Script title
infos:${__fixture__}
description:Description text
usage:${__fixture__}
commands:${__fixture__}:12"

            When run _help "${fixture}"
            The output should equal "${expected}"
            The status should be success
        End
    End

    It 'prints the details of the requested command'
        __fixture__="$(realpath "${fixture}")"
        __function_annotations__='## Some annotations'

        When run _help "${fixture}" hello
        The output should equal "alert:hello
details:${__fixture__}:hello:## Some annotations"
        The status should be success
    End

    It 'reports an unknown command'
        When run _help "${fixture}" unknown
        The output should equal 'alert:unknown'
        The error should equal 'error: no documentation found for command "unknown"'
        The status should be failure
    End

    It 'fails when the script path is missing'
        When run _help
        The status should be failure
        The error should equal 'error: _help: some mandatory parameter is missing'
    End

    It 'fails when the script does not exist'
        When run _help 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _help: "nonexistent.sh" file not found'
    End

    It 'fails with too many arguments'
        When run _help 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _help: too many arguments (3)'
    End
End
