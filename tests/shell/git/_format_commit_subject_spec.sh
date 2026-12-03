# shellcheck shell=sh

Describe '_format_commit_subject'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_format_commit_subject.sh"

    It 'removes the type, scope, ticket and pull request'
        When call _format_commit_subject 'feat(scope): Subject (FOO-01) (#4321)'
        The output should equal 'Subject'
        The status should be success
    End

    It 'removes a breaking change marker'
        When call _format_commit_subject 'fix!: Subject'
        The output should equal 'Subject'
        The status should be success
    End

    It 'squeezes spaces and strips trailing spaces'
        When call _format_commit_subject 'feat: Hello   World  '
        The output should equal 'Hello World'
        The status should be success
    End

    It 'leaves a non conventional subject unchanged'
        When call _format_commit_subject 'Plain subject'
        The output should equal 'Plain subject'
        The status should be success
    End

    It 'returns nothing for an empty subject'
        When call _format_commit_subject ''
        The output should equal ''
        The status should be success
    End
End
