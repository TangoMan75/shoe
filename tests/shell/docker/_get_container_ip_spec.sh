# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_get_container_ip'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_get_container_ip.sh"

    _check_installed() { return 0; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        case "$*" in
            *'State.Running'*) printf '%s\n' "${__running__-}" ;;
            *'range .NetworkSettings.Networks'*) printf '%s\n' "${__range_ip__-}" ;;
            *'Networks.IPAddress'*) printf '%s\n' "${__ip__-}" ;;
        esac
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __running__ __ip__ __range_ip__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'returns the container ip'
        __running__='true'
        __ip__='172.17.0.2'

        When call _get_container_ip 'my-container'
        The status should be success
        The output should equal '172.17.0.2'
    End

    It 'falls back to the network range format on a missing default network'
        __running__='true'
        __ip__='<no value>'
        __range_ip__='10.1.2.3'

        When call _get_container_ip 'my-container'
        The status should be success
        The output should equal '10.1.2.3'
        The line 3 of contents of file "${__cmd_log__}" should include 'range .NetworkSettings.Networks'
    End

    It 'returns localhost when the ip is empty'
        __running__='true'
        __ip__=''

        When call _get_container_ip 'my-container'
        The status should be success
        The output should equal '127.0.0.1'
    End

    It 'fails when the container is not running'
        __running__='false'

        When call _get_container_ip 'my-container'
        The status should be failure
    End

    It 'fails with a missing parameter'
        When call _get_container_ip
        The status should be failure
        The error should equal 'error: _get_container_ip: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _get_container_ip 'a' 'b'
        The status should be failure
        The error should equal 'error: _get_container_ip: too many arguments (2)'
    End
End
