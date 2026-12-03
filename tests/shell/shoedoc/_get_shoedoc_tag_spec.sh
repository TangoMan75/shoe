# shellcheck shell=sh

Describe '_get_shoedoc_tag'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_tag.sh"

    block='## Sample function
##
## @namespace tests/shell/shoedoc
## @param input The input parameter
## @author John Doe
## @version 1.0'

    It 'returns the value of the requested tag'
        When call _get_shoedoc_tag "${block}" 'author'
        The output should equal 'John Doe'
        The status should be success
    End

    It 'returns the whole value of a tag with arguments'
        When call _get_shoedoc_tag "${block}" 'param'
        The output should equal 'input The input parameter'
    End

    It 'returns every occurrence of a repeated tag'
        When call _get_shoedoc_tag '## Title
## @example hello
## @example hello World' 'example'
        The output should equal 'hello
hello World'
    End

    It 'returns nothing for an unknown tag'
        When call _get_shoedoc_tag "${block}" 'nonexistent'
        The output should equal ''
    End

    It 'does not match a tag sharing the requested prefix'
        When call _get_shoedoc_tag '## Title
## @parameters value' 'param'
        The output should equal ''
    End

    It 'fails when the tag name is missing'
        When run _get_shoedoc_tag "${block}"
        The status should be failure
        The error should equal 'error: _get_shoedoc_tag: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _get_shoedoc_tag "${block}" 'author' 'extra'
        The status should be failure
        The error should equal 'error: _get_shoedoc_tag: too many arguments (3)'
    End
End
