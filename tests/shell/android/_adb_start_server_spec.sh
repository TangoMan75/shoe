# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_adb_start_server'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_adb_start_server.sh"

    _check_installed() { return 0; }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'starts the adb server'
        stub adb 'printf "%s\n" "$*" >> "$__cmd_log__"'

        When call _adb_start_server
        The status should be success
        The line 1 of output should equal 'adb start-server'
        The line 1 of contents of file "${__cmd_log__}" should equal 'start-server'
    End
End
