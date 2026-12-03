# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_fastboot_unlock'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_fastboot_unlock.sh"

    _is_device_connected_with_fastboot() { [ -z "${__device_missing__:-}" ]; }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __device_missing__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'unlocks the bootloader and flashing'
        stub fastboot 'printf "%s\n" "$*" >> "$__cmd_log__"'

        When call _fastboot_unlock
        The status should be success
        The line 1 of output should equal 'fastboot oem unlock || true'
        The line 1 of contents of file "${__cmd_log__}" should equal 'oem unlock'
        The line 2 of contents of file "${__cmd_log__}" should equal 'flashing unlock'
        The line 3 of contents of file "${__cmd_log__}" should equal 'flashing unlock_critical'
    End

    It 'succeeds even when fastboot fails'
        # The stub is a script: "return" outside a function is an error and
        # prints to stderr, which ShellSpec reports as an unexpected warning.
        stub fastboot 'printf "%s\n" "$*" >> "$__cmd_log__"; exit 1'

        When call _fastboot_unlock
        The status should be success
        The line 1 of output should equal 'fastboot oem unlock || true'
        The line 3 of contents of file "${__cmd_log__}" should equal 'flashing unlock_critical'
    End

    It 'fails when no device is in bootloader mode'
        __device_missing__='true'

        When call _fastboot_unlock
        The status should be failure
        The error should equal 'error: please reboot to bootloader'
    End
End
