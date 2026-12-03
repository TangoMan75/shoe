# shellcheck shell=sh

Describe '_parse_branch_type'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_parse_branch_type.sh"

    It 'parses the type from a conventional branch'
        When call _parse_branch_type 'feat/FOO-01/foobar'
        The output should equal 'feat'
        The status should be success
    End

    It 'parses the type without a ticket'
        When call _parse_branch_type 'fix/foobar'
        The output should equal 'fix'
        The status should be success
    End

    It 'parses each supported conventional type'
        When call _parse_branch_type 'refactor/foobar'
        The output should equal 'refactor'
        The status should be success
    End

    It 'returns nothing for a branch without a type'
        When call _parse_branch_type 'main'
        The output should equal ''
        The status should be success
    End

    It 'returns nothing for an unknown type'
        When call _parse_branch_type 'unknown/foobar'
        The output should equal ''
        The status should be success
    End

    It 'returns nothing for an empty branch name'
        When call _parse_branch_type ''
        The output should equal ''
        The status should be success
    End
End
