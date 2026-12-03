# shellcheck shell=sh

Describe '_trim'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_trim.sh"

    It 'removes leading and trailing spaces'
        When call _trim '   hello world   '
        The output should equal 'hello world'
        The status should be success
    End

    It 'squeezes repeated spaces'
        When call _trim 'hello          world'
        The output should equal 'hello world'
        The status should be success
    End

    It 'keeps single spaces'
        When call _trim 'hello world'
        The output should equal 'hello world'
        The status should be success
    End

    It 'returns an empty string for an empty input'
        When call _trim ''
        The output should equal ''
        The status should be success
    End

    It 'does not alter tabs'
        When call _trim "$(printf '\thello\t')"
        The output should equal "$(printf '\thello\t')"
        The status should be success
    End

    It 'removes a string made only of spaces'
        When call _trim '     '
        The output should equal ''
        The status should be success
    End
End
