# shellcheck shell=sh

Describe '_check_commit_is_valid'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_check_commit_is_valid.sh"

    It 'accepts HEAD'
        When call _check_commit_is_valid 'HEAD'
        The output should equal 'true'
        The status should be success
    End

    It 'accepts a relative HEAD reference'
        When call _check_commit_is_valid 'HEAD~3'
        The output should equal 'true'
        The status should be success
    End

    It 'accepts a hexadecimal commit hash'
        When call _check_commit_is_valid 'deadbeef'
        The output should equal 'true'
        The status should be success
    End

    It 'rejects a HEAD reference without an offset'
        When call _check_commit_is_valid 'HEAD~'
        The output should equal 'false'
        The status should be success
    End

    It 'rejects a relative HEAD reference with a non numeric offset'
        When call _check_commit_is_valid 'HEAD~x'
        The output should equal 'false'
        The status should be success
    End

    It 'rejects uppercase hexadecimal characters'
        When call _check_commit_is_valid 'DEADBEEF'
        The output should equal 'false'
        The status should be success
    End

    It 'rejects a malformed hash'
        When call _check_commit_is_valid 'abc123z'
        The output should equal 'false'
        The status should be success
    End

    It 'rejects an empty value'
        When call _check_commit_is_valid ''
        The output should equal 'false'
        The status should be success
    End
End
