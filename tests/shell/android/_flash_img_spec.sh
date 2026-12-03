# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_flash_img'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_flash_img.sh"

    _is_device_connected_with_fastboot() { [ -z "${__device_missing__:-}" ]; }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __device_missing__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'flashes the image to the given partition'
        stub fastboot 'printf "%s\n" "$*" >> "$__cmd_log__"'
        __image__="${__tmp__}/boot.img"
        : > "${__image__}"

        When call _flash_img "${__image__}" 'boot'
        The status should be success
        The line 1 of output should equal "fastboot --verbose flash \"boot\" \"${__image__}\""
        The line 1 of contents of file "${__cmd_log__}" should equal "--verbose flash boot ${__image__}"
    End

    It 'disables verity and verification when forced'
        stub fastboot 'printf "%s\n" "$*" >> "$__cmd_log__"'
        __image__="${__tmp__}/boot.img"
        : > "${__image__}"

        When call _flash_img "${__image__}" 'boot' 'true'
        The status should be success
        The line 1 of output should equal \
            "fastboot --verbose --disable-verity --disable-verification flash \"boot\" \"${__image__}\""
        The line 1 of contents of file "${__cmd_log__}" should equal \
            "--verbose --disable-verity --disable-verification flash boot ${__image__}"
    End

    It 'fails when no device is in bootloader mode'
        __device_missing__='true'

        When call _flash_img 'nonexistent.img' 'boot'
        The status should be failure
        The error should equal 'error: please reboot to bootloader'
    End

    It 'fails with missing parameters'
        When call _flash_img
        The status should be failure
        The error should equal 'error: _flash_img: some mandatory parameter is missing'
    End

    It 'fails with a missing partition'
        __image__="${__tmp__}/boot.img"
        : > "${__image__}"

        When call _flash_img "${__image__}"
        The status should be failure
        The error should equal 'error: _flash_img: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _flash_img 'a' 'b' 'c' 'd'
        The status should be failure
        The error should equal 'error: _flash_img: too many arguments (4)'
    End

    It 'fails when the image does not exist'
        When call _flash_img "${__tmp__}/missing.img" 'boot'
        The status should be failure
        The error should equal "error: _flash_img: \"${__tmp__}/missing.img\" file not found"
    End
End
