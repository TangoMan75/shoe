# shellcheck shell=sh

Describe '_clipboard'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_clipboard.sh"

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

    It 'prefers pbcopy when every command is available'
        stub pbcopy 'exit 0'
        stub wl-copy 'exit 0'
        stub xclip 'exit 0'
        stub xsel 'exit 0'
        stub clip 'exit 0'
        set_path "${__stub_dir__}"

        When call _clipboard
        The output should equal 'pbcopy'
        The status should be success
    End

    It 'returns wl-copy'
        stub wl-copy 'exit 0'
        set_path "${__stub_dir__}"

        When call _clipboard
        The output should equal 'wl-copy'
        The status should be success
    End

    It 'returns xclip with the clipboard selection'
        stub xclip 'exit 0'
        set_path "${__stub_dir__}"

        When call _clipboard
        The output should equal 'xclip -selection clipboard'
        The status should be success
    End

    It 'returns xsel with the clipboard input'
        stub xsel 'exit 0'
        set_path "${__stub_dir__}"

        When call _clipboard
        The output should equal 'xsel --clipboard --input'
        The status should be success
    End

    It 'returns clip'
        stub clip 'exit 0'
        set_path "${__stub_dir__}"

        When call _clipboard
        The output should equal 'clip'
        The status should be success
    End

    It 'fails when no clipboard command is found'
        set_path "${__stub_dir__}"

        When run _clipboard
        The status should be failure
        The error should equal 'error: _clipboard: no clipboard command found'
    End
End
