# shellcheck shell=sh

Describe '_config_ssh_file_permissions'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/ssh/_config_ssh_file_permissions.sh"

    file_mode() {
        stat -c '%a' "$1" 2>/dev/null || stat -f '%Lp' "$1"
    }

    setup_ssh_env() {
        work="$(temp_dir)"
        old_home="${HOME}"
        old_user="${USER}"
        HOME="${work}/home"
        USER='testuser'
        ssh_dir="${HOME}/.ssh"
        mkdir -p "${ssh_dir}"
        printf 'private' > "${ssh_dir}/id_test"
        printf 'public' > "${ssh_dir}/id_test.pub"
        printf 'keys' > "${ssh_dir}/authorized_keys"
        printf 'host' > "${ssh_dir}/config"
        printf 'hosts' > "${ssh_dir}/known_hosts"
        chmod 777 "${ssh_dir}"
        chmod 777 "${ssh_dir}/id_test"
        chown() { printf 'chown:%s\n' "$*" > /dev/null; }
    }

    teardown_ssh_env() {
        HOME="${old_home}"
        USER="${old_user}"
        rm -rf "${work}"
    }

    Before 'setup_ssh_env'
    After 'teardown_ssh_env'

    It 'reports the commands it runs'
        When call _config_ssh_file_permissions
        The status should be success
        The output should include 'chown "testuser":"testuser" -R'
        The output should include 'chmod 700'
        The output should include 'chmod 600'
        The output should include 'chmod 644'
    End

    It 'sets the .ssh folder permissions to 700'
        # File modes are not reported on Windows.
        Skip if 'file modes are not reported' is_windows

        _config_ssh_file_permissions >/dev/null 2>&1

        When call file_mode "${ssh_dir}"
        The output should equal '700'
    End

    It 'sets the private key permissions to 600'
        # File modes are not reported on Windows.
        Skip if 'file modes are not reported' is_windows

        _config_ssh_file_permissions >/dev/null 2>&1

        When call file_mode "${ssh_dir}/id_test"
        The output should equal '600'
    End

    It 'sets the public key permissions to 644'
        # File modes are not reported on Windows.
        Skip if 'file modes are not reported' is_windows

        _config_ssh_file_permissions >/dev/null 2>&1

        When call file_mode "${ssh_dir}/id_test.pub"
        The output should equal '644'
    End

    It 'sets the configuration files permissions to 644'
        # File modes are not reported on Windows.
        Skip if 'file modes are not reported' is_windows

        _config_ssh_file_permissions >/dev/null 2>&1

        When call file_mode "${ssh_dir}/authorized_keys"
        The output should equal '644'
    End

    It 'sets the known_hosts and config permissions to 644'
        _config_ssh_file_permissions >/dev/null 2>&1

        When call file_mode "${ssh_dir}/known_hosts"
        The output should equal '644'
    End

    It 'fails when the .ssh folder does not exist'
        rm -rf "${ssh_dir}"

        When call _config_ssh_file_permissions
        The status should be failure
        The error should include 'folder not found'
    End

    It 'fails with too many arguments'
        When call _config_ssh_file_permissions 'a'
        The status should be failure
        The error should include '_config_ssh_file_permissions: too many arguments (1)'
    End
End
