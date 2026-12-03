# shellcheck shell=sh

Describe '_format_type'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_format_type.sh"

    It 'lowercases the type'
        When call _format_type 'Feat'
        The output should equal 'feat'
        The status should be success
    End

    It 'replaces special characters and spaces with underscores'
        When call _format_type ' Feat Scope!! '
        The output should equal '_feat_scope'
        The status should be success
    End

    It 'removes trailing underscores'
        When call _format_type 'FEAT!!'
        The output should equal 'feat'
        The status should be success
    End

    It 'keeps underscores and dashes'
        When call _format_type 'fix_me-now'
        The output should equal 'fix_me-now'
        The status should be success
    End

    It 'returns nothing for an empty type'
        When call _format_type ''
        The output should equal ''
        The status should be success
    End
End
