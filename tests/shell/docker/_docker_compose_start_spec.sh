# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_docker_compose_start'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_docker_compose_start.sh"

    _docker_compose() { printf 'docker compose'; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'starts without a compose file'
        When call _docker_compose_start
        The status should be success
        The line 1 of output should equal 'docker compose up --detach --remove-orphans'
        The line 1 of contents of file "${__cmd_log__}" should equal 'compose up --detach --remove-orphans'
    End

    It 'starts with the given compose file'
        __compose__="${__tmp__}/compose.yaml"
        printf 'services: {}\n' > "${__compose__}"

        When call _docker_compose_start "${__compose__}"
        The status should be success
        The line 1 of output should equal "docker compose --file \"${__compose__}\" up --detach --remove-orphans"
        The line 1 of contents of file "${__cmd_log__}" should equal \
            "compose --file ${__compose__} up --detach --remove-orphans"
    End

    It 'starts with the given compose and env files'
        __compose__="${__tmp__}/compose.yaml"
        __env__="${__tmp__}/.env"
        printf 'services: {}\n' > "${__compose__}"
        printf 'APP_ENV=dev\n' > "${__env__}"

        When call _docker_compose_start "${__compose__}" "${__env__}"
        The status should be success
        The line 1 of output should equal \
            "docker compose --file \"${__compose__}\" --env-file \"${__env__}\" up --detach --remove-orphans"
        The line 1 of contents of file "${__cmd_log__}" should equal \
            "compose --file ${__compose__} --env-file ${__env__} up --detach --remove-orphans"
    End

    It 'fails when the compose file does not exist'
        When call _docker_compose_start "${__tmp__}/missing.yaml"
        The status should be failure
        The error should equal "error: _docker_compose_start: \"${__tmp__}/missing.yaml\" file not found"
    End

    It 'fails when the env file does not exist'
        __compose__="${__tmp__}/compose.yaml"
        printf 'services: {}\n' > "${__compose__}"

        When call _docker_compose_start "${__compose__}" "${__tmp__}/missing.env"
        The status should be failure
        The error should equal "error: _docker_compose_start: \"${__tmp__}/missing.env\" file not found"
    End

    It 'fails with too many arguments'
        When call _docker_compose_start 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _docker_compose_start: too many arguments (3)'
    End
End
