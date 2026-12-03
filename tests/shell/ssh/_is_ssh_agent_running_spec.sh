# shellcheck shell=sh

Describe '_is_ssh_agent_running'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/ssh/_is_ssh_agent_running.sh"

    python3_missing() { ! command -v python3 >/dev/null 2>&1; }

    # The reachable agent is simulated with a unix socket created by
    # python3: Git Bash on Windows cannot create one, and the BSD images do
    # not all ship python3. Checked in a block-level Skip so the Before hook
    # does not fail before the example gets a chance to skip.
    socket_unavailable() {
        is_windows || python3_missing
    }

    create_unix_socket() {
        command -v python3 >/dev/null 2>&1 || return 1
        python3 -c 'import socket, sys
sock = socket.socket(socket.AF_UNIX)
sock.bind(sys.argv[1])' "$1" 2>/dev/null
    }

    setup_agent_env() {
        work="$(temp_dir)"
        record="${work}/record"
        socket="${work}/agent.sock"
        SSH_AUTH_SOCK=''
    }

    teardown_agent_env() {
        rm -rf "${work}"
    }

    Before 'setup_agent_env'
    After 'teardown_agent_env'

    It 'fails with too many arguments'
        When call _is_ssh_agent_running 'a' 'b'
        The status should be failure
        The error should include '_is_ssh_agent_running: too many arguments (2)'
    End

    It 'fails when no socket is advertised'
        When call _is_ssh_agent_running
        The status should be failure
    End

    It 'fails when the socket does not exist'
        When call _is_ssh_agent_running "${work}/missing.sock"
        The status should be failure
    End

    It 'fails when the path is a regular file'
        : > "${work}/regular"
        SSH_AUTH_SOCK="${work}/regular"

        When call _is_ssh_agent_running
        The status should be failure
    End

    Context 'with a reachable agent'
        Skip if 'a unix socket cannot be created' socket_unavailable

        setup_stub() {
            setup_stubs
            stub ssh-add "printf '%s\\n' \"\$SSH_AUTH_SOCK\" > ${record}; exit 1"
            create_unix_socket "${socket}"
        }

        Before 'setup_stub'
        After 'teardown_stubs'

        It 'returns success when the agent has no identity'
            When call _is_ssh_agent_running "${socket}"
            The status should be success
            The contents of file "${record}" should equal "${socket}"
        End

        It 'returns success when the agent has identities'
            stub ssh-add "printf '%s\\n' \"\$SSH_AUTH_SOCK\" > ${record}; exit 0"
            SSH_AUTH_SOCK="${socket}"

            When call _is_ssh_agent_running
            The status should be success
            The contents of file "${record}" should equal "${socket}"
        End

        It 'returns failure when no agent answers'
            stub ssh-add 'exit 2'

            When call _is_ssh_agent_running "${socket}"
            The status should be failure
        End
    End
End
