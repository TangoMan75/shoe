# shellcheck shell=sh

Describe '_generate_key'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_generate_key.sh"

    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __work_dir__="$(temp_dir)"
        __records__="${__work_dir__}/records.txt"
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
    }

    It 'prints the key returned by openssl'
        _check_installed() { return 0; }
        _echo_info() { :; }
        openssl() { printf '0123456789abcdef0123456789abcdef\n'; }

        When call _generate_key
        The output should equal '0123456789abcdef0123456789abcdef'
        The status should be success
    End

    It 'checks that openssl is installed and requests 16 random bytes'
        _check_installed() { printf 'check:%s\n' "$1" >> "${__records__}"; }
        _echo_info() { :; }
        openssl() { printf 'openssl:%s\n' "$*" >> "${__records__}"; printf '0123456789abcdef0123456789abcdef\n'; }

        When call _generate_key
        The output should equal '0123456789abcdef0123456789abcdef'
        The contents of file "${__records__}" should equal "check:openssl
openssl:rand -hex 16"
    End

    It 'prints a 32 character hexadecimal key with the real openssl command'
        # Git Bash translates the trailing newline to CRLF, which the
        # command substitution keeps as a carriage return.
        Skip if 'output line endings are translated' is_windows

        _check_installed() { return 0; }
        _echo_info() { :; }

        generate() { _generate_key; }

        When call generate
        The status should be success
        The length of output should equal 32
    End
End
