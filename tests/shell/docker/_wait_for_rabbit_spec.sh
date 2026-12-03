# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''
_WARNING=''
_SUCCESS=''

Describe '_wait_for_rabbit'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/docker/_wait_for_rabbit.sh"

    _check_installed() { return 0; }
    # The real spinner sleeps 0.1s per frame; stub it to keep tests fast.
    _spin() { :; }

    docker() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        if [ "${__failures__:-0}" -gt 0 ]; then
            __failures__=$((__failures__ - 1))

            return 1
        fi

        return 0
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __failures__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'waits until rabbitmq is ready'
        When call _wait_for_rabbit 'my-rabbit'
        The status should be success
        The line 1 of output should equal 'Waiting for "my-rabbit" to start.'
        The line 2 of output should equal '"my-rabbit" is runnning.'
        The line 1 of contents of file "${__cmd_log__}" should equal \
            'exec my-rabbit rabbitmqctl await_startup'
    End

    It 'retries until rabbitmq answers'
        __failures__='2'

        When call _wait_for_rabbit 'my-rabbit'
        The status should be success
        The line 1 of output should equal 'Waiting for "my-rabbit" to start.'
        The line 3 of contents of file "${__cmd_log__}" should equal \
            'exec my-rabbit rabbitmqctl await_startup'
    End

    It 'fails when rabbitmq does not start in time'
        __failures__='1000'

        When call _wait_for_rabbit 'my-rabbit'
        The status should be failure
        The line 1 of output should equal 'Waiting for "my-rabbit" to start.'
        The error should include '_wait_for_rabbit: "my-rabbit" did not start in time'
    End

    It 'fails with a missing parameter'
        When call _wait_for_rabbit
        The status should be failure
        The error should equal 'error: _wait_for_rabbit: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _wait_for_rabbit 'a' 'b'
        The status should be failure
        The error should equal 'error: _wait_for_rabbit: too many arguments (2)'
    End
End
