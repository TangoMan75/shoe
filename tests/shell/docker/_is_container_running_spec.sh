# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_is_container_running'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_is_container_running.sh"

    _check_installed() { return 0; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        printf '%s\n' "${__running__-}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __running__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'succeeds when the container is running'
        __running__='true'

        When call _is_container_running 'my-container'
        The status should be success
        The line 1 of contents of file "${__cmd_log__}" should equal \
            'inspect my-container --format {{.State.Running}}'
    End

    It 'fails when the container is stopped'
        __running__='false'

        When call _is_container_running 'my-container'
        The status should be failure
    End

    It 'fails when docker inspect fails'
        docker() { return 1; }

        When call _is_container_running 'my-container'
        The status should be failure
    End

    It 'fails with a missing parameter'
        When call _is_container_running
        The status should be failure
        The error should equal 'error: _is_container_running: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _is_container_running 'a' 'b'
        The status should be failure
        The error should equal 'error: _is_container_running: too many arguments (2)'
    End
End
