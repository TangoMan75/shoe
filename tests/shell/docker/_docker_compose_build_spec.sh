# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_docker_compose_build'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_docker_compose_build.sh"

    _docker_compose() { printf 'docker compose'; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'builds without a compose file'
        When call _docker_compose_build
        The status should be success
        The line 1 of output should equal 'docker compose build'
        The line 1 of contents of file "${__cmd_log__}" should equal 'compose build'
    End

    It 'builds with the given compose file'
        __compose__="${__tmp__}/compose.yaml"
        printf 'services: {}\n' > "${__compose__}"

        When call _docker_compose_build "${__compose__}"
        The status should be success
        The line 1 of output should equal "docker compose --file \"${__compose__}\" build"
        The line 1 of contents of file "${__cmd_log__}" should equal "compose --file ${__compose__} build"
    End

    It 'fails when the compose file does not exist'
        When call _docker_compose_build "${__tmp__}/missing.yaml"
        The status should be failure
        The error should equal "error: _docker_compose_build: \"${__tmp__}/missing.yaml\" file not found"
    End

    It 'fails with too many arguments'
        When call _docker_compose_build 'a' 'b'
        The status should be failure
        The error should equal 'error: _docker_compose_build: too many arguments (2)'
    End
End
