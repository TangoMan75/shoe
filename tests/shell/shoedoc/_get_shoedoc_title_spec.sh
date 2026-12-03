# shellcheck shell=sh

Describe '_get_shoedoc_title'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_title.sh"

    It 'returns the first line that is not a tag'
        When call _get_shoedoc_title '## Sample title
##
## @namespace tests/fixtures'
        The output should equal 'Sample title'
        The status should be success
    End

    It 'skips leading tag lines'
        When call _get_shoedoc_title '## @author John Doe
## Actual Title
##
## @namespace test'
        The output should equal 'Actual Title'
    End

    It 'only returns the first candidate line'
        When call _get_shoedoc_title '## First line
## Second line'
        The output should equal 'First line'
    End

    It 'returns nothing when the block only holds tags'
        When call _get_shoedoc_title '## @namespace tests/fixtures
## @requires awk'
        The output should equal ''
    End

    It 'fails when the annotation block is missing'
        When run _get_shoedoc_title
        The status should be failure
        The error should equal 'error: _get_shoedoc_title: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _get_shoedoc_title 'a' 'b'
        The status should be failure
        The error should equal 'error: _get_shoedoc_title: too many arguments (2)'
    End
End
