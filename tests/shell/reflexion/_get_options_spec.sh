# shellcheck shell=sh

Describe '_get_options'
    _DANGER=''
    _DEFAULT=''
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_options.sh"

    It 'lists public options'
        When call _get_options "$(fixture_path 'reflexion_test.sh')"
        The output should equal "public_option
another_option
spaced_option"
        The status should be success
    End

    It 'lists the options of a standalone file'
        When call _get_options "$(fixture_path 'scoped/options.sh')"
        The output should equal "store
output"
        The status should be success
    End

    It 'does not list flags'
        When call _get_options "$(fixture_path 'reflexion_test.sh')"
        The output should not include 'public_flag'
        The status should be success
    End

    It 'only lists private options when the second argument is true'
        When call _get_options "$(fixture_path 'reflexion_test.sh')" 'true'
        The output should equal '_private_option'
        The status should be success
    End

    It 'returns nothing when the script has no option'
        When call _get_options "$(fixture_path 'fixture1.sh')"
        The output should equal ''
        The status should be success
    End

    It 'fails when the mandatory argument is missing'
        When call _get_options
        The status should be failure
        The error should equal 'error: _get_options: some mandatory parameter is missing'
    End

    It 'fails when too many arguments are given'
        When call _get_options "$(fixture_path 'reflexion_test.sh')" 'false' 'extra'
        The status should be failure
        The error should equal 'error: _get_options: too many arguments (3)'
    End

    It 'fails when the file does not exist'
        When call _get_options 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _get_options: "nonexistent.sh" file not found'
    End
End
