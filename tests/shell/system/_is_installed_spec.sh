# shellcheck shell=sh

Describe '_is_installed'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_is_installed.sh"

    Context 'when the command is an executable in PATH'
        Before 'setup_stubs'
        After 'teardown_stubs'

        It 'returns success'
            stub my-command 'exit 0'
            When call _is_installed my-command
            The status should be success
            The output should equal ''
        End

        It 'returns failure for a non executable file in PATH'
            # Any existing file is executable for test -x on Windows.
            Skip if 'executable bits are not reported' is_windows

            printf '#!/bin/sh\n' > "${__stub_dir__}/not-executable"
            chmod -x "${__stub_dir__}/not-executable"
            When call _is_installed not-executable
            The status should be failure
        End
    End

    Context 'when the command is not in PATH'
        Before 'setup_stubs'
        After 'teardown_stubs'

        It 'returns failure'
            When call _is_installed my-nonexistent-command-xyz
            The status should be failure
            The output should equal ''
        End

        It 'returns success when dpkg reports the package as installed'
            stub dpkg 'printf "Status: install ok installed\n"'
            When call _is_installed fake-deb-package
            The status should be success
        End

        It 'returns failure when dpkg does not know the package'
            stub dpkg 'printf "dpkg-query: package not installed\n" >&2; exit 1'
            When call _is_installed fake-deb-package
            The status should be failure
        End
    End

    Context 'with invalid arguments'
        It 'fails without a command'
            When call _is_installed
            The status should be failure
            The error should equal 'error: _is_installed: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _is_installed sh ls
            The status should be failure
            The error should equal 'error: _is_installed: too many arguments (2)'
        End
    End
End
