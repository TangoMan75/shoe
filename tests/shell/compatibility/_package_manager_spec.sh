# shellcheck shell=sh

Describe '_package_manager'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_package_manager.sh"

    Before 'create_stub_dir'
    After 'restore_stub_dir'

    create_stub_dir() {
        __saved_path__="${PATH}"
        setup_stubs
    }

    restore_stub_dir() {
        set_path "${__saved_path__}"
        export PATH
        teardown_stubs
    }

    It 'returns pkg for bsd'
        _os_type() { printf 'bsd'; }

        When call _package_manager
        The output should equal 'pkg'
    End

    It 'returns apt-cyg for cygwin'
        _os_type() { printf 'cygwin'; }

        When call _package_manager
        The output should equal 'apt-cyg'
    End

    It 'returns brew for darwin'
        _os_type() { printf 'darwin'; }

        When call _package_manager
        The output should equal 'brew'
    End

    It 'returns pacman for msys'
        _os_type() { printf 'msys'; }

        When call _package_manager
        The output should equal 'pacman'
    End

    It 'returns pkg for Termux'
        _os_type() { printf 'linux'; }
        _is_termux() { return 0; }

        When call _package_manager
        The output should equal 'pkg'
    End

    It 'returns the first installed distribution native manager'
        _os_type() { printf 'linux'; }
        _is_termux() { return 1; }
        stub apt-get 'exit 0'
        stub dnf 'exit 0'
        set_path "${__stub_dir__}"

        When call _package_manager
        The output should equal 'apt-get'
    End

    It 'returns apk when it is the only one installed'
        _os_type() { printf 'linux'; }
        _is_termux() { return 1; }
        stub apk 'exit 0'
        set_path "${__stub_dir__}"

        When call _package_manager
        The output should equal 'apk'
    End

    It 'prefers a distribution native manager over snap'
        _os_type() { printf 'linux'; }
        _is_termux() { return 1; }
        stub apt 'exit 0'
        stub snap 'exit 0'
        set_path "${__stub_dir__}"

        When call _package_manager
        The output should equal 'apt'
    End

    It 'prefers snap over flatpak'
        _os_type() { printf 'linux'; }
        _is_termux() { return 1; }
        stub snap 'exit 0'
        stub flatpak 'exit 0'
        set_path "${__stub_dir__}"

        When call _package_manager
        The output should equal 'snap'
    End

    It 'falls back to flatpak'
        _os_type() { printf 'linux'; }
        _is_termux() { return 1; }
        stub flatpak 'exit 0'
        set_path "${__stub_dir__}"

        When call _package_manager
        The output should equal 'flatpak'
    End

    It 'fails when no package manager is installed'
        _os_type() { printf 'linux'; }
        _is_termux() { return 1; }
        set_path "${__stub_dir__}"

        When run _package_manager
        The status should be failure
        The error should equal 'error: _package_manager: no package manager found'
    End

    It 'fails when the os type cannot be resolved'
        _os_type() { return 1; }

        When run _package_manager
        The status should be failure
    End
End
