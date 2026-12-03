# shellcheck shell=sh

Describe '_generate_random_string'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_generate_random_string.sh"

    It 'prints a string of the requested length'
        When call _generate_random_string 16
        The status should be success
        The length of output should equal 16
    End

    It 'prints a single character'
        When call _generate_random_string 1
        The status should be success
        The length of output should equal 1
    End

    It 'prints a longer string'
        When call _generate_random_string 64
        The status should be success
        The length of output should equal 64
    End

    It 'fails with a zero length'
        When run _generate_random_string 0
        The status should be failure
        The error should equal 'error: _generate_random_string: length should be a positive integer'
    End

    It 'fails with a negative length'
        When run _generate_random_string -1
        The status should be failure
        The error should equal 'error: _generate_random_string: length should be a positive integer'
    End

    It 'fails with a non numeric length'
        When run _generate_random_string 'abc'
        The status should be failure
        The error should equal 'error: _generate_random_string: length should be a positive integer'
    End

    It 'fails with a missing argument'
        When run _generate_random_string
        The status should be failure
        The error should equal 'error: _generate_random_string: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _generate_random_string 8 9
        The status should be failure
        The error should equal 'error: _generate_random_string: too many arguments (2)'
    End
End
