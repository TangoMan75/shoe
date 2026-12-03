# shellcheck shell=sh

Describe '_parse_branch_ticket'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_parse_branch_ticket.sh"

    It 'parses the ticket from a conventional branch'
        When call _parse_branch_ticket 'feat/FOO-01/foobar'
        The output should equal 'FOO-01'
        The status should be success
    End

    It 'parses a single letter project key'
        When call _parse_branch_ticket 'fix/A-9/foobar'
        The output should equal 'A-9'
        The status should be success
    End

    It 'returns nothing when the branch has no ticket'
        When call _parse_branch_ticket 'feat/foobar'
        The output should equal ''
        The status should be success
    End

    It 'ignores lowercase tickets'
        When call _parse_branch_ticket 'feat/foo-01/foobar'
        The output should equal ''
        The status should be success
    End

    It 'returns nothing for a plain branch name'
        When call _parse_branch_ticket 'main'
        The output should equal ''
        The status should be success
    End

    It 'returns nothing for an empty branch name'
        When call _parse_branch_ticket ''
        The output should equal ''
        The status should be success
    End
End
