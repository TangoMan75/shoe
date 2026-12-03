# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_docker_rm'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_docker_rm.sh"

    _check_installed() { return 0; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'removes the given container'
        When call _docker_rm 'my-container'
        The status should be success
        The line 1 of output should equal 'docker rm "my-container"'
        The line 1 of contents of file "${__cmd_log__}" should equal 'rm my-container'
    End

    It 'fails with a missing parameter'
        When call _docker_rm
        The status should be failure
        The error should equal 'error: _docker_rm: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _docker_rm 'a' 'b'
        The status should be failure
        The error should equal 'error: _docker_rm: too many arguments (2)'
    End
End
