# shellcheck shell=sh

Describe '_parse_commit_scope'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_parse_commit_scope.sh"

    It 'parses the scope from a scoped conventional commit'
        When call _parse_commit_scope 'feat(foobar): FooBar'
        The output should equal 'foobar'
        The status should be success
    End

    It 'keeps dashes and underscores in the scope'
        When call _parse_commit_scope 'feat(my-scope_x): FooBar'
        The output should equal 'my-scope_x'
        The status should be success
    End

    It 'returns nothing when the commit has no scope'
        When call _parse_commit_scope 'fix: Subject'
        The output should equal ''
        The status should be success
    End

    It 'returns nothing for a non conventional message'
        When call _parse_commit_scope 'Plain subject'
        The output should equal ''
        The status should be success
    End

    It 'returns nothing for an empty message'
        When call _parse_commit_scope ''
        The output should equal ''
        The status should be success
    End
End
