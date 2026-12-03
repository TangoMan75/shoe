# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_remove_host'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_mktemp.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/network/_remove_host.sh"

    # Run the privileged command without root; the tests only touch a
    # temporary hosts file.
    sudo() {
        if [ -n "${__sudo_fails__:-}" ]; then
            return 1
        fi
        "$@"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; HOSTS_FILE="${__tmp__}/hosts"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__
printf "%s\n" "127.0.0.1    localhost" "127.0.0.1    example.test alias.test" "127.0.0.1    other.test" > "${HOSTS_FILE}"'
    After 'PATH="$saved_path"; unset __sudo_fails__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'removes the host entry'
        When call _remove_host 'example.test'
        The status should be success
        The line 1 of output should include 'sudo cp'
        The contents of file "${HOSTS_FILE}" should equal '127.0.0.1    localhost
127.0.0.1    other.test'
    End

    It 'removes a host listed as an alias'
        When call _remove_host 'alias.test'
        The status should be success
        The line 1 of output should include 'sudo cp'
        The contents of file "${HOSTS_FILE}" should equal '127.0.0.1    localhost
127.0.0.1    other.test'
    End

    It 'keeps untouched entries untouched'
        When call _remove_host 'other.test'
        The status should be success
        The contents of file "${HOSTS_FILE}" should equal '127.0.0.1    localhost
127.0.0.1    example.test alias.test'
        The line 1 of output should include 'sudo cp'
    End

    It 'rejects a hostile hostname'
        When call _remove_host 'example.test"; echo PWNED'
        The status should be failure
        The error should equal 'error: _remove_host: invalid hostname "example.test"; echo PWNED"'
        The contents of file "${HOSTS_FILE}" should equal '127.0.0.1    localhost
127.0.0.1    example.test alias.test
127.0.0.1    other.test'
    End

    It 'fails when the hosts file does not exist'
        HOSTS_FILE="${__tmp__}/missing"

        When call _remove_host 'example.test'
        The status should be failure
        The error should equal "error: _remove_host: \"${__tmp__}/missing\" file not found"
    End

    It 'fails when the hosts file cannot be updated'
        __sudo_fails__='true'

        When call _remove_host 'example.test'
        The status should be failure
        The line 1 of output should include 'sudo cp'
        The error should include '_remove_host: could not update'
        The contents of file "${HOSTS_FILE}" should equal '127.0.0.1    localhost
127.0.0.1    example.test alias.test
127.0.0.1    other.test'
    End

    It 'fails with a missing parameter'
        When call _remove_host
        The status should be failure
        The error should equal 'error: _remove_host: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _remove_host 'a' 'b'
        The status should be failure
        The error should equal 'error: _remove_host: too many arguments (2)'
    End
End
