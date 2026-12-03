# shellcheck shell=sh

Describe '_open'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_open.sh"

    It 'returns start for cygwin'
        _os_type() { printf 'cygwin'; }

        When call _open
        The output should equal 'start'
        The status should be success
    End

    It 'returns start for msys'
        _os_type() { printf 'msys'; }

        When call _open
        The output should equal 'start'
        The status should be success
    End

    It 'returns open for darwin'
        _os_type() { printf 'darwin'; }

        When call _open
        The output should equal 'open'
        The status should be success
    End

    It 'returns xdg-open for linux'
        _os_type() { printf 'linux'; }

        When call _open
        The output should equal 'xdg-open'
        The status should be success
    End

    It 'fails when the os type cannot be resolved'
        _os_type() { return 1; }

        When run _open
        The status should be failure
    End

    It 'fails for an unhandled os type'
        _os_type() { printf 'bsd'; }

        When run _open
        The status should be failure
        The error should equal 'error: _open: no default handler for os type: "bsd"'
    End
End
