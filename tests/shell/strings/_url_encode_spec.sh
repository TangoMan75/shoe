# shellcheck shell=sh

Describe '_url_encode'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_url_encode.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_url_decode.sh"

    It 'encodes reserved characters'
        When call _url_encode 'Hello World!'
        The output should equal 'Hello%20World%21'
        The status should be success
    End

    It 'encodes URL delimiters'
        When call _url_encode 'a+b/c?d=e&f'
        The output should equal 'a%2Bb%2Fc%3Fd%3De%26f'
        The status should be success
    End

    It 'keeps unreserved characters'
        When call _url_encode 'azAZ09-_.~'
        The output should equal 'azAZ09-_.~'
        The status should be success
    End

    It 'round-trips with _url_decode'
        When call _url_decode "$(_url_encode 'a+b c/d?e=f&g')"
        The output should equal 'a+b c/d?e=f&g'
        The status should be success
    End

    It 'fails with a missing argument'
        When run _url_encode
        The status should be failure
        The error should equal 'error: _url_encode: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _url_encode 'a' 'b'
        The status should be failure
        The error should equal 'error: _url_encode: too many arguments (2)'
    End
End
