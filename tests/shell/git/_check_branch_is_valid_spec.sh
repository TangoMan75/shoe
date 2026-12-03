# shellcheck shell=sh

Describe '_check_branch_is_valid'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_check_branch_is_valid.sh"

    It 'accepts a conventional branch name'
        When call _check_branch_is_valid 'feat/FOO-01/my_branch'
        The output should equal 'true'
        The status should be success
    End

    It 'accepts a plain branch name'
        When call _check_branch_is_valid 'main'
        The output should equal 'true'
        The status should be success
    End

    It 'rejects a branch name containing spaces'
        When call _check_branch_is_valid 'bad branch'
        The output should equal 'false'
        The status should be success
    End

    It 'rejects a branch name containing dots'
        When call _check_branch_is_valid 'bad.branch'
        The output should equal 'false'
        The status should be success
    End

    It 'rejects an empty branch name'
        When call _check_branch_is_valid ''
        The output should equal 'false'
        The status should be success
    End
End
