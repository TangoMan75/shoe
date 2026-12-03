# shellcheck shell=sh

Describe '_is_valid'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/validation/_is_valid.sh"

    It 'succeeds when the value matches the pattern'
        When call _is_valid '12345' '/^[0-9]+$/'
        The status should be success
    End

    It 'fails when the value does not match the pattern'
        When call _is_valid 'abc' '/^[0-9]+$/'
        The status should be failure
    End

    It 'accepts a pattern without delimiters'
        When call _is_valid 'abc' '^[a-z]+$'
        The status should be success
    End

    It 'accepts any value when the pattern is empty'
        When call _is_valid 'anything' ''
        The status should be success
    End

    It 'rejects an unsupported constraint flag'
        When run _is_valid 'ABC' '/^abc$/i'
        The status should be failure
        The error should equal 'error: _is_valid: unsupported constraint flag in "/^abc$/i"'
    End

    It 'validates an email like pattern'
        When call _is_valid 'user@example.com' '/^[a-z]+@[a-z]+\.[a-z]+$/'
        The status should be success
    End

    It 'fails on an email like pattern without a top level domain'
        When call _is_valid 'user@example' '/^[a-z]+@[a-z]+\.[a-z]+$/'
        The status should be failure
    End

    It 'treats a leading dash pattern as data'
        When call _is_valid '-x' '/-x/'
        The status should be success
    End

    It 'matches every line of a multiline value'
        When call _is_valid "$(printf 'foo\nbar')" '/^[a-z]+$/'
        The status should be success
    End

    It 'fails when one line of a multiline value does not match'
        When call _is_valid "$(printf 'foo\nbar1')" '/^[a-z]+$/'
        The status should be failure
    End

    It 'fails with a missing argument'
        When run _is_valid
        The status should be failure
        The error should equal 'error: _is_valid: some mandatory parameter is missing'
    End

    It 'fails with a missing pattern'
        When run _is_valid 'value'
        The status should be failure
        The error should equal 'error: _is_valid: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _is_valid 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _is_valid: too many arguments (3)'
    End
End
