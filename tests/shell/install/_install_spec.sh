# shellcheck shell=sh

Describe '_install'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/_install.sh"

    setup_install_env() {
        work="$(temp_dir)"
        home="${work}/home"
        mkdir -p "${home}"
        HOME="${home}"
        record="${work}/record"
        script="${work}/myscript.sh"
        printf '#!/bin/sh\n' > "${script}"
        # realpath only succeeds on a path that exists: BSD and macOS
        # realpath fails on a missing file, while GNU realpath tolerates a
        # missing last component.
        script_real="$(realpath "${script}")"

        _copy_install() { printf 'copy:%s:%s\n' "$1" "$2" >> "${record}"; }
        _generate_autocomplete() { printf 'autocomplete:%s:%s\n' "$1" "$2" >> "${record}"; }
        _generate_global_autocomplete() { printf 'global-autocomplete:%s:%s\n' "$1" "$2" >> "${record}"; }
        _set_completion_autoload() { printf 'autoload:%s:%s:%s\n' "$1" "$2" "$3" >> "${record}"; }
        _symlink_install() { printf 'symlink:%s:%s\n' "$1" "$2" >> "${record}"; }
        _is_installed() { return 1; }
    }

    teardown_install_env() {
        rm -rf "${work}"
    }

    # macOS ships bash but its login shells never read ~/.bashrc: _install
    # writes the bash autoload to ~/.profile there.
    bash_config_file() {
        if is_darwin; then
            printf '%s' "${HOME}/.profile"

            return 0
        fi

        printf '%s' "${HOME}/.bashrc"
    }

    Before 'setup_install_env'
    After 'teardown_install_env'

    Context 'with a local installation'
        It 'symlinks the script and generates the autocomplete'
            When call _install "${script}"
            The status should be success
            The contents of file "${record}" should equal "symlink:${script_real}:myscript
autocomplete:${script_real}:myscript"
        End

        It 'uses the given alias'
            When call _install "${script}" 'my-alias'
            The status should be success
            The contents of file "${record}" should equal "symlink:${script_real}:my-alias
autocomplete:${script_real}:my-alias"
        End

        It 'stops when the symlink installation fails'
            _symlink_install() { printf 'symlink:%s:%s\n' "$1" "$2" >> "${record}"; return 1; }

            When call _install "${script}"
            The status should be failure
            The contents of file "${record}" should equal "symlink:${script_real}:myscript"
        End

        It 'stops when the autocomplete generation fails'
            _generate_autocomplete() { printf 'autocomplete:%s:%s\n' "$1" "$2" >> "${record}"; return 1; }

            When call _install "${script}"
            The status should be failure
            The contents of file "${record}" should equal "symlink:${script_real}:myscript
autocomplete:${script_real}:myscript"
        End
    End

    Context 'with a global installation'
        It 'copies the script and generates the system autocomplete'
            When call _install "${script}" 'my-alias' 'true'
            The status should be success
            The contents of file "${record}" should equal "copy:${script_real}:my-alias
global-autocomplete:${script_real}:my-alias"
        End

        It 'stops when the copy fails'
            _copy_install() { printf 'copy:%s:%s\n' "$1" "$2" >> "${record}"; return 1; }

            When call _install "${script}" 'my-alias' 'true'
            The status should be failure
            The contents of file "${record}" should equal "copy:${script_real}:my-alias"
        End
    End

    Context 'with bash installed'
        Before '_is_installed() { [ "$1" = "bash" ]; }'

        It 'adds the autoload to the bash configuration file'
            # The file is created on every platform; macOS ignores ~/.bashrc
            # for login shells, which is why the target comes from a helper.
            : > "${HOME}/.bashrc"

            When call _install "${script}"
            The status should be success
            The contents of file "${record}" should include "autoload:$(bash_config_file):${script_real}:myscript"
        End

        It 'falls back to .profile when .bashrc is missing'
            # On macOS this is the normal target: ~/.bashrc is never read
            # by a login shell, so _install does not create one.
            When call _install "${script}"
            The status should be success
            The file "${HOME}/.profile" should be exist
            The contents of file "${record}" should include "autoload:${HOME}/.profile:${script_real}:myscript"
        End
    End

    Context 'with zsh installed'
        Before '_is_installed() { [ "$1" = "zsh" ]; }'

        It 'adds the autoload to .zshrc'
            When call _install "${script}"
            The status should be success
            The contents of file "${record}" should include "autoload:${HOME}/.zshrc:${script_real}:myscript"
        End
    End

    Context 'with zsh and bash installed'
        Before '_is_installed() { :; }'

        It 'adds an autoload for both shells'
            # bash_config_file: ~/.bashrc, or ~/.profile on macOS.
            : > "${HOME}/.bashrc"

            When call _install "${script}"
            The status should be success
            The contents of file "${record}" should include "autoload:${HOME}/.zshrc:${script_real}:myscript"
            The contents of file "${record}" should include "autoload:$(bash_config_file):${script_real}:myscript"
        End
    End

    Context 'with invalid parameters'
        It 'fails without an argument'
            When call _install
            The status should be failure
            The error should include '_install: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _install "${script}" 'a' 'b' 'c'
            The status should be failure
            The error should include '_install: too many arguments (4)'
        End

        It 'fails when the file does not exist'
            When call _install 'nonexistent.sh'
            The status should be failure
            The error should include '_install: "nonexistent.sh" file not found'
        End
    End
End
