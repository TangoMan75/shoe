# shellcheck shell=sh

Describe '_is_cygwin'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_is_cygwin.sh"

    It 'returns true for Cygwin'
        uname() { printf 'CYGWIN_NT-10.0\n'; }

        When call _is_cygwin
        The status should be success
    End

    It 'returns false for Linux'
        uname() { printf 'Linux\n'; }

        When call _is_cygwin
        The status should be failure
    End
End
