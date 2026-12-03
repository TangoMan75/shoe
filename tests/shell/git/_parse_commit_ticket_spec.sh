# shellcheck shell=sh

Describe '_parse_commit_ticket'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_parse_commit_ticket.sh"

    It 'parses the ticket from a conventional commit'
        When call _parse_commit_ticket 'feat(foobar): FooBar (FOO-01)'
        The output should equal 'FOO-01'
        The status should be success
    End

    It 'parses a single letter project key'
        When call _parse_commit_ticket 'fix: Subject (A-9)'
        The output should equal 'A-9'
        The status should be success
    End

    It 'parses the last ticket when several are present'
        When call _parse_commit_ticket 'feat: Foo (FOO-1) (BAR-2)'
        The output should equal 'BAR-2'
        The status should be success
    End

    It 'ignores lowercase tickets'
        When call _parse_commit_ticket 'feat: Foo (foo-01)'
        The output should equal ''
        The status should be success
    End

    It 'returns nothing when there is no ticket'
        When call _parse_commit_ticket 'feat: Subject'
        The output should equal ''
        The status should be success
    End

    It 'returns nothing for an empty message'
        When call _parse_commit_ticket ''
        The output should equal ''
        The status should be success
    End
End
