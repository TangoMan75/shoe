# shellcheck shell=sh

Describe '_copy_install'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/validation/_validate_alias.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/_copy_install.sh"

    setup_install_env() {
        work="$(temp_dir)"
        bin_dir="${work}/bin"
        mkdir -p "${bin_dir}"
        SHOE_BIN_DIR="${bin_dir}"
        record="${work}/record"
        script="${work}/myscript.sh"
        printf '#!/bin/sh\n' > "${script}"
        # realpath only succeeds on a path that exists: BSD and macOS
        # realpath fails on a missing file, while GNU realpath tolerates a
        # missing last component.
        script_real="$(realpath "${script}")"
        sudo() { printf '%s\n' "$*" >> "${record}"; }
    }

    teardown_install_env() {
        rm -rf "${work}"
        unset SHOE_BIN_DIR
    }

    Before 'setup_install_env'
    After 'teardown_install_env'

    Context 'with a script file'
        It 'copies the script with the default alias'
            When call _copy_install "${script}"
            The status should be success
            The contents of file "${record}" should equal "cp -R -p -- ${script_real} ${bin_dir}/myscript"
            The output should include "sudo cp -R -p \"${script_real}\" \"${bin_dir}/myscript\""
        End

        It 'copies the script with the given alias'
            When call _copy_install "${script}" 'my-alias'
            The status should be success
            The contents of file "${record}" should equal "cp -R -p -- ${script_real} ${bin_dir}/my-alias"
            The output should include "sudo cp -R -p \"${script_real}\" \"${bin_dir}/my-alias\""
        End

        It 'fails when sudo reports an error'
            sudo() { return 1; }

            When call _copy_install "${script}"
            The status should be failure
            The error should include 'could not copy'
            The output should include 'sudo cp -R -p'
        End
    End

    Context 'with invalid parameters'
        It 'fails when the alias escapes the installation folder'
            When call _copy_install "${script}" '../evil'
            The status should be failure
            The error should include '_copy_install: invalid alias "../evil"'
        End

        It 'fails without an argument'
            When call _copy_install
            The status should be failure
            The error should include '_copy_install: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _copy_install "${script}" 'a' 'b'
            The status should be failure
            The error should include '_copy_install: too many arguments (3)'
        End

        It 'fails when the file does not exist'
            When call _copy_install 'nonexistent.sh'
            The status should be failure
            The error should include '_copy_install: "nonexistent.sh" file not found'
        End

        It 'fails when the script is a directory'
            When call _copy_install "${bin_dir}"
            The status should be failure
            The error should include 'file not found'
        End
    End
End
