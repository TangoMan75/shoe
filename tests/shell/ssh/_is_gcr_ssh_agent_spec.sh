# shellcheck shell=sh

Describe '_is_gcr_ssh_agent'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/ssh/_is_gcr_ssh_agent.sh"

    It 'returns success for the gcr ssh agent socket'
        SSH_AUTH_SOCK='/run/user/1000/gcr/ssh'

        When call _is_gcr_ssh_agent
        The status should be success
    End

    It 'returns failure for another socket'
        SSH_AUTH_SOCK='/tmp/ssh-agent.socket'

        When call _is_gcr_ssh_agent
        The status should be failure
    End

    It 'returns failure when SSH_AUTH_SOCK is empty'
        SSH_AUTH_SOCK=''

        When call _is_gcr_ssh_agent
        The status should be failure
    End

    It 'returns failure for a nested gcr path that is not the agent'
        SSH_AUTH_SOCK='/tmp/gcr/ssh-something-else'

        When call _is_gcr_ssh_agent
        The status should be failure
    End
End
