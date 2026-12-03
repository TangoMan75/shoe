# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_adb_sideload'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_adb_sideload.sh"

    _is_device_connected_with_adb() { [ -z "${__device_missing__:-}" ]; }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __device_missing__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'sideloads the given package'
        stub adb 'printf "%s\n" "$*" >> "$__cmd_log__"'
        __package__="${__tmp__}/ota.zip"
        : > "${__package__}"

        When call _adb_sideload "${__package__}"
        The status should be success
        The line 1 of output should equal "adb sideload \"${__package__}\""
        The line 1 of contents of file "${__cmd_log__}" should equal "sideload ${__package__}"
    End

    It 'fails when no device is connected'
        __device_missing__='true'

        When call _adb_sideload "${__tmp__}/ota.zip"
        The status should be failure
        The error should equal 'error: device not found'
    End

    It 'fails with a missing parameter'
        When call _adb_sideload
        The status should be failure
        The error should equal 'error: _adb_sideload: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _adb_sideload 'a' 'b'
        The status should be failure
        The error should equal 'error: _adb_sideload: too many arguments (2)'
    End

    It 'fails when the package does not exist'
        When call _adb_sideload "${__tmp__}/missing.zip"
        The status should be failure
        The error should equal "error: _adb_sideload: \"${__tmp__}/missing.zip\" file not found"
    End
End
