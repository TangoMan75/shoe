# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_docker_status'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_docker_status.sh"

    _check_installed() { return 0; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        case "$1" in
            ps) printf 'id1\nid2\n' ;;
            inspect) printf 'abc123 my-container http://10.0.0.2 80/tcp\n' ;;
        esac
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'prints the container information table'
        When call _docker_status
        The status should be success
        The line 2 of output should equal 'abc123  my-container  http://10.0.0.2  80/tcp'
        The line 2 of contents of file "${__cmd_log__}" should include 'inspect --format'
        The line 2 of contents of file "${__cmd_log__}" should include 'id1 id2'
    End
End
