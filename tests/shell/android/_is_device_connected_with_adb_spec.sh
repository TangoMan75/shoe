# shellcheck shell=sh

_DANGER=''
_DEFAULT=''

Describe '_is_device_connected_with_adb'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_is_device_connected_with_adb.sh"

    _check_installed() { return 0; }

    adb() {
        printf '%s\n' "${__devices__-}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"'
    After 'PATH="$saved_path"; unset __devices__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'succeeds when a device is ready'
        __devices__='List of devices attached
ABC123	device'

        When call _is_device_connected_with_adb
        The status should be success
    End

    It 'fails when the device is offline'
        __devices__='List of devices attached
ABC123	offline'

        When call _is_device_connected_with_adb
        The status should be failure
    End

    It 'fails when the device is unauthorized'
        __devices__='List of devices attached
ABC123	unauthorized'

        When call _is_device_connected_with_adb
        The status should be failure
    End

    It 'fails when only the header is printed'
        __devices__='List of devices attached'

        When call _is_device_connected_with_adb
        The status should be failure
    End

    It 'fails when adb prints nothing'
        __devices__=''

        When call _is_device_connected_with_adb
        The status should be failure
    End

    It 'reports a missing adb installation'
        _check_installed() { printf 'error: adb is not installed\n' >&2; return 1; }

        When call _is_device_connected_with_adb
        The status should be failure
        The error should equal 'error: adb is not installed'
    End
End
