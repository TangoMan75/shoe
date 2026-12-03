# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_reboot_with_img'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_reboot_with_img.sh"

    _is_device_connected_with_fastboot() { [ -z "${__device_missing__:-}" ]; }

    fastboot() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __device_missing__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'boots the given image temporarily'
        __image__="${__tmp__}/boot.img"
        : > "${__image__}"

        When call _reboot_with_img "${__image__}"
        The status should be success
        The line 1 of output should equal "fastboot --verbose boot \"${__image__}\""
        The line 1 of contents of file "${__cmd_log__}" should equal "--verbose boot ${__image__}"
    End

    It 'fails when no device is in bootloader mode'
        __device_missing__='true'

        When call _reboot_with_img "${__tmp__}/boot.img"
        The status should be failure
        The error should equal 'error: please reboot to bootloader'
    End

    It 'fails with a missing parameter'
        When call _reboot_with_img
        The status should be failure
        The error should equal 'error: _reboot_with_img: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _reboot_with_img 'a' 'b'
        The status should be failure
        The error should equal 'error: _reboot_with_img: too many arguments (2)'
    End

    It 'fails when the image does not exist'
        When call _reboot_with_img "${__tmp__}/missing.img"
        The status should be failure
        The error should equal "error: _reboot_with_img: \"${__tmp__}/missing.img\" file not found"
    End
End
