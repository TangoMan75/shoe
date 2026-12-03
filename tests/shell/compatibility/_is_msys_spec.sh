# shellcheck shell=sh

Describe '_is_msys'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_is_msys.sh"

    It 'returns true for MSYS'
        uname() { printf 'MSYS_NT-10.0\n'; }

        When call _is_msys
        The status should be success
    End

    It 'returns true for MINGW'
        uname() { printf 'MINGW64_NT-10.0\n'; }

        When call _is_msys
        The status should be success
    End

    It 'returns false for Linux'
        uname() { printf 'Linux\n'; }

        When call _is_msys
        The status should be failure
    End
End
