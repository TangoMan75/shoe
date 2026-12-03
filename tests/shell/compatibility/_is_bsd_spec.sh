# shellcheck shell=sh

Describe '_is_bsd'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_is_bsd.sh"

    It 'returns true for FreeBSD'
        uname() { printf 'FreeBSD\n'; }

        When call _is_bsd
        The status should be success
    End

    It 'returns true for OpenBSD'
        uname() { printf 'OpenBSD\n'; }

        When call _is_bsd
        The status should be success
    End

    It 'returns false for Linux'
        uname() { printf 'Linux\n'; }

        When call _is_bsd
        The status should be failure
    End
End
