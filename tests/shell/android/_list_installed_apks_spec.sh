# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_list_installed_apks'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_list_installed_apks.sh"

    _is_device_connected_with_adb() { [ -z "${__device_missing__:-}" ]; }

    adb() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        printf 'package:/data/app/com.example.app/base.apk\n'
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __device_missing__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'lists the installed packages'
        When call _list_installed_apks
        The status should be success
        The output should equal 'package:/data/app/com.example.app/base.apk'
        The line 1 of contents of file "${__cmd_log__}" should equal 'shell cmd package list packages -f'
    End

    It 'fails when no device is connected'
        __device_missing__='true'

        When call _list_installed_apks
        The status should be failure
        The error should equal 'error: device not found'
    End
End
