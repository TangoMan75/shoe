# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_docker_compose'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_docker_compose.sh"

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'returns the compose plugin when docker compose is available'
        docker() { return 0; }

        When call _docker_compose
        The status should be success
        The output should equal 'docker compose'
    End

    It 'falls back to the standalone docker-compose binary'
        docker() { return 1; }
        stub docker-compose 'exit 0'

        When call _docker_compose
        The status should be success
        The output should equal 'docker-compose'
    End

    It 'exits when no compose implementation is available'
        docker() { return 1; }
        set_path "${__stub_dir__}"

        When run _docker_compose
        The status should be failure
        The error should include 'requires docker-compose or docker compose plugin'
    End
End
