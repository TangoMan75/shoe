# shellcheck shell=sh

Describe '_generate_global_autocomplete'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/validation/_validate_alias.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/_get_comspec.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/_generate_global_autocomplete.sh"

    setup_work_dir() {
        work="$(temp_dir)"
        script="${work}/documentation_test.sh"
        cp "${SHELLSPEC_PROJECT_ROOT}/tests/fixtures/documentation_test.sh" "${script}"
        capture="${work}/completion"
        record="${work}/record"
        sudo() {
            printf '%s\n' "$*" > "${record}"
            cat > "${capture}"
        }
    }

    teardown_work_dir() {
        rm -rf "${work}"
    }

    Before 'setup_work_dir'
    After 'teardown_work_dir'

    Context 'with the documentation fixture'
        It 'writes the completion file through sudo tee'
            expected="$(printf '#!/bin/bash\ncomplete -W "%s" "%s"' 'public_command --public_option --public_flag ' 'my-alias')"

            When call _generate_global_autocomplete "${script}" 'my-alias'
            The status should be success
            The contents of file "${capture}" should equal "${expected}"
            The contents of file "${record}" should equal 'tee /etc/bash_completion.d/my-alias'
            The output should include 'sudo tee "/etc/bash_completion.d/my-alias"'
        End

        It 'derives the completion file name from the script name'
            When call _generate_global_autocomplete "${script}"
            The status should be success
            The contents of file "${record}" should equal 'tee /etc/bash_completion.d/documentation_test'
            The output should include 'sudo tee "/etc/bash_completion.d/documentation_test"'
        End

        It 'fails when sudo reports an error'
            sudo() { cat > /dev/null; return 1; }

            When call _generate_global_autocomplete "${script}" 'my-alias'
            The status should be failure
            The output should include 'sudo tee'
        End
    End

    Context 'with invalid parameters'
        It 'fails when the alias escapes the completion folder'
            When call _generate_global_autocomplete "${script}" '../evil'
            The status should be failure
            The error should include '_generate_global_autocomplete: invalid alias "../evil"'
        End

        It 'fails without an argument'
            When call _generate_global_autocomplete
            The status should be failure
            The error should include '_generate_global_autocomplete: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _generate_global_autocomplete "${script}" 'a' 'b'
            The status should be failure
            The error should include '_generate_global_autocomplete: too many arguments (3)'
        End

        It 'fails when the file does not exist'
            When call _generate_global_autocomplete 'nonexistent.sh'
            The status should be failure
            The error should include '_generate_global_autocomplete: "nonexistent.sh" file not found'
        End
    End
End
