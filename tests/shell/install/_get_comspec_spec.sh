# shellcheck shell=sh

Describe '_get_comspec'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/_get_comspec.sh"

    fixture="${SHELLSPEC_PROJECT_ROOT}/tests/fixtures/documentation_test.sh"

    Context 'with the documentation fixture'
        It 'prints public commands followed by public options'
            When call _get_comspec "${fixture}"
            The output should equal 'public_command --public_option --public_flag '
            The status should be success
        End
    End

    Context 'with an empty file'
        Before 'empty_file="$(mktemp)"'

        After 'rm -f "${empty_file}"'

        It 'prints nothing'
            When call _get_comspec "${empty_file}"
            The output should equal ''
            The status should be success
        End
    End

    Context 'with a shell file without documentation'
        Before 'plain_file="$(mktemp)"'
        Before 'printf "#!/bin/sh\nprintf hello\n" > "${plain_file}"'

        After 'rm -f "${plain_file}"'

        It 'prints nothing'
            When call _get_comspec "${plain_file}"
            The output should equal ''
            The status should be success
        End
    End

    Context 'with invalid parameters'
        It 'fails without an argument'
            When call _get_comspec
            The status should be failure
            The error should include '_get_comspec: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _get_comspec "${fixture}" 'extra'
            The status should be failure
            The error should include '_get_comspec: too many arguments (2)'
        End

        It 'fails when the file does not exist'
            When call _get_comspec 'nonexistent.sh'
            The status should be failure
            The error should include '_get_comspec: "nonexistent.sh" file not found'
        End
    End
End
