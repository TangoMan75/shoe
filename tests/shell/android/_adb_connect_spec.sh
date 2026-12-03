# shellcheck shell=sh

# Colour constants are empty when stdout is not a terminal. Set them
# explicitly so assertions stay deterministic in every environment.
_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_adb_connect'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_adb_connect.sh"

    _check_installed() { return 0; }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'connects with the default port'
        stub adb 'printf "%s\n" "$*" >> "$__cmd_log__"'

        When call _adb_connect '192.168.1.2'
        The status should be success
        The line 1 of output should equal 'adb connect "192.168.1.2:5555"'
        The line 1 of contents of file "${__cmd_log__}" should equal 'connect 192.168.1.2:5555'
    End

    It 'connects with the given port'
        stub adb 'printf "%s\n" "$*" >> "$__cmd_log__"'

        When call _adb_connect '192.168.1.2' '4444'
        The status should be success
        The line 1 of output should equal 'adb connect "192.168.1.2:4444"'
        The line 1 of contents of file "${__cmd_log__}" should equal 'connect 192.168.1.2:4444'
    End

    It 'fails with a missing parameter'
        When call _adb_connect
        The status should be failure
        The error should equal 'error: _adb_connect: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _adb_connect 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _adb_connect: too many arguments (3)'
    End
End
