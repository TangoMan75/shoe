# shellcheck shell=sh

Describe '_alert_secondary'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_alert_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_alert_secondary.sh"

    It 'prints the message inside a banner'
        When call _alert_secondary 'hello'
        The output should equal "$(printf '\n%64s\n %-63s\n%64s\n\n' '' 'hello' '')"
        The status should be success
    End

    It 'keeps a longer message on its own padded line'
        When call _alert_secondary 'a longer alert message'
        The line 3 of output should equal "$(printf ' %-63s' 'a longer alert message')"
    End

    It 'prints an empty banner for an empty message'
        When call _alert_secondary ''
        The line 3 of output should equal "$(printf '%64s' '')"
    End

    Context 'when the colour constant is set'
        Before '_EOL=""; _ALERT_SECONDARY="X"'

        It 'wraps every banner segment with the colour sequence'
            When call _alert_secondary 'hello'
            The output should equal "$(printf 'X%64sX %-63sX%64s\n' '' 'hello' '')"
        End
    End
End
