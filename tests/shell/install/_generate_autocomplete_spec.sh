# shellcheck shell=sh

Describe '_generate_autocomplete'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/validation/_validate_alias.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/_get_comspec.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/_generate_autocomplete.sh"

    setup_work_dir() {
        work="$(temp_dir)"
        script="${work}/documentation_test.sh"
        cp "${SHELLSPEC_PROJECT_ROOT}/tests/fixtures/documentation_test.sh" "${script}"
    }

    teardown_work_dir() {
        rm -rf "${work}"
    }

    Before 'setup_work_dir'
    After 'teardown_work_dir'

    Context 'with the documentation fixture'
        It 'writes the completion file for the given alias'
            expected="$(printf '#!/bin/bash\ncomplete -f -d -W "%s" "%s"' 'public_command --public_option --public_flag ' 'my-alias')"

            When call _generate_autocomplete "${script}" 'my-alias'
            The status should be success
            The contents of file "${work}/my-alias-completion.sh" should equal "${expected}"
            The output should include 'my-alias-completion.sh'
        End

        It 'derives the completion file name from the script name'
            When call _generate_autocomplete "${script}"
            The status should be success
            The file "${work}/documentation_test-completion.sh" should be exist
            The output should include 'documentation_test-completion.sh'
        End

        It 'announces the generated file on stdout'
            When call _generate_autocomplete "${script}" 'my-alias'
            The output should include 'my-alias-completion.sh'
        End
    End

    Context 'with invalid parameters'
        It 'fails when the alias escapes the script folder'
            When call _generate_autocomplete "${script}" '../evil'
            The status should be failure
            The error should include '_generate_autocomplete: invalid alias "../evil"'
        End

        It 'fails without an argument'
            When call _generate_autocomplete
            The status should be failure
            The error should include '_generate_autocomplete: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _generate_autocomplete "${script}" 'a' 'b'
            The status should be failure
            The error should include '_generate_autocomplete: too many arguments (3)'
        End

        It 'fails when the file does not exist'
            When call _generate_autocomplete 'nonexistent.sh'
            The status should be failure
            The error should include '_generate_autocomplete: "nonexistent.sh" file not found'
        End
    End
End
