# shellcheck shell=sh

Describe '_decode_base64'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_decode_base64.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_encode_base64.sh"

    Before 'create_empty_path'
    After 'remove_empty_path'

    create_empty_path() {
        __saved_path__="${PATH}"
        setup_stubs
    }

    remove_empty_path() {
        set_path "${__saved_path__}"
        teardown_stubs
    }

    It 'decodes a base64 string'
        # OpenBSD ships b64decode instead of base64.
        Skip if 'base64 is not available' \
            [ -z "$(command -v base64 2>/dev/null)" ]

        When call _decode_base64 'aGVsbG8='
        The output should equal 'hello'
        The status should be success
    End

    It 'round-trips with _encode_base64'
        # Skipped for the same reason as the example above.
        Skip if 'base64 is not available' \
            [ -z "$(command -v base64 2>/dev/null)" ]

        When call _decode_base64 "$(_encode_base64 'hello world!')"
        The output should equal 'hello world!'
        The status should be success
    End

    It 'fails when the base64 command is missing'
        set_path "${__stub_dir__}"
        When run _decode_base64 'aGVsbG8='
        The status should be failure
        The error should equal 'error: _decode_base64: base64 required'
    End

    It 'fails with a missing argument'
        When run _decode_base64
        The status should be failure
        The error should equal 'error: _decode_base64: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _decode_base64 'a' 'b'
        The status should be failure
        The error should equal 'error: _decode_base64: too many arguments (2)'
    End
End
