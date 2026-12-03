# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''
_PRIMARY=''
_SUCCESS=''
_WARNING=''

Describe '_check_dns'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/network/_check_dns.sh"

    # Rebuild PATH with stub wrappers for the given real commands only.
    # The wrapper uses an absolute PATH because command -v may return a
    # bare name for a command found in PATH.
    restrict_path() {
        for __name__ in "$@"; do
            stub "${__name__}" "PATH=/usr/bin:/bin exec ${__name__} \"\$@\""
        done
        set_path "${__stub_dir__}"
        export PATH
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'queries the default record type'
        dig() {
            printf '%s\n' "$*" >> "${__cmd_log__}"
            printf 'example.com. 300 IN A 93.184.216.34\n'
        }

        When call _check_dns 'example.com'
        The status should be success
        The line 1 of output should equal 'dig "example.com" "A" +nostats +nocomments +nocmd'
        The line 2 of output should equal 'example.com. 300 IN A 93.184.216.34'
        The line 1 of contents of file "${__cmd_log__}" should equal 'example.com A +nostats +nocomments +nocmd'
    End

    It 'queries the given record type'
        dig() {
            printf '%s\n' "$*" >> "${__cmd_log__}"
            printf 'example.com. 300 IN MX 10 mail.example.com.\n'
        }

        When call _check_dns 'example.com' -t 'MX'
        The status should be success
        The line 1 of output should equal 'dig "example.com" "MX" +nostats +nocomments +nocmd'
        The line 1 of contents of file "${__cmd_log__}" should equal 'example.com MX +nostats +nocomments +nocmd'
    End

    It 'prints the help'
        When call _check_dns -h
        The status should be success
        The output should include 'Check DNS records'
        The output should include '_check_dns [domain] -t (record type) -h (help)'
    End

    It 'rejects an unknown option'
        When call _check_dns -z
        The status should be failure
        The output should equal 'error: invalid option "z"'
    End

    It 'fails when -t has no value'
        When call _check_dns -t
        The status should be failure
        The output should equal 'error: "-t" requires value'
    End

    It 'fails with a missing domain'
        stub dig 'true'

        When call _check_dns
        The status should be failure
        The error should equal 'error: _check_dns: some mandatory parameter is missing'
        The output should include '_check_dns [domain] -t (record type) -h (help)'
    End

    It 'fails with too many arguments'
        stub dig 'true'

        When call _check_dns 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _check_dns: too many arguments (3)'
        The output should include 'usage:'
    End

    It 'reports a missing dig installation'
        restrict_path grep awk

        When call _check_dns 'example.com'
        The status should be failure
        The error should equal \
            'error: _check_dns: dig required, try "sudo apt-get install -y dnsutils"'
    End
End
