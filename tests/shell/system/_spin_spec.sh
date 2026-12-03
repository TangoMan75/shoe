# shellcheck shell=sh

Describe '_spin'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_spin.sh"

    Context 'when sleep is stubbed'
        Before 'sleep() { :; }'

        It 'prints nothing for the default duration'
            When call _spin
            The status should be success
            The output should equal ''
        End

        It 'prints nothing for a duration shorter than ten milliseconds'
            When call _spin 5
            The status should be success
            The output should equal ''
        End

        It 'prints one frame for a ten millisecond duration'
            When call _spin 10
            The status should be success
            The output should equal "$(printf '\r|')"
        End

        It 'cycles through the spinner frames'
            When call _spin 40
            The status should be success
            The output should equal "$(printf '\r|\r|\r/\r-')"
        End
    End

    Context 'with a real sleep'
        It 'returns success after a short animation'
            When call _spin 20
            The status should be success
            The output should equal "$(printf '\r|\r|')"
        End
    End
End
