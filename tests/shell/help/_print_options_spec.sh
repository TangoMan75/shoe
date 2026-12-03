# shellcheck shell=sh

Describe '_print_options'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_function_parameters.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_options.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_function_shoedoc.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/help/_print_options.sh"

    It 'lists the global options with their constraint and default value'
        expected="$(printf '%s\n' 'Options:' \
            "  -w, --who        The recipient's name  /^[a-zA-Z -]+$/ (default: 'World')" \
            "  -c, --count      The repetition count  /^[1-9][0-9]?$/ (default: 1)" \
            '' '')"

        When call _print_options "${FIXTURES_DIR}/help_test.sh"
        The output should equal "${expected}"
        The status should be success
    End

    It 'reads classic and inline constraints'
        expected="$(printf '%s\n' \
            'Options:' \
            '  -d, --default_name Default recipient name  /^[a-zA-Z-]+$/ (default: "World")' \
            '  -l, --legacy_name Classic recipient name  /^[a-z]+$/ (default: "World")' \
            '  -i, --inline_name Inline recipient name  /^[0-9]+$/ (default: "123")' \
            '  -p, --plain_name Plain recipient name (default: "anything")' \
            '' '')"

        When call _print_options "${FIXTURES_DIR}/extended_annotations.sh"
        The output should equal "${expected}"
    End

    It 'adds the options declared by the requested command'
        expected="$(printf '%s\n' 'Options:' \
            '  -n, --name      Bookmark name  /^[A-Za-z0-9._-]+$/ (default: "")' \
            '  -u, --url       Bookmark URL  /^https?:\/\/[^[:space:]]+$/ (default: "")' \
            '' '')"

        When call _print_options "${FIXTURES_DIR}/scoped/add.sh" '' 'add'
        The output should equal "${expected}"
    End

    It 'prints nothing when the script has no option'
        When call _print_options "${FIXTURES_DIR}/fixture1.sh"
        The output should equal ''
    End

    It 'fails when the script path is missing'
        When run _print_options
        The status should be failure
        The error should equal 'error: _print_options: some mandatory parameter is missing'
    End

    It 'fails when the script does not exist'
        When run _print_options 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _print_options: "nonexistent.sh" file not found'
    End

    It 'fails with too many arguments'
        When run _print_options "${FIXTURES_DIR}/fixture1.sh" '12' 'command' 'extra'
        The status should be failure
        The error should equal 'error: _print_options: too many arguments (4)'
    End
End
