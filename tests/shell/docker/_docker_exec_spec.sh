# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_docker_exec'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_docker_exec.sh"

    _check_installed() { return 0; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'executes the command in the container'
        When call _docker_exec 'my-container' 'echo hi'
        The status should be success
        The line 1 of output should equal 'docker exec --interactive --tty "my-container" echo hi'
        The line 1 of contents of file "${__cmd_log__}" should equal 'exec --interactive --tty my-container echo hi'
    End

    It 'executes the command as the given user'
        When call _docker_exec 'my-container' 'echo hi' 'www-data'
        The status should be success
        The line 1 of output should equal 'docker exec --interactive --tty --user "www-data" "my-container" echo hi'
        The line 1 of contents of file "${__cmd_log__}" should equal 'exec --interactive --tty --user www-data my-container echo hi'
    End

    It 'fails with missing parameters'
        When call _docker_exec
        The status should be failure
        The error should equal 'error: _docker_exec: some mandatory parameter is missing'
    End

    It 'fails with a missing command'
        When call _docker_exec 'my-container'
        The status should be failure
        The error should equal 'error: _docker_exec: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _docker_exec 'a' 'b' 'c' 'd'
        The status should be failure
        The error should equal 'error: _docker_exec: too many arguments (4)'
    End
End
