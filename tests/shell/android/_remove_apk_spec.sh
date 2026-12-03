# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_remove_apk'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_remove_apk.sh"

    _is_device_connected_with_adb() { [ -z "${__device_missing__:-}" ]; }

    adb() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __device_missing__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'uninstalls the package'
        When call _remove_apk 'com.example.app'
        The status should be success
        The line 1 of output should equal 'adb uninstall "com.example.app"'
        The line 1 of contents of file "${__cmd_log__}" should equal 'uninstall com.example.app'
    End

    It 'uninstalls the package for the current user when forced'
        When call _remove_apk 'com.example.app' 'true'
        The status should be success
        The line 1 of output should equal 'adb shell cmd package uninstall --user 0 "com.example.app"'
        The line 1 of contents of file "${__cmd_log__}" should equal 'shell cmd package uninstall --user 0 com.example.app'
    End

    It 'fails when adb uninstall fails'
        adb() { return 1; }

        When call _remove_apk 'com.example.app'
        The status should be failure
        The line 1 of output should equal 'adb uninstall "com.example.app"'
        The error should equal 'error: _remove_apk: could not remove "com.example.app"'
    End

    It 'fails when the forced uninstall fails'
        adb() { return 1; }

        When call _remove_apk 'com.example.app' 'true'
        The status should be failure
        The line 1 of output should include 'uninstall --user 0'
        The error should equal 'error: _remove_apk: could not remove "com.example.app"'
    End

    It 'fails when no device is connected'
        __device_missing__='true'

        When call _remove_apk 'com.example.app'
        The status should be failure
        The error should equal 'error: device not found'
    End

    It 'fails with a missing parameter'
        When call _remove_apk
        The status should be failure
        The error should equal 'error: _remove_apk: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _remove_apk 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _remove_apk: too many arguments (3)'
    End

    It 'rejects a package name containing shell syntax'
        When call _remove_apk 'com.example.app;reboot'
        The status should be failure
        The error should equal 'error: _remove_apk: invalid package name "com.example.app;reboot"'
        The contents of file "${__cmd_log__}" should equal ''
    End
End
