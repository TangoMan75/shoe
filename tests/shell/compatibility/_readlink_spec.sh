# shellcheck shell=sh

Describe '_readlink'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_readlink.sh"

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

    It 'returns realpath when available'
        stub realpath 'exit 0'
        set_path "${__stub_dir__}"

        When call _readlink
        The output should equal 'realpath'
        The status should be success
    End

    It 'returns greadlink with the follow flag'
        Skip if 'realpath is a shell builtin' \
            [ -n "$(PATH=/nonexistent command -v realpath 2>/dev/null)" ]
        stub greadlink 'exit 0'
        set_path "${__stub_dir__}"

        When call _readlink
        The output should equal 'greadlink -f'
        The status should be success
    End

    It 'returns readlink with the follow flag when supported'
        Skip if 'realpath is a shell builtin' \
            [ -n "$(PATH=/nonexistent command -v realpath 2>/dev/null)" ]
        stub readlink 'exit 0'
        set_path "${__stub_dir__}"

        When call _readlink
        The output should equal 'readlink -f'
        The status should be success
    End

    It 'fails when readlink does not support the follow flag'
        Skip if 'realpath is a shell builtin' \
            [ -n "$(PATH=/nonexistent command -v realpath 2>/dev/null)" ]
        stub readlink 'exit 1'
        set_path "${__stub_dir__}"

        When run _readlink
        The status should be failure
        The error should equal 'error: _readlink: no canonical path command found'
    End

    It 'fails when no command is found'
        Skip if 'realpath is a shell builtin' \
            [ -n "$(PATH=/nonexistent command -v realpath 2>/dev/null)" ]
        set_path "${__stub_dir__}"

        When run _readlink
        The status should be failure
        The error should equal 'error: _readlink: no canonical path command found'
    End
End
