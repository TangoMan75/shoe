# shellcheck shell=sh

Describe '_print_constants'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/help/_print_constants.sh"

    It 'lists public constants with their summary and value'
        expected="$(printf 'Constants:\n  %-12s %s (value: %s)\n\n' \
            'ALIAS' 'Script alias' 'hello')"

        When call _print_constants "${FIXTURES_DIR}/help_test.sh"
        The output should equal "${expected}"
        The status should be success
    End

    It 'lists every public constant of a script'
        expected="$(printf 'Constants:\n  %-12s %s (value: %s)\n  %-12s %s (value: %s)\n\n' \
            'PUBLIC_CONSTANT' 'Public constant' 'value1' \
            'ANOTHER_PUBLIC' 'Another public constant' 'val2')"

        When call _print_constants "${FIXTURES_DIR}/reflexion_test.sh"
        The output should equal "${expected}"
    End

    It 'prints only the header when the script has no constant'
        When call _print_constants "${FIXTURES_DIR}/fixture1.sh"
        The output should equal "$(printf 'Constants:\n\n')"
    End

    It 'fails when the script path is missing'
        When run _print_constants
        The status should be failure
        The error should equal 'error: _print_constants: some mandatory parameter is missing'
    End

    It 'fails when the script does not exist'
        When run _print_constants 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _print_constants: "nonexistent.sh" file not found'
    End

    It 'fails with too many arguments'
        When run _print_constants "${FIXTURES_DIR}/fixture1.sh" '12' 'extra'
        The status should be failure
        The error should equal 'error: _print_constants: too many arguments (3)'
    End
End
