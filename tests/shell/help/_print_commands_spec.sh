# shellcheck shell=sh

Describe '_print_commands'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/help/_print_commands.sh"

    It 'lists the public annotated commands of the script'
        expected="$(printf 'Commands:\n%s\n%s\n%s\n\n' \
            '  public_function Public function' \
            '  another_public Another public function' \
            '  one_liner    One line function')"

        When call _print_commands "${FIXTURES_DIR}/reflexion_test.sh"
        The output should equal "${expected}"
        The status should be success
    End

    It 'never lists a private function'
        expected="$(printf 'Commands:\n%s\n\n' \
            '  public_entry Public entry point')"

        When call _print_commands "${FIXTURES_DIR}/private_functions.sh"
        The output should equal "${expected}"
    End

    It 'prints only the header when no command is annotated'
        When call _print_commands "${FIXTURES_DIR}/fixture1.sh"
        The output should equal "$(printf 'Commands:\n\n')"
    End

    It 'fails when the script path is missing'
        When run _print_commands
        The status should be failure
        The error should equal 'error: _print_commands: some mandatory parameter is missing'
    End

    It 'fails when the script does not exist'
        When run _print_commands 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _print_commands: "nonexistent.sh" file not found'
    End

    It 'fails with too many arguments'
        When run _print_commands "${FIXTURES_DIR}/fixture1.sh" '12' 'extra'
        The status should be failure
        The error should equal 'error: _print_commands: too many arguments (3)'
    End
End
