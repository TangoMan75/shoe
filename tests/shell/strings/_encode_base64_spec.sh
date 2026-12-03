# shellcheck shell=sh

Describe '_encode_base64'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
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

    It 'encodes a string'
        # OpenBSD ships b64encode instead of base64.
        Skip if 'base64 is not available' \
            [ -z "$(command -v base64 2>/dev/null)" ]

        When call _encode_base64 'hello'
        The output should equal 'aGVsbG8='
        The status should be success
    End

    It 'encodes a string containing spaces and punctuation'
        # Skipped for the same reason as the example above.
        Skip if 'base64 is not available' \
            [ -z "$(command -v base64 2>/dev/null)" ]

        When call _encode_base64 'hello world!'
        The output should equal 'aGVsbG8gd29ybGQh'
        The status should be success
    End

    It 'fails when the base64 command is missing'
        set_path "${__stub_dir__}"
        When run _encode_base64 'hello'
        The status should be failure
        The error should equal 'error: _encode_base64: base64 required'
    End

    It 'fails with a missing argument'
        When run _encode_base64
        The status should be failure
        The error should equal 'error: _encode_base64: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _encode_base64 'a' 'b'
        The status should be failure
        The error should equal 'error: _encode_base64: too many arguments (2)'
    End
End
