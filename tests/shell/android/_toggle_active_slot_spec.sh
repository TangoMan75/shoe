# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_toggle_active_slot'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_toggle_active_slot.sh"

    _is_device_connected_with_fastboot() { [ -z "${__device_missing__:-}" ]; }

    fastboot() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __device_missing__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'switches to the other active slot'
        When call _toggle_active_slot
        The status should be success
        The line 1 of output should equal 'fastboot set_active other'
        The line 1 of contents of file "${__cmd_log__}" should equal 'set_active other'
    End

    It 'fails when no device is in bootloader mode'
        __device_missing__='true'

        When call _toggle_active_slot
        The status should be failure
        The error should equal 'error: please reboot to bootloader'
    End
End
