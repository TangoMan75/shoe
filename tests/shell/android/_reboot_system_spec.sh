# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_reboot_system'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_reboot_system.sh"

    _is_device_connected_with_adb() { [ -n "${__adb_connected__:-}" ]; }
    _is_device_connected_with_fastboot() { [ -n "${__fastboot_connected__:-}" ]; }

    adb() { printf 'adb %s\n' "$*"; }
    fastboot() { printf 'fastboot %s\n' "$*"; }

    Before 'saved_path="$PATH"; setup_stubs'
    After 'PATH="$saved_path"; unset __adb_connected__ __fastboot_connected__; teardown_stubs'

    It 'reboots with adb when a device is connected'
        __adb_connected__='true'

        When call _reboot_system
        The status should be success
        The line 1 of output should equal 'adb reboot system'
        The line 2 of output should equal 'adb reboot system'
    End

    It 'falls back to fastboot when only a bootloader is connected'
        __fastboot_connected__='true'

        When call _reboot_system
        The status should be success
        The line 1 of output should equal 'fastboot reboot'
        The line 2 of output should equal 'fastboot reboot'
    End

    It 'fails when no device is connected'
        When call _reboot_system
        The status should be failure
        The error should equal 'error: "_reboot_system" device not found.'
    End
End
