# shellcheck shell=sh

Describe '_uninstall'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/_uninstall.sh"

    setup_install_env() {
        work="$(temp_dir)"
        home="${work}/home"
        bin_dir="${work}/bin"
        mkdir -p "${home}" "${bin_dir}"
        HOME="${home}"
        SHOE_BIN_DIR="${bin_dir}"
        record="${work}/record"
        script="${work}/myscript.sh"
        printf '#!/bin/sh\n' > "${script}"
        # realpath only succeeds on a path that exists: BSD and macOS
        # realpath fails on a missing file, while GNU realpath tolerates a
        # missing last component.
        script_real="$(realpath "${script}")"

        _remove_completion_autoload() { printf 'remove-autoload:%s:%s\n' "$1" "$2" >> "${record}"; }
        sudo() { command "$@"; }
    }

    teardown_install_env() {
        rm -rf "${work}"
        unset SHOE_BIN_DIR
    }

    Before 'setup_install_env'
    After 'teardown_install_env'

    Context 'with a script file'
        It 'removes the autoloads from every shell configuration file'
            When call _uninstall "${script}"
            The status should be success
            The line 1 of contents of file "${record}" should equal "remove-autoload:${HOME}/.zshrc:myscript"
            The line 2 of contents of file "${record}" should equal "remove-autoload:${HOME}/.bashrc:myscript"
            The line 3 of contents of file "${record}" should equal "remove-autoload:${HOME}/.profile:myscript"
            The output should include 'rm -f'
        End

        It 'uses the given alias'
            When call _uninstall "${script}" 'my-alias'
            The status should be success
            The contents of file "${record}" should include "remove-autoload:${HOME}/.bashrc:my-alias"
            The output should include 'rm -f'
        End

        It 'removes the local completion file'
            printf '#!/bin/bash\n' > "${work}/myscript-completion.sh"

            When call _uninstall "${script}"
            The status should be success
            The path "${work}/myscript-completion.sh" should not be exist
            The output should include 'rm -f'
        End
    End

    Context 'with an installed symlink'
        Before 'ln -s "${script}" "${bin_dir}/myscript"'

        It 'removes the symlink that points to the script'
            When call _uninstall "${script}"
            The status should be success
            The path "${bin_dir}/myscript" should not be exist
            The output should include 'sudo rm -f'
        End

        It 'reports a failed removal'
            sudo() { return 1; }

            When call _uninstall "${script}"
            The status should be failure
            The error should include "_uninstall: could not remove \"${bin_dir}/myscript\""
            The output should include 'sudo rm -f'
        End
    End

    Context 'with an installed copy'
        It 'removes a copy that matches the script'
            cp "${script}" "${bin_dir}/myscript"

            When call _uninstall "${script}"
            The status should be success
            The path "${bin_dir}/myscript" should not be exist
            The output should include 'sudo rm -f'
        End

        It 'keeps a regular file that differs from the script'
            printf '#!/bin/sh\necho other\n' > "${bin_dir}/myscript"

            When call _uninstall "${script}"
            The status should be success
            The path "${bin_dir}/myscript" should be exist
            The output should include 'rm -f'
        End

        It 'keeps a symlink that points somewhere else'
            printf '#!/bin/sh\necho other\n' > "${work}/other.sh"
            ln -s "${work}/other.sh" "${bin_dir}/myscript"

            When call _uninstall "${script}"
            The status should be success
            The path "${bin_dir}/myscript" should be exist
            The output should include 'rm -f'
        End
    End

    Context 'with invalid parameters'
        It 'fails without an argument'
            When call _uninstall
            The status should be failure
            The error should include '_uninstall: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _uninstall "${script}" 'a' 'b'
            The status should be failure
            The error should include '_uninstall: too many arguments (3)'
        End

        It 'fails when the file does not exist'
            When call _uninstall 'nonexistent.sh'
            The status should be failure
            The error should include '_uninstall: "nonexistent.sh" file not found'
        End
    End
End
