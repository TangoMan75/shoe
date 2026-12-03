# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_docker_run_whoami'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_docker_run_whoami.sh"

    _check_installed() { return 0; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'runs the whoami container'
        When call _docker_run_whoami
        The status should be success
        The line 1 of output should equal 'docker run --detach --publish-all --rm --name whoami traefik/whoami'
        The line 1 of contents of file "${__cmd_log__}" should equal \
            'run --detach --publish-all --rm --name whoami traefik/whoami'
    End

    It 'fails with unexpected arguments'
        When call _docker_run_whoami 'unexpected'
        The status should be failure
        The error should equal 'error: _docker_run_whoami: too many arguments (1)'
    End
End
