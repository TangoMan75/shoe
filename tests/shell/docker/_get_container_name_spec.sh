# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_get_container_name'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_get_container_name.sh"

    _check_installed() { return 0; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        printf '%s\n' "${__container_name__-my-container}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __container_name__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'returns the container name'
        When call _get_container_name 'abc123'
        The status should be success
        The output should equal 'my-container'
        The line 1 of contents of file "${__cmd_log__}" should equal \
            'inspect abc123 --format {{slice .Name 1}}'
    End

    It 'fails with a missing parameter'
        When call _get_container_name
        The status should be failure
        The error should equal 'error: _get_container_name: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _get_container_name 'a' 'b'
        The status should be failure
        The error should equal 'error: _get_container_name: too many arguments (2)'
    End
End
