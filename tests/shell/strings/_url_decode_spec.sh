# shellcheck shell=sh

Describe '_url_decode'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_url_decode.sh"

    It 'decodes percent encoded characters'
        When call _url_decode 'Hello%20World%21'
        The output should equal 'Hello World!'
        The status should be success
    End

    It 'decodes URL delimiters'
        When call _url_decode 'a%2Bb%2Fc%3Fd%3De%26f'
        The output should equal 'a+b/c?d=e&f'
        The status should be success
    End

    It 'decodes uppercase and lowercase hexadecimal digits'
        When call _url_decode '%c3%a9t%C3%A9'
        The output should equal 'été'
        The status should be success
    End

    It 'leaves a plain string unchanged'
        When call _url_decode 'plain text'
        The output should equal 'plain text'
        The status should be success
    End

    It 'leaves an invalid percent sequence unchanged'
        When call _url_decode '100%zz'
        The output should equal '100%zz'
        The status should be success
    End

    It 'fails with a missing argument'
        When run _url_decode
        The status should be failure
        The error should equal 'error: _url_decode: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _url_decode 'a' 'b'
        The status should be failure
        The error should equal 'error: _url_decode: too many arguments (2)'
    End
End
