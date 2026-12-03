# shellcheck shell=sh

Describe '_get_shoedoc_description'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_description.sh"

    It 'returns the description lines below the title'
        When call _get_shoedoc_description '## Sample title
##
## This is a description line.
## Another description line.
##
## @namespace test'
        The output should equal 'This is a description line.
Another description line.'
        The status should be success
    End

    It 'returns an empty string when there is no description'
        When call _get_shoedoc_description '## Sample title
##
## @namespace shoedoc
## @requires awk
## @param {str} <TEXT> (required) The input shoedoc annotation bloc.'
        The output should equal ''
    End

    It 'keeps multiple description paragraphs'
        When call _get_shoedoc_description '## Sample title
##
## First paragraph.
##
## Second paragraph.
##
## @namespace test'
        The output should equal 'First paragraph.
Second paragraph.'
    End

    It 'does not return tag values'
        When call _get_shoedoc_description '## Sample title
##
## A description.
##
## @author John Doe
## @link https://example.com'
        The output should equal 'A description.'
    End

    It 'fails when the annotation block is missing'
        message='error: _get_shoedoc_description: some mandatory parameter is missing'

        When run _get_shoedoc_description
        The status should be failure
        The error should equal "${message}"
    End

    It 'fails with too many arguments'
        When run _get_shoedoc_description 'a' 'b'
        The status should be failure
        The error should equal 'error: _get_shoedoc_description: too many arguments (2)'
    End
End
