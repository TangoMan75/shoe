# shellcheck shell=sh

_DANGER=''
_DEFAULT=''

Describe '_is_device_connected_with_fastboot'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_is_device_connected_with_fastboot.sh"

    _check_installed() { return 0; }

    fastboot() {
        printf '%s\n' "${__devices__-}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"'
    After 'PATH="$saved_path"; unset __devices__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'succeeds when a device is listed'
        __devices__='ABC123	fastboot'

        When call _is_device_connected_with_fastboot
        The status should be success
    End

    It 'fails when no device is listed'
        __devices__=''

        When call _is_device_connected_with_fastboot
        The status should be failure
    End

    It 'reports a missing fastboot installation'
        _check_installed() { printf 'error: fastboot is not installed\n' >&2; return 1; }

        When call _is_device_connected_with_fastboot
        The status should be failure
        The error should equal 'error: fastboot is not installed'
    End
End
