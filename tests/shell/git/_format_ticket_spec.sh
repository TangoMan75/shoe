# shellcheck shell=sh

Describe '_format_ticket'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_format_ticket.sh"

    It 'uppercases the ticket'
        When call _format_ticket 'foo-01'
        The output should equal 'FOO-01'
        The status should be success
    End

    It 'removes spaces and special characters'
        When call _format_ticket ' foo bar! '
        The output should equal 'FOOBAR'
        The status should be success
    End

    It 'keeps dashes and underscores'
        When call _format_ticket 'abc_9-x'
        The output should equal 'ABC_9-X'
        The status should be success
    End

    It 'keeps digits'
        When call _format_ticket '123'
        The output should equal '123'
        The status should be success
    End

    It 'returns nothing for an empty ticket'
        When call _format_ticket ''
        The output should equal ''
        The status should be success
    End
End
