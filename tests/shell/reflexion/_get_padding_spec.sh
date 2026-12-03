# shellcheck shell=sh

Describe '_get_padding'
    _DANGER=''
    _DEFAULT=''
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_padding.sh"

    It 'returns the length of the longest public name'
        When call _get_padding "$(fixture_path 'reflexion_test.sh')"
        The output should equal '15'
        The status should be success
    End

    It 'counts constants and functions together'
        When call _get_padding "$(fixture_path 'documentation_test.sh')"
        The output should equal '15'
        The status should be success
    End

    It 'returns nothing when only private names are annotated'
        When call _get_padding "$(fixture_path 'fixture1.sh')"
        The output should equal ''
        The status should be success
    End

    It 'fails when the mandatory argument is missing'
        When call _get_padding
        The status should be failure
        The error should equal 'error: _get_padding: some mandatory parameter is missing'
    End

    It 'fails when too many arguments are given'
        When call _get_padding 'a' 'b'
        The status should be failure
        The error should equal 'error: _get_padding: too many arguments (2)'
    End

    It 'fails when the file does not exist'
        When call _get_padding 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _get_padding: "nonexistent.sh" file not found'
    End
End
