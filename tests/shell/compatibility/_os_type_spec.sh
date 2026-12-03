# shellcheck shell=sh

Describe '_os_type'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_os_type.sh"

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

    Context 'using uname'
        It 'returns linux for a Linux kernel'
            stub uname 'printf "Linux\n"'
            set_path "${__stub_dir__}"

            When call _os_type
            The output should equal 'linux'
            The status should be success
        End

        It 'returns darwin for Darwin'
            stub uname 'printf "Darwin\n"'
            set_path "${__stub_dir__}"

            When call _os_type
            The output should equal 'darwin'
            The status should be success
        End

        It 'returns bsd for FreeBSD'
            stub uname 'printf "FreeBSD\n"'
            set_path "${__stub_dir__}"

            When call _os_type
            The output should equal 'bsd'
            The status should be success
        End

        It 'returns cygwin for Cygwin'
            stub uname 'printf "CYGWIN_NT-10.0\n"'
            set_path "${__stub_dir__}"

            When call _os_type
            The output should equal 'cygwin'
            The status should be success
        End

        It 'returns msys for MINGW'
            stub uname 'printf "MINGW64_NT-10.0\n"'
            set_path "${__stub_dir__}"

            When call _os_type
            The output should equal 'msys'
            The status should be success
        End

        It 'prefers uname over OSTYPE'
            stub uname 'printf "Darwin\n"'
            set_path "${__stub_dir__}"
            OSTYPE='linux-gnu'

            When call _os_type
            The output should equal 'darwin'
            The status should be success
        End
    End

    Context 'without uname'
        It 'falls back to OSTYPE'
            set_path "${__stub_dir__}"
            OSTYPE='linux-gnu'

            When call _os_type
            The output should equal 'linux'
            The status should be success
        End

        It 'fails for an unknown system'
            stub uname 'printf "Plan9\n"'
            set_path "${__stub_dir__}"

            When run _os_type
            The status should be failure
            The error should equal 'error: _os_type: unknown os type: "Plan9"'
        End

        It 'fails without uname and OSTYPE'
            set_path "${__stub_dir__}"
            OSTYPE=''

            When run _os_type
            The status should be failure
            The error should equal 'error: _os_type: unknown os type: ""'
        End
    End
End
