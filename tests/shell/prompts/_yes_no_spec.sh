# shellcheck shell=sh
# The empty string in the Parameters block below is data, not a command.
# shellcheck disable=SC2286

Describe '_yes_no'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/prompts/_yes_no.sh"

    Context 'with a yes answer'
        Parameters
            'y'
            'Y'
            'yes'
            'Yes'
            'yEs'
            'YES'
            'YeS'
        End

        It "accepts \"${1}\""
            Data "${1}"
            When call _yes_no
            The status should be success
            The output should include '(yes/no)'
        End
    End

    Context 'with a non yes answer'
        Parameters
            'n'
            'N'
            'no'
            'NO'
            'ye'
            'yE'
            'Ye'
            'YE'
            'maybe'
            ''
        End

        It "rejects \"${1}\""
            Data "${1}"
            When call _yes_no
            The status should be failure
            The output should include '(yes/no)'
        End
    End

    It 'asks the default question'
        Data 'y'
        When call _yes_no
        The output should equal 'Confirm ? (yes/no): [no] '
    End

    It 'asks the provided question'
        Data 'y'
        When call _yes_no 'Are you sure?'
        The output should equal 'Are you sure? (yes/no): [no] '
    End
End
