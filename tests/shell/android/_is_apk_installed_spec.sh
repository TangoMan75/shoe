# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_is_apk_installed'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_is_apk_installed.sh"

    _is_device_connected_with_adb() { [ -z "${__device_missing__:-}" ]; }

    adb() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        if [ -n "${__apk_path__:-}" ]; then
            printf '%s\n' "${__apk_path__}"
        fi
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __device_missing__ __apk_path__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'succeeds when the package is installed'
        __apk_path__='/data/app/com.example.app/base.apk'

        When call _is_apk_installed 'com.example.app'
        The status should be success
        The line 1 of contents of file "${__cmd_log__}" should equal 'shell cmd package path com.example.app'
    End

    It 'fails when the package is not installed'
        __apk_path__=''

        When call _is_apk_installed 'com.example.app'
        The status should be failure
    End

    It 'fails when no device is connected'
        __device_missing__='true'

        When call _is_apk_installed 'com.example.app'
        The status should be failure
        The error should equal 'error: device not found'
    End

    It 'fails with a missing parameter'
        When call _is_apk_installed
        The status should be failure
        The error should equal 'error: _is_apk_installed: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _is_apk_installed 'a' 'b'
        The status should be failure
        The error should equal 'error: _is_apk_installed: too many arguments (2)'
    End

    It 'rejects a package name containing shell syntax'
        When call _is_apk_installed 'com.example;reboot'
        The status should be failure
        The error should equal 'error: _is_apk_installed: invalid package name "com.example;reboot"'
        The contents of file "${__cmd_log__}" should equal ''
    End
End
