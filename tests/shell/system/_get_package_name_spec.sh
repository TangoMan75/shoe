# shellcheck shell=sh

Describe '_get_package_name'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_get_package_name.sh"

    It 'maps adb to android-tools-adb'
        When call _get_package_name adb
        The output should equal 'android-tools-adb'
        The status should be success
    End

    It 'maps fastboot to android-tools-fastboot'
        When call _get_package_name fastboot
        The output should equal 'android-tools-fastboot'
    End

    It 'maps snap to snapd'
        When call _get_package_name snap
        The output should equal 'snapd'
    End

    It 'maps apache utilities'
        When call _get_package_name htpasswd
        The output should equal 'apache2-utils'
    End

    It 'maps the first apache utility'
        When call _get_package_name ab
        The output should equal 'apache2-utils'
    End

    It 'maps nss tools'
        When call _get_package_name certutil
        The output should equal 'libnss3-tools'
    End

    It 'maps net tools'
        When call _get_package_name ifconfig
        The output should equal 'net-tools'
    End

    It 'returns the command name when no mapping exists'
        When call _get_package_name unknown-command
        The output should equal 'unknown-command'
        The status should be success
    End

    It 'fails without a command'
        When call _get_package_name
        The status should be failure
        The error should equal 'error: _get_package_name: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _get_package_name adb fastboot
        The status should be failure
        The error should equal 'error: _get_package_name: too many arguments (2)'
    End
End
