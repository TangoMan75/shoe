# shellcheck shell=sh

Describe '_user_exists'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_user_exists.sh"

    It 'returns success for the current user'
        When call _user_exists "$(id -un)"
        The status should be success
        The output should equal ''
    End

    It 'returns success for root'
        # Git Bash on Windows has no root user.
        Skip if 'there is no root user' is_windows

        When call _user_exists root
        The status should be success
    End

    It 'returns failure for an unknown user'
        When call _user_exists definitely-not-a-user-xyz
        The status should be failure
        The output should equal ''
    End

    It 'fails without a username'
        When call _user_exists
        The status should be failure
        The error should equal 'error: _user_exists: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _user_exists root nobody
        The status should be failure
        The error should equal 'error: _user_exists: too many arguments (2)'
    End
End
