# shellcheck shell=sh

no_proc_version() { [ ! -r '/proc/version' ]; }

Describe '_is_wsl'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_is_wsl.sh"

    It 'returns true when WSL_DISTRO_NAME is set'
        unset WSL_INTEROP
        WSL_DISTRO_NAME='Ubuntu'

        When call _is_wsl
        The status should be success
    End

    It 'returns true when WSL_INTEROP is set'
        unset WSL_DISTRO_NAME
        WSL_INTEROP='/run/WSL/1_interop'

        When call _is_wsl
        The status should be success
    End

    It 'returns false without any marker'
        unset WSL_DISTRO_NAME WSL_INTEROP
        grep() { return 1; }

        When call _is_wsl
        The status should be failure
    End

    It 'returns true when the kernel version mentions Microsoft'
        Skip if 'no /proc/version' no_proc_version
        unset WSL_DISTRO_NAME WSL_INTEROP
        grep() { return 0; }

        When call _is_wsl
        The status should be success
    End
End
