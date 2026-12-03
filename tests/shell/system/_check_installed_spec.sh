# shellcheck shell=sh

Describe '_check_installed'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_is_installed.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_get_package_name.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_check_installed.sh"

    # The message uses the running script name; pin it for readable assertions.
    Before 'basename() { printf "test.sh"; }'

    Context 'when the command is installed'
        It 'returns success without output'
            When call _check_installed sh
            The status should be success
            The output should equal ''
        End
    End

    Context 'when the command is missing'
        It 'prints the package to install and exits with failure'
            When run _check_installed my-nonexistent-command-xyz
            The status should be failure
            The error should equal "error: \"test.sh\" requires my-nonexistent-command-xyz, try: 'sudo apt-get install -y my-nonexistent-command-xyz'"
        End

        It 'resolves the debian package name'
            # BusyBox and some distributions ship ifconfig, so force the
            # "command is missing" branch instead of depending on the host.
            _is_installed() { return 1; }

            When run _check_installed ifconfig
            The status should be failure
            The error should include 'net-tools'
        End
    End

    Context 'with invalid arguments'
        It 'fails without a command'
            When call _check_installed
            The status should be failure
            The error should equal 'error: _check_installed: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _check_installed sh ls bash
            The status should be failure
            The error should equal 'error: _check_installed: too many arguments (3)'
        End
    End
End
