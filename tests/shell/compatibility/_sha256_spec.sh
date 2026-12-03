# shellcheck shell=sh

Describe '_sha256'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_sha256.sh"

    Before 'create_stub_dir'
    After 'restore_stub_dir'

    create_stub_dir() {
        __saved_path__="${PATH}"
        setup_stubs
    }

    restore_stub_dir() {
        set_path "${__saved_path__}"
        export PATH
        teardown_stubs
    }

    It 'prefers sha256sum'
        stub sha256sum 'exit 0'
        stub shasum 'exit 0'
        stub openssl 'exit 0'
        set_path "${__stub_dir__}"

        When call _sha256
        The output should equal 'sha256sum'
        The status should be success
    End

    It 'returns shasum with the algorithm'
        stub shasum 'exit 0'
        set_path "${__stub_dir__}"

        When call _sha256
        The output should equal 'shasum -a 256'
        The status should be success
    End

    It 'returns openssl with the digest'
        stub openssl 'exit 0'
        set_path "${__stub_dir__}"

        When call _sha256
        The output should equal 'openssl dgst -sha256'
        The status should be success
    End

    It 'fails when no command is found'
        set_path "${__stub_dir__}"

        When run _sha256
        The status should be failure
        The error should equal 'error: _sha256: no SHA-256 command found'
    End
End
