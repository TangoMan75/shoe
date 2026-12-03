# shellcheck shell=sh

Describe '_remove'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_get_package_name.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_remove.sh"

    Before '_package_manager() { printf "apt"; }'
    Before 'sudo() { printf "sudo %s\n" "$*"; }'
    Before 'flatpak() { printf "flatpak %s\n" "$*"; }'

    Context 'when the package is not installed'
        Before '_is_installed() { return 1; }'

        It 'does nothing and returns success'
            When call _remove my-command
            The status should be success
            The output should equal ''
        End
    End

    Context 'when the package is installed'
        Before '_is_installed() { [ "$1" != "missing-manager" ]; }'

        It 'removes with the default package manager'
            When call _remove my-command
            The status should be success
            The output should include 'sudo apt remove --yes "my-command"'
        End

        It 'resolves the debian package name'
            When call _remove adb
            The status should be success
            The output should include 'sudo apt remove --yes "android-tools-adb"'
        End

        It 'exits when the package manager is missing'
            When run _remove my-command missing-manager
            The status should be failure
            The error should equal 'error: _remove "missing-manager" package manager not found!'
        End

        Parameters
            'apk'      'sudo apk del'
            'apt-get'  'sudo apt-get remove --assume-yes'
            'aptitude' 'sudo aptitude remove --yes'
            'dnf'      'sudo dnf remove --assumeyes --nogpgcheck -y'
            'flatpak'  'flatpak remove --non-interactive'
            'nala'     'sudo nala remove --assume-yes'
            'pacman'   'sudo pacman -Rns'
            'snap'     'sudo snap remove'
            'yum'      'sudo yum remove --assumeyes'
            'zypper'   'sudo zypper remove --non-interactive'
        End

        It "removes with the ${1} package manager"
            When call _remove my-command "$1"
            The status should be success
            The output should include "$2"
        End
    End

    Context 'with invalid arguments'
        It 'fails without a package'
            When call _remove
            The status should be failure
            The error should equal 'error: _remove: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _remove a b c
            The status should be failure
            The error should equal 'error: _remove: too many arguments (3)'
        End
    End
End
