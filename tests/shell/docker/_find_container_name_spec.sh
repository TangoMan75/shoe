# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_find_container_name'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_find_container_name.sh"

    _check_installed() { return 0; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        case "$1" in
            ps) printf 'id1\nid2\n' ;;
            inspect) printf 'my-container\nweb-server\n' ;;
        esac
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'returns the first matching container name'
        When call _find_container_name 'my'
        The status should be success
        The output should equal 'my-container'
        The line 2 of contents of file "${__cmd_log__}" should equal \
            'inspect --format {{slice .Name 1}} id1 id2'
    End

    It 'sanitizes the search string before matching'
        When call _find_container_name 'm.y'
        The status should be success
        The output should equal 'my-container'
    End

    It 'returns nothing when no container matches'
        When call _find_container_name 'zzz'
        The status should be success
        The output should equal ''
    End

    It 'fails with a missing parameter'
        When call _find_container_name
        The status should be failure
        The error should equal 'error: _find_container_name: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _find_container_name 'a' 'b'
        The status should be failure
        The error should equal 'error: _find_container_name: too many arguments (2)'
    End
End
