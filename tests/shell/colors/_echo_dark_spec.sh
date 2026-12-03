# shellcheck shell=sh

Describe '_echo_dark'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_dark.sh"

    It 'prints the provided text'
        When call _echo_dark 'hello'
        The output should equal 'hello'
        The status should be success
    End

    It 'indents the text with spaces'
        When call _echo_dark 'hello' 2
        The output should equal '  hello'
    End

    It 'pads the text to the requested width'
        When call _echo_dark 'hello' 0 10
        The output should equal 'hello     '
    End

    It 'combines indentation and padding'
        When call _echo_dark 'hello' 2 10
        The output should equal '  hello     '
    End

    It 'does not pad text longer than the requested width'
        When call _echo_dark 'hello' 0 2
        The output should equal 'hello'
    End

    It 'interprets backslash escapes'
        When call _echo_dark 'hello\nworld'
        The output should equal "$(printf 'hello\nworld')"
    End

    It 'prints nothing for an empty string'
        When call _echo_dark ''
        The output should equal ''
    End

    Context 'when the colour constant is set'
        Before '_DEFAULT=""; _DARK="X"'

        It 'wraps the text with the colour sequence'
            When call _echo_dark 'hello'
            The output should equal 'Xhello'
        End
    End
End
