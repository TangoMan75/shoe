# shellcheck shell=sh

Describe '_own'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_own.sh"

    # Never touch real ownership: pin the identity and shadow chown/sudo.
    Before 'whoami() { printf "testuser\n"; }'
    Before 'chown() { printf "chown %s\n" "$*"; }'
    Before 'sudo() { printf "sudo %s\n" "$*"; }'
    Before 'tmp_dir="$(temp_dir)"'
    Before 'printf "content\n" > "${tmp_dir}/file"'
    Before 'mkdir "${tmp_dir}/folder"'
    After 'rm -rf "${tmp_dir}"'

    It 'fails without a source'
        When call _own
        The status should be failure
        The error should include '_own: some mandatory parameter is missing'
        The output should include 'usage:'
    End

    It 'fails with too many arguments'
        When call _own a b
        The status should be failure
        The error should equal 'error: _own: too many arguments (2)'
        The output should include 'usage:'
    End

    It 'fails with an invalid source'
        When call _own "${tmp_dir}/missing"
        The status should be failure
        The error should include 'is invalid'
    End

    It 'fails when -u has no value'
        When call _own -u
        The status should be failure
        The output should include 'error: "-u" requires value'
    End

    It 'fails when -g has no value'
        When call _own -g
        The status should be failure
        The output should include 'error: "-g" requires value'
    End

    It 'fails with an invalid option'
        When call _own -z "${tmp_dir}/file"
        The status should be failure
        The output should include 'error: invalid option "z"'
    End

    It 'prints help'
        When call _own -h
        The status should be success
        The output should include 'description:'
        The output should include 'usage:'
    End

    It 'changes the owner to the current user'
        When call _own "${tmp_dir}/file"
        The status should be success
        The output should include 'chown "testuser:testuser"'
        The output should include 'chown testuser:testuser'
    End

    It 'uses the provided user and group'
        When call _own -u alice -g staff "${tmp_dir}/file"
        The status should be success
        The output should include 'chown "alice:staff"'
    End

    It 'sets the owner to root with -R'
        When call _own -R "${tmp_dir}/file"
        The status should be success
        The output should include 'chown "root:root"'
    End

    It 'sets the owner to nobody:nogroup with -n'
        When call _own -n "${tmp_dir}/file"
        The status should be success
        The output should include 'chown "nobody:nogroup"'
    End

    It 'changes ownership recursively with -r'
        When call _own -r "${tmp_dir}/folder"
        The status should be success
        The output should include 'chown "testuser:testuser" -R'
    End

    It 'runs chown through sudo with -s'
        When call _own -s "${tmp_dir}/file"
        The status should be success
        The output should include 'sudo chown "testuser:testuser"'
    End

    It 'fails when -r is used on a file'
        When call _own -r "${tmp_dir}/file"
        The status should be failure
        The error should include 'is not a valid directory'
    End

    It 'accepts positional parameters after --'
        When call _own -- "${tmp_dir}/file"
        The status should be success
        The output should include 'chown "testuser:testuser"'
    End
End
