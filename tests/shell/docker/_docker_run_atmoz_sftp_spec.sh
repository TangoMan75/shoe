# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_docker_run_atmoz_sftp'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_docker_run_atmoz_sftp.sh"

    _check_installed() { return 0; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'runs the sftp container on the bridge network'
        When call _docker_run_atmoz_sftp 'user' 'pass'
        The status should be success
        The line 1 of output should equal \
            'docker run --network "bridge" --publish 22:22 --detach --rm --name atmoz_sftp atmoz/sftp "user:pass"'
        The line 1 of contents of file "${__cmd_log__}" should equal \
            'run --network bridge --publish 22:22 --detach --rm --name atmoz_sftp atmoz/sftp user:pass'
    End

    It 'uses the given network mode'
        When call _docker_run_atmoz_sftp 'user' 'pass' 'host'
        The status should be success
        The line 1 of output should include '--network "host"'
        The line 1 of contents of file "${__cmd_log__}" should equal \
            'run --network host --publish 22:22 --detach --rm --name atmoz_sftp atmoz/sftp user:pass'
    End

    It 'mounts the given folder'
        __folder__="${__tmp__}/shared"
        mkdir -p "${__folder__}"

        When call _docker_run_atmoz_sftp 'user' 'pass' 'bridge' "${__folder__}"
        The status should be success
        The line 1 of output should include "--volume=\"${__folder__}:/home/shared\""
        The line 1 of contents of file "${__cmd_log__}" should equal \
            "run --volume=${__folder__}:/home/shared --network bridge --publish 22:22 --detach --rm --name atmoz_sftp atmoz/sftp user:pass"
    End

    It 'fails with missing parameters'
        When call _docker_run_atmoz_sftp
        The status should be failure
        The error should equal 'error: _docker_run_atmoz_sftp: some mandatory parameter is missing'
    End

    It 'fails when the folder does not exist'
        When call _docker_run_atmoz_sftp 'user' 'pass' 'bridge' "${__tmp__}/missing"
        The status should be failure
        The error should equal "error: _docker_run_atmoz_sftp: \"${__tmp__}/missing\" folder not found"
    End

    It 'fails with too many arguments'
        When call _docker_run_atmoz_sftp 'a' 'b' 'c' 'd' 'e'
        The status should be failure
        The error should equal 'error: _docker_run_atmoz_sftp: too many arguments (5)'
    End
End
