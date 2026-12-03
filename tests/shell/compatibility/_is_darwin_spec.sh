# shellcheck shell=sh

Describe '_is_darwin'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_is_darwin.sh"

    It 'returns true for Darwin'
        uname() { printf 'Darwin\n'; }

        When call _is_darwin
        The status should be success
    End

    It 'returns false for Linux'
        uname() { printf 'Linux\n'; }

        When call _is_darwin
        The status should be failure
    End
End
