# shellcheck shell=sh

Describe '_get_script_shoedoc'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_script_shoedoc.sh"

    fixture="${FIXTURES_DIR}/fixture1.sh"

    It 'returns the top-level annotation block of the script'
        When call _get_script_shoedoc "${fixture}"
        The output should equal '## TangoMan Fixture
##
## Example script.
##
## @author  "Matthias Morin" <mat@tangoman.io>
## @version 0.1.0
## @license MIT
## @link    https://github.com/TangoMan75/shoe'
        The status should be success
    End

    It 'returns nothing when the script has no top-level shoedoc'
        When call _get_script_shoedoc "${FIXTURES_DIR}/fixture2.sh"
        The output should equal ''
    End

    It 'does not return annotations from functions'
        When call _get_script_shoedoc "${FIXTURES_DIR}/documentation_test.sh"
        The output should not include '@namespace tests/fixtures'
    End

    It 'fails when the script path is missing'
        When run _get_script_shoedoc
        The status should be failure
        The error should equal 'error: _get_script_shoedoc: some mandatory parameter is missing'
    End

    It 'fails when the script does not exist'
        When run _get_script_shoedoc 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _get_script_shoedoc: "nonexistent.sh" file not found'
    End

    It 'fails with too many arguments'
        When run _get_script_shoedoc "${fixture}" 'extra'
        The status should be failure
        The error should equal 'error: _get_script_shoedoc: too many arguments (2)'
    End
End
