# shellcheck shell=sh

Describe '_parse_commit_pull_request'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_parse_commit_pull_request.sh"

    It 'parses the pull request number'
        When call _parse_commit_pull_request 'feat(foobar): FooBar (FOO-01) (#4321)'
        The output should equal '4321'
        The status should be success
    End

    It 'parses a pull request number without a ticket'
        When call _parse_commit_pull_request 'fix: Subject (#12)'
        The output should equal '12'
        The status should be success
    End

    It 'ignores an issue reference that is not a pull request'
        When call _parse_commit_pull_request 'fix: Subject #12'
        The output should equal ''
        The status should be success
    End

    It 'returns nothing when there is no pull request'
        When call _parse_commit_pull_request 'feat: Subject'
        The output should equal ''
        The status should be success
    End

    It 'returns nothing for an empty message'
        When call _parse_commit_pull_request ''
        The output should equal ''
        The status should be success
    End
End
