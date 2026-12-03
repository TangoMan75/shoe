# shellcheck shell=sh

Describe '_parse_branch_subject'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_parse_branch_subject.sh"

    It 'removes the type and ticket from a conventional branch'
        When call _parse_branch_subject 'feat/FOO-01/my-feature'
        The output should equal 'my-feature'
        The status should be success
    End

    It 'removes the type from a branch without a ticket'
        When call _parse_branch_subject 'feat/my-feature'
        The output should equal 'my-feature'
        The status should be success
    End

    It 'removes the ticket from a branch without a type'
        When call _parse_branch_subject 'FOO-01/my-feature'
        The output should equal 'my-feature'
        The status should be success
    End

    It 'leaves an unconventional branch unchanged'
        When call _parse_branch_subject 'main'
        The output should equal 'main'
        The status should be success
    End

    It 'keeps mixed case and special characters in the subject'
        When call _parse_branch_subject 'feat/FOO-01/My Feature!'
        The output should equal 'My Feature!'
        The status should be success
    End

    It 'returns nothing for an empty branch name'
        When call _parse_branch_subject ''
        The output should equal ''
        The status should be success
    End
End
