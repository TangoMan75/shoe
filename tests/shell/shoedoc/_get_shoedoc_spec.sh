# shellcheck shell=sh

Describe '_get_shoedoc'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc.sh"

    block='## Sample title
##
## A description line.
## Another description line.
##
## @namespace tests/fixtures
## @author John Doe'

    It 'returns every line that is not a tag, without the pound characters'
        When call _get_shoedoc "${block}"
        The output should equal 'Sample title
A description line.
Another description line.'
        The status should be success
    End

    It 'drops tag lines'
        When call _get_shoedoc "${block}"
        The output should not include '@namespace'
        The output should not include '@author'
        The output should not include '##'
    End

    It 'returns nothing for a block made only of tags'
        When call _get_shoedoc '## @namespace tests/fixtures
## @requires awk'
        The output should equal ''
    End

    It 'fails when the annotation block is missing'
        When run _get_shoedoc
        The status should be failure
        The error should equal 'error: _get_shoedoc: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _get_shoedoc 'a' 'b'
        The status should be failure
        The error should equal 'error: _get_shoedoc: too many arguments (2)'
    End
End
