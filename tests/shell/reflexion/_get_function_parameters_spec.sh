# shellcheck shell=sh

Describe '_get_function_parameters'
    _DANGER=''
    _DEFAULT=''
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_function_shoedoc.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_function_parameters.sh"

    # Each record holds kind, name, short alias, long alias, constraint,
    # default value, required marker and description, separated by ASCII 31.
    Context 'function level annotations'
        It 'returns one record per option and flag'
            expected="$(printf 'option\037name\037n\037name\037/^[A-Za-z0-9._-]+$/\037""\037\037Display name\noption\037count\037c\037count\037\0371\037\037Repetition count\noption\037input\037i\037\037\037\037\037Path to input\nflag\037force\037f\037force\037\037\037\037Force the operation\nflag\037verbose\037\037\037\037\037\037Verbose output')"
            When call _get_function_parameters "$(fixture_path 'function_parameters.sh')" 'scoped_add'
            The output should equal "${expected}"
            The status should be success
        End
    End

    Context 'positional parameters'
        It 'returns parameter, option and flag records in declaration order'
            expected="$(printf 'param\037who\037\037\037/^[A-Za-z-]+$/\037"World"\037\037The recipient.\nparam\037count\037\037\037\0371\037\037Repetition count.\noption\037prefix\037p\037prefix\037\037""\037\037Output prefix.\nflag\037loud\037l\037loud\037\037\037\037Uppercase the output.')"
            When call _get_function_parameters "$(fixture_path 'positional_parameters.sh')" 'greet'
            The output should equal "${expected}"
            The status should be success
        End

        It 'keeps a regular expression containing spaces'
            expected="$(printf 'param\037message\037\037\037/^[a-z ]+$/\037\037true\037A message made of words.')"
            When call _get_function_parameters "$(fixture_path 'positional_parameters.sh')" 'spaced'
            The output should equal "${expected}"
            The status should be success
        End
    End

    Context 'function without function level parameters'
        It 'returns nothing'
            When call _get_function_parameters "$(fixture_path 'function_parameters.sh')" 'scoped_plain'
            The output should equal ''
            The status should be success
        End

        It 'returns nothing for an unknown function'
            When call _get_function_parameters "$(fixture_path 'function_parameters.sh')" 'nonexistent'
            The output should equal ''
            The status should be success
        End
    End

    Context 'argument validation'
        It 'fails when both arguments are missing'
            When call _get_function_parameters
            The status should be failure
            The error should equal 'error: _get_function_parameters: some mandatory parameter is missing'
        End

        It 'fails when the function name is missing'
            When call _get_function_parameters "$(fixture_path 'function_parameters.sh')"
            The status should be failure
            The error should equal 'error: _get_function_parameters: some mandatory parameter is missing'
        End

        It 'fails when too many arguments are given'
            When call _get_function_parameters "$(fixture_path 'function_parameters.sh')" 'scoped_add' 'extra'
            The status should be failure
            The error should equal 'error: _get_function_parameters: too many arguments (3)'
        End

        It 'fails when the file does not exist'
            When call _get_function_parameters 'nonexistent.sh' 'scoped_add'
            The status should be failure
            The error should equal 'error: _get_function_parameters: "nonexistent.sh" file not found'
        End
    End
End
