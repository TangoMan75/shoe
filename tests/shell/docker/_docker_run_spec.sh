# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_docker_run'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_docker_run.sh"

    _check_installed() { return 0; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'runs the container'
        When call _docker_run 'alpine' 'my-container' 'echo hi'
        The status should be success
        The line 1 of output should equal \
            'docker run --detach --rm --interactive --tty --name "my-container" "alpine" echo hi'
        The line 1 of contents of file "${__cmd_log__}" should equal \
            'run --detach --rm --interactive --tty --name my-container alpine echo hi'
    End

    It 'mounts the volume when a folder is provided'
        __folder__="${__tmp__}/volume"
        mkdir -p "${__folder__}"

        When call _docker_run 'alpine' 'my-container' 'echo hi' "${__folder__}"
        The status should be success
        The line 1 of output should equal \
            "docker run --detach --rm --interactive --tty --volume=\"${__folder__}:/home\" --workdir=\"/home\" --name \"my-container\" \"alpine\" echo hi"
        The line 1 of contents of file "${__cmd_log__}" should equal \
            "run --detach --rm --interactive --tty --volume=${__folder__}:/home --workdir=/home --name my-container alpine echo hi"
    End

    It 'fails with missing parameters'
        When call _docker_run
        The status should be failure
        The error should equal 'error: _docker_run: some mandatory parameter is missing'
    End

    It 'fails when the command is missing'
        When call _docker_run 'alpine' 'my-container'
        The status should be failure
        The error should equal 'error: _docker_run: some mandatory parameter is missing'
    End

    It 'fails when the volume folder does not exist'
        When call _docker_run 'alpine' 'my-container' 'echo hi' "${__tmp__}/missing"
        The status should be failure
        The error should equal "error: _docker_run: \"${__tmp__}/missing\" folder not found"
    End

    It 'fails with too many arguments'
        When call _docker_run 'a' 'b' 'c' 'd' 'e'
        The status should be failure
        The error should equal 'error: _docker_run: too many arguments (5)'
    End
End
