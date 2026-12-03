# shellcheck shell=sh

Describe '_print_description'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/help/_print_description.sh"

    It 'prints a header and an indented description'
        When call _print_description 'Prints a greeting.'
        The output should equal "$(printf 'Description:\n  Prints a greeting.\n\n')"
        The status should be success
    End

    It 'wraps long descriptions'
        long_text='A description long enough to be folded over multiple'
        long_text="${long_text} lines by the fold command when it exceeds"
        long_text="${long_text} the limit."

        When call _print_description "${long_text}"
        The line 1 of output should equal 'Description:'
        The line 2 of output should start with '  A description long enough'
        The output should include 'limit.'
    End

    It 'prints an empty description when no text is given'
        When call _print_description ''
        The output should equal "$(printf 'Description:\n  \n\n')"
    End

    It 'preserves newlines already present in the description'
        When call _print_description 'first line\nsecond line'
        The line 2 of output should equal '  first line'
        The line 3 of output should equal 'second line'
    End
End
