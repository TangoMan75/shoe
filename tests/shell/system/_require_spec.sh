# shellcheck shell=sh

Describe '_require'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_get_package_name.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_require.sh"

    Before '_package_manager() { printf "apt"; }'
    Before 'sudo() { printf "sudo %s\n" "$*"; }'
    Before 'flatpak() { printf "flatpak %s\n" "$*"; }'

    Context 'when the package is already installed'
        Before '_is_installed() { return 0; }'

        It 'does nothing and returns success'
            When call _require my-command
            The status should be success
            The output should equal ''
        End
    End

    Context 'when the package is missing'
        # Only the package managers are reported as installed.
        Before '_is_installed() {
            case "$1" in
                apk|apt|apt-get|aptitude|dnf|flatpak|nala|pacman|snap|yum|zypper) return 0 ;;
            esac
            return 1
        }'

        It 'installs with the default package manager'
            When call _require my-command
            The status should be success
            The output should include 'sudo apt install --yes "my-command"'
        End

        It 'resolves the debian package name'
            When call _require fastboot
            The status should be success
            The output should include 'sudo apt install --yes "android-tools-fastboot"'
        End

        It 'exits when the package manager is missing'
            When run _require my-command missing-manager
            The status should be failure
            The error should equal 'error: _require "missing-manager" package manager not found!'
        End

        Parameters
            'apk'      'sudo apk add'
            'apt-get'  'sudo apt-get install --assume-yes'
            'aptitude' 'sudo aptitude install --yes'
            'dnf'      'sudo dnf install --assumeyes --nogpgcheck -y'
            'flatpak'  'flatpak install --non-interactive flathub'
            'nala'     'sudo nala install --assume-yes'
            'pacman'   'sudo pacman -Sy'
            'snap'     'sudo snap install'
            'yum'      'sudo yum install --assumeyes'
            'zypper'   'sudo zypper install --non-interactive'
        End

        It "installs with the ${1} package manager"
            When call _require my-command "$1"
            The status should be success
            The output should include "$2"
        End
    End

    Context 'with invalid arguments'
        It 'fails without a package'
            When call _require
            The status should be failure
            The error should equal 'error: _require: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _require a b c
            The status should be failure
            The error should equal 'error: _require: too many arguments (3)'
        End
    End
End
