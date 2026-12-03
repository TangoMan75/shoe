# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_set_host'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_mktemp.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/network/_remove_host.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/network/_set_host.sh"

    # Run the privileged commands without root; the tests only touch a
    # temporary hosts file.
    sudo() {
        "$@"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; HOSTS_FILE="${__tmp__}/hosts"; : > "${HOSTS_FILE}"
printf "%s\n" "127.0.0.1    localhost" "127.0.0.1    example.test" "127.0.0.1    other.test" > "${HOSTS_FILE}"'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'replaces the existing entry'
        When call _set_host 'example.test'
        The status should be success
        The contents of file "${HOSTS_FILE}" should equal '127.0.0.1    localhost
127.0.0.1    other.test
127.0.0.1    example.test'
        The line 1 of output should include 'sudo cp'
        The output should include 'sudo tee -a'""
    End

    It 'appends the entry when it is missing'
        When call _set_host 'new.test'
        The status should be success
        The contents of file "${HOSTS_FILE}" should equal '127.0.0.1    localhost
127.0.0.1    example.test
127.0.0.1    other.test
127.0.0.1    new.test'
        The output should include 'sudo tee -a'
    End

    It 'rejects a hostile hostname'
        When call _set_host 'example.test"; echo PWNED'
        The status should be failure
        The error should equal 'error: _set_host: invalid hostname "example.test"; echo PWNED"'
        The contents of file "${HOSTS_FILE}" should equal '127.0.0.1    localhost
127.0.0.1    example.test
127.0.0.1    other.test'
    End

    It 'fails with a missing parameter'
        When call _set_host
        The status should be failure
        The error should equal 'error: _set_host: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _set_host 'a' 'b'
        The status should be failure
        The error should equal 'error: _set_host: too many arguments (2)'
    End
End
