# shellcheck shell=sh

Describe '_get_function_shoedoc'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_function_shoedoc.sh"

    fixture="${FIXTURES_DIR}/fixture1.sh"

    It 'returns the annotation block of the requested function'
        When call _get_function_shoedoc "${fixture}" '_echo_primary'
        The output should equal '## Print primary text (bright white text)
##
## @namespace tests/fixtures
## @requires printf'
        The status should be success
    End

    It 'returns the annotation block of a function declared with the Bash keyword'
        When call _get_function_shoedoc \
            "${FIXTURES_DIR}/private_functions.sh" '_private_entry'
        The output should equal '## Private helper, declared with the Bash "function" keyword and an
## annotated description: the annotation must never make it public.'
    End

    It 'does not leak the annotation of the previous function'
        When call _get_function_shoedoc \
            "${FIXTURES_DIR}/reflexion_test.sh" 'one_liner'
        The output should equal '## One line function
##
## @namespace tests/fixtures'
    End

    It 'returns nothing for an unknown function'
        When call _get_function_shoedoc "${fixture}" 'nonexistent'
        The output should equal ''
    End

    It 'fails when the function name is missing'
        When run _get_function_shoedoc "${fixture}"
        The status should be failure
        The error should equal 'error: _get_function_shoedoc: some mandatory parameter is missing'
    End

    It 'fails when the script does not exist'
        When run _get_function_shoedoc 'nonexistent.sh' 'some_function'
        The status should be failure
        The error should equal 'error: _get_function_shoedoc: "nonexistent.sh" file not found'
    End

    It 'fails with too many arguments'
        When run _get_function_shoedoc "${fixture}" '_echo_primary' 'extra'
        The status should be failure
        The error should equal 'error: _get_function_shoedoc: too many arguments (3)'
    End
End
