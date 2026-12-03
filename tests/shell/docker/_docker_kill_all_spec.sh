# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_docker_kill_all'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_docker_kill_all.sh"

    _check_installed() { return 0; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        if [ "$1" = 'ps' ] && [ -n "${__containers__:-}" ]; then
            printf '%s\n' "${__containers__}"
        fi
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __containers__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'kills every running container'
        __containers__='alpha
beta'

        When call _docker_kill_all
        The status should be success
        The line 1 of output should include 'docker kill alpha beta'
        The line 2 of contents of file "${__cmd_log__}" should equal 'kill alpha beta'
    End

    It 'reports when no container is running'
        __containers__=''

        When call _docker_kill_all
        The status should be success
        The output should equal 'no running container'
        The contents of file "${__cmd_log__}" should equal 'ps --quiet --format {{.Names}}'
    End
End
