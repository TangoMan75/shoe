# shellcheck shell=sh

Describe '_parse_commit_type'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_parse_commit_type.sh"

    It 'parses the type from a scoped conventional commit'
        When call _parse_commit_type 'feat(scope): Subject'
        The output should equal 'feat'
        The status should be success
    End

    It 'parses the type from a breaking change commit'
        When call _parse_commit_type 'fix!: Subject'
        The output should equal 'fix'
        The status should be success
    End

    It 'parses the type from a scoped breaking change commit'
        When call _parse_commit_type 'chore(deps)!: bump dependencies'
        The output should equal 'chore'
        The status should be success
    End

    It 'returns nothing for a non conventional message'
        When call _parse_commit_type 'Plain subject'
        The output should equal ''
        The status should be success
    End

    It 'returns nothing for an empty message'
        When call _parse_commit_type ''
        The output should equal ''
        The status should be success
    End
End
