# shellcheck shell=sh

Describe '_print_usage'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_flags.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_function_parameters.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_options.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_function_shoedoc.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/help/_print_usage.sh"

    It 'prints the command placeholder and the global parameters'
        line="  sh help_test.sh <command>"
        line="${line} [-w|--who 'World'] [-c|--count 1]"
        line="${line} [-p|--prefix] [-v|--verbose] "
        expected="$(printf '%s\n' 'Usage:' "${line}" '' '')"

        When call _print_usage "${FIXTURES_DIR}/help_test.sh"
        The output should equal "${expected}"
        The status should be success
    End

    It 'prints the command name instead of the placeholder'
        expected="$(printf '%s\n' 'Usage:' \
            '  sh function_parameters.sh scoped_plain ' '' '')"

        When call _print_usage \
            "${FIXTURES_DIR}/function_parameters.sh" 'scoped_plain'
        The output should equal "${expected}"
    End

    It 'prints the positional parameters of the command'
        expected="$(printf '%s\n' 'Usage:' \
            '  sh positional_parameters.sh greet <who> <count> [-p|--prefix ""] [-l|--loud] ' \
            '' '')"

        When call _print_usage \
            "${FIXTURES_DIR}/positional_parameters.sh" 'greet'
        The output should equal "${expected}"
    End

    It 'falls back to the implicit aliases of command options'
        line="  sh function_parameters.sh scoped_add"
        line="${line} [-n|--name \"\"] [-c|--count 1]"
        line="${line} [-i|--input VALUE] [-f|--force] [-v|--verbose] "
        expected="$(printf '%s\n' 'Usage:' "${line}" '' '')"

        When call _print_usage \
            "${FIXTURES_DIR}/function_parameters.sh" 'scoped_add'
        The output should equal "${expected}"
    End

    It 'prints no option when the script has none'
        expected="$(printf '%s\n' 'Usage:' '  sh fixture1.sh <command> ' '' '')"

        When call _print_usage "${FIXTURES_DIR}/fixture1.sh"
        The output should equal "${expected}"
    End

    It 'fails when the script path is missing'
        When run _print_usage
        The status should be failure
        The error should equal 'error: _print_usage: some mandatory parameter is missing'
    End

    It 'fails when the script does not exist'
        When run _print_usage 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _print_usage: "nonexistent.sh" file not found'
    End

    It 'fails with too many arguments'
        When run _print_usage "${FIXTURES_DIR}/fixture1.sh" 'command' 'extra'
        The status should be failure
        The error should equal 'error: _print_usage: too many arguments (3)'
    End
End
