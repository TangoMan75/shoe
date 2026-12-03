# shellcheck shell=sh

Describe '_echo_error'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"

    It 'prints the message to stderr with an error prefix'
        When run _echo_error 'something went wrong'
        The error should equal 'error: something went wrong'
        The output should equal ''
        The status should be success
    End

    It 'interprets backslash escapes in the message'
        When run _echo_error 'first line\nsecond line'
        The error should equal "$(printf 'error: first line\nsecond line')"
    End

    It 'prints the prefix alone when the message is empty'
        When run _echo_error ''
        The error should equal 'error: '
    End

    It 'does not interpret percent signs in the message'
        When run _echo_error '100% failure'
        The error should equal 'error: 100% failure'
    End
End
