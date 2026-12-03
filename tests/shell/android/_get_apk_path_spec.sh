# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_get_apk_path'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_get_apk_path.sh"

    _is_device_connected_with_adb() { [ -z "${__device_missing__:-}" ]; }

    adb() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        printf 'package:/data/app/com.example.app/base.apk\n'
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __device_missing__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'prints the remote apk path'
        When call _get_apk_path 'com.example.app'
        The status should be success
        The output should equal '/data/app/com.example.app/base.apk'
        The line 1 of contents of file "${__cmd_log__}" should equal 'shell cmd package path com.example.app'
    End

    It 'fails when no device is connected'
        __device_missing__='true'

        When call _get_apk_path 'com.example.app'
        The status should be failure
        The error should equal 'error: device not found'
    End

    It 'fails with a missing parameter'
        When call _get_apk_path
        The status should be failure
        The error should equal 'error: _get_apk_path: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _get_apk_path 'a' 'b'
        The status should be failure
        The error should equal 'error: _get_apk_path: too many arguments (2)'
    End

    It 'rejects a package name containing shell syntax'
        When call _get_apk_path '../etc/passwd; rm -rf /'
        The status should be failure
        The error should equal 'error: _get_apk_path: invalid package name "../etc/passwd; rm -rf /"'
        The contents of file "${__cmd_log__}" should equal ''
    End
End
