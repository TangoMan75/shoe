# shellcheck shell=sh

Describe '_print_flags'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_flags.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_function_parameters.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_function_shoedoc.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/help/_print_flags.sh"

    It 'lists the global flags of the script'
        expected="$(printf '%s\n' 'Flags:' \
            '  -p, --prefix     Prefix output with a line number' \
            '  -v, --verbose    Print additional details' '' '')"

        When call _print_flags "${FIXTURES_DIR}/help_test.sh"
        The output should equal "${expected}"
        The status should be success
    End

    It 'ignores flags belonging to a private variable'
        expected="$(printf '%s\n' 'Flags:' \
            '  -p, --public_flag Public flag' \
            '  -a, --another_flag Another public flag' '' '')"

        When call _print_flags "${FIXTURES_DIR}/reflexion_test.sh"
        The output should equal "${expected}"
        The output should not include 'private'
    End

    It 'adds the flags declared by the requested command'
        expected="$(printf '%s\n' 'Flags:' \
            '  -f, --force      Skip confirmation prompts' '' '')"

        When call _print_flags "${FIXTURES_DIR}/scoped/add.sh" '' 'add'
        The output should equal "${expected}"
    End

    It 'prints nothing when the script has no flag'
        When call _print_flags "${FIXTURES_DIR}/fixture1.sh"
        The output should equal ''
    End

    It 'fails when the script path is missing'
        When run _print_flags
        The status should be failure
        The error should equal 'error: _print_flags: some mandatory parameter is missing'
    End

    It 'fails when the script does not exist'
        When run _print_flags 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _print_flags: "nonexistent.sh" file not found'
    End

    It 'fails with too many arguments'
        When run _print_flags "${FIXTURES_DIR}/fixture1.sh" '12' 'command' 'extra'
        The status should be failure
        The error should equal 'error: _print_flags: too many arguments (4)'
    End
End
