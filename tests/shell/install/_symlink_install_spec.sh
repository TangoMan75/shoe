# shellcheck shell=sh

Describe '_symlink_install'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/validation/_validate_alias.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/_symlink_install.sh"

    setup_install_env() {
        work="$(temp_dir)"
        bin_dir="${work}/bin"
        mkdir -p "${bin_dir}"
        SHOE_BIN_DIR="${bin_dir}"
        record="$(mktemp)"
        script="${work}/myscript.sh"
        printf '#!/bin/sh\n' > "${script}"
        # realpath only succeeds on a path that exists: BSD and macOS
        # realpath fails on a missing file, while GNU realpath tolerates a
        # missing last component.
        script_real="$(realpath "${script}")"
        sudo() { printf '%s\n' "$*" >> "${record}"; }
    }

    teardown_install_env() {
        rm -rf "${work}" "${record}"
        unset SHOE_BIN_DIR
    }

    Before 'setup_install_env'
    After 'teardown_install_env'

    Context 'with a script file'
        It 'creates a symlink with the default alias'
            When call _symlink_install "${script}"
            The status should be success
            The contents of file "${record}" should equal "ln -s -- ${script_real} ${bin_dir}/myscript"
            The output should include "sudo ln -s \"${script_real}\" \"${bin_dir}/myscript\""
        End

        It 'creates a symlink with the given alias'
            When call _symlink_install "${script}" 'my-alias'
            The status should be success
            The contents of file "${record}" should equal "ln -s -- ${script_real} ${bin_dir}/my-alias"
            The output should include "sudo ln -s \"${script_real}\" \"${bin_dir}/my-alias\""
        End
    End

    Context 'when the installed name already is a symlink'
        # Git Bash on Windows copies the target of ln -s instead of linking.
        Skip if 'symbolic links are not available' is_windows

        Before 'ln -s "${script}" "${bin_dir}/myscript"'

        It 'removes the previous link before creating the new one'
            When call _symlink_install "${script}"
            The status should be success
            The line 1 of contents of file "${record}" should equal "rm -f -- ${bin_dir}/myscript"
            The line 2 of contents of file "${record}" should equal "ln -s -- ${script_real} ${bin_dir}/myscript"
            The output should include "sudo rm -f \"${bin_dir}/myscript\""
        End
    End

    Context 'when sudo fails'
        It 'reports a failed link'
            sudo() { return 1; }

            When call _symlink_install "${script}"
            The status should be failure
            The error should include '_symlink_install: could not link'
            The output should include 'sudo ln -s'
        End

        It 'reports a failed removal'
            # Git Bash on Windows copies the target of ln -s instead of
            # linking, so the previous link is never detected.
            Skip if 'symbolic links are not available' is_windows

            ln -s "${script}" "${bin_dir}/myscript"
            sudo() { return 1; }

            When call _symlink_install "${script}"
            The status should be failure
            The error should include '_symlink_install: could not remove'
            The output should include 'sudo rm -f'
        End
    End

    Context 'with invalid parameters'
        It 'fails when the alias escapes the installation folder'
            When call _symlink_install "${script}" '../../etc/cron.d/tool'
            The status should be failure
            The error should include '_symlink_install: invalid alias "../../etc/cron.d/tool"'
        End

        It 'fails when the alias starts with a dot'
            When call _symlink_install "${script}" '.hidden'
            The status should be failure
            The error should include '_symlink_install: invalid alias ".hidden"'
        End

        It 'fails without an argument'
            When call _symlink_install
            The status should be failure
            The error should include '_symlink_install some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _symlink_install "${script}" 'a' 'b'
            The status should be failure
            The error should include '_symlink_install too many arguments (3)'
        End

        It 'fails when the file does not exist'
            When call _symlink_install 'nonexistent.sh'
            The status should be failure
            The error should include '_symlink_install "nonexistent.sh" file not found'
        End
    End
End
