# shellcheck shell=sh

Describe '_after'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/hooks/_after.sh"

    It 'returns success without output'
        When call _after
        The status should be success
        The output should equal ''
    End

    It 'ignores the arguments it receives'
        When call _after foo bar
        The status should be success
        The output should equal ''
    End
End
