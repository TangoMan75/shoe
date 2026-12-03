# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_get_container_id'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_get_container_id.sh"

    _check_installed() { return 0; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        if [ -n "${__inspect_fails__:-}" ]; then
            return 1
        fi
        printf '%s\n' "${__container_id__-abcdef012345}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __container_id__ __inspect_fails__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'returns the truncated container id by default'
        When call _get_container_id 'abc123'
        The status should be success
        The output should equal 'abcdef012345'
        The line 1 of contents of file "${__cmd_log__}" should equal \
            'inspect abc123 --format={{truncate .Id 13}}'
    End

    It 'returns the full container id when truncate is false'
        __container_id__='abcdef0123456789'

        When call _get_container_id 'abc123' 'false'
        The status should be success
        The output should equal 'abcdef0123456789'
        The line 1 of contents of file "${__cmd_log__}" should equal \
            'inspect abc123 --format={{.Id}}'
    End

    It 'fails when docker inspect fails for a full id'
        __inspect_fails__='true'

        When call _get_container_id 'abc123' 'false'
        The status should be failure
    End

    It 'fails with a missing parameter'
        When call _get_container_id
        The status should be failure
        The error should equal 'error: _get_container_id: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _get_container_id 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _get_container_id: too many arguments (3)'
    End
End
