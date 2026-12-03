# shellcheck shell=sh

Describe '_pwd'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_pwd.sh"

    Before 'realpath() { printf "%s" "${__script_path__}"; }'
    Before 'pwd() { printf "/current/directory"; }'

    Context 'when the script is not installed in a bin folder'
        Before '__script_path__="/opt/scripts/my-script"'

        It 'prints the script directory'
            When call _pwd
            The output should equal '/opt/scripts'
            The status should be success
        End
    End

    Context 'when the script is installed in /usr/bin'
        Before '__script_path__="/usr/bin/my-script"'

        It 'prints the current directory'
            When call _pwd
            The output should equal '/current/directory'
            The status should be success
        End
    End

    Context 'when the script is installed in /usr/local/bin'
        Before '__script_path__="/usr/local/bin/my-script"'

        It 'prints the current directory'
            When call _pwd
            The output should equal '/current/directory'
        End
    End

    Context 'when the script is installed in ~/.local/bin'
        Before '__script_path__="${HOME}/.local/bin/my-script"'

        It 'prints the current directory'
            When call _pwd
            The output should equal '/current/directory'
        End
    End
End
