# shellcheck shell=sh

Describe '_get_constants'
    _DANGER=''
    _DEFAULT=''
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_constants.sh"

    It 'lists public constants'
        When call _get_constants "$(fixture_path 'reflexion_test.sh')"
        The output should equal "PUBLIC_CONSTANT
ANOTHER_PUBLIC"
        The status should be success
    End

    It 'lists private constants when the second argument is true'
        When call _get_constants "$(fixture_path 'reflexion_test.sh')" 'true'
        The output should equal "PUBLIC_CONSTANT
ANOTHER_PUBLIC
_PRIVATE_CONSTANT"
        The status should be success
    End

    It 'only lists uppercase constants'
        When call _get_constants "$(fixture_path 'documentation_test.sh')"
        The output should equal 'PUBLIC_CONSTANT'
        The status should be success
    End

    It 'returns nothing when the script has no constant'
        When call _get_constants "$(fixture_path 'fixture1.sh')"
        The output should equal ''
        The status should be success
    End

    It 'fails when the mandatory argument is missing'
        When call _get_constants
        The status should be failure
        The error should equal 'error: _get_constants: some mandatory parameter is missing'
    End

    It 'fails when too many arguments are given'
        When call _get_constants 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _get_constants: too many arguments (3)'
    End

    It 'fails when the file does not exist'
        When call _get_constants 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _get_constants: "nonexistent.sh" file not found'
    End
End
