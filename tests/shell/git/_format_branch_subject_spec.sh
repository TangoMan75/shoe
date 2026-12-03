# shellcheck shell=sh

Describe '_format_branch_subject'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_format_branch_subject.sh"

    It 'removes the type and ticket'
        When call _format_branch_subject 'feat/FOO-01/my-feature'
        The output should equal 'my-feature'
        The status should be success
    End

    It 'lowercases and replaces special characters'
        When call _format_branch_subject 'My Feature!'
        The output should equal 'my_feature'
        The status should be success
    End

    It 'removes trailing underscores'
        When call _format_branch_subject 'feature!'
        The output should equal 'feature'
        The status should be success
    End

    It 'squeezes spaces before replacing them'
        When call _format_branch_subject 'feat/my  feature'
        The output should equal 'my_feature'
        The status should be success
    End

    It 'keeps slashes and dashes'
        When call _format_branch_subject 'feat/FOO-01/my-feature'
        The output should equal 'my-feature'
        The status should be success
    End

    It 'returns nothing for an empty subject'
        When call _format_branch_subject ''
        The output should equal ''
        The status should be success
    End
End
