# shellcheck shell=sh

Describe '_get_function'
    _DANGER=''
    _DEFAULT=''
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_function.sh"

    It 'returns a public function with its annotations'
        When call _get_function "$(fixture_path 'reflexion_test.sh')" 'public_function'
        The output should equal "## Public function
##
## @namespace tests/fixtures
## @requires echo
## @param {str} <ARG> (required) An argument.
public_function() {
    echo \"public \$1\""
        The status should be success
    End

    It 'returns a one line function'
        When call _get_function "$(fixture_path 'reflexion_test.sh')" 'one_liner'
        The output should equal "## One line function
##
## @namespace tests/fixtures
one_liner() { echo \"one line\"; }"
        The status should be success
    End

    It 'returns a private function declared with the function keyword'
        When call _get_function "$(fixture_path 'private_functions.sh')" '_private_entry'
        The output should include 'function _private_entry() {'
        The status should be success
    End

    It 'returns the annotation, signature and first body line'
        When call _get_function "$(fixture_path 'reflexion_test.sh')" 'another_public'
        The output should equal "## Another public function
##
## @namespace tests/fixtures
## @requires echo
another_public() {
    echo \"another\""
        The status should be success
    End

    It 'returns nothing for an unknown function'
        When call _get_function "$(fixture_path 'reflexion_test.sh')" 'nonexistent'
        The output should equal ''
        The status should be success
    End

    It 'fails when both arguments are missing'
        When call _get_function
        The status should be failure
        The error should equal 'error: _get_function: some mandatory parameter is missing'
    End

    It 'fails when the function name is missing'
        When call _get_function "$(fixture_path 'reflexion_test.sh')"
        The status should be failure
        The error should equal 'error: _get_function: some mandatory parameter is missing'
    End

    It 'fails when too many arguments are given'
        When call _get_function "$(fixture_path 'reflexion_test.sh')" 'public_function' 'extra'
        The status should be failure
        The error should equal 'error: _get_function: too many arguments (3)'
    End

    It 'fails when the file does not exist'
        When call _get_function 'nonexistent.sh' 'public_function'
        The status should be failure
        The error should equal 'error: _get_function: "nonexistent.sh" file not found'
    End
End
