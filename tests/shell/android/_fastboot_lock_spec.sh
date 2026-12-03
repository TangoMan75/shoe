# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_fastboot_lock'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_fastboot_lock.sh"

    _is_device_connected_with_fastboot() { [ -z "${__device_missing__:-}" ]; }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __device_missing__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'locks the bootloader and flashing'
        stub fastboot 'printf "%s\n" "$*" >> "$__cmd_log__"'

        When call _fastboot_lock
        The status should be success
        The line 1 of output should equal 'fastboot oem lock'
        The line 2 of output should equal 'fastboot flashing lock'
        The line 1 of contents of file "${__cmd_log__}" should equal 'oem lock'
        The line 2 of contents of file "${__cmd_log__}" should equal 'flashing lock'
    End

    It 'fails when no device is in bootloader mode'
        __device_missing__='true'

        When call _fastboot_lock
        The status should be failure
        The error should equal 'error: please reboot to bootloader'
    End
End
