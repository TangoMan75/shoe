# shellcheck shell=sh

Describe '_is_linux'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_is_linux.sh"

    It 'returns true for Linux'
        uname() { printf 'Linux\n'; }

        When call _is_linux
        The status should be success
    End

    It 'returns false for Darwin'
        uname() { printf 'Darwin\n'; }

        When call _is_linux
        The status should be failure
    End
End
