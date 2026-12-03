# shellcheck shell=sh

Describe '_list_github'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_list_github.sh"

    Context 'with the github api stubbed'
        Before 'setup_stubs'
        After 'teardown_stubs'

        It 'prints the repository urls'
            stub curl 'true'
            stub jq "printf '%s\n' 'https://github.com/alice/one'"

            When call _list_github alice
            The output should equal 'https://github.com/alice/one'
            The status should be success
        End

        It 'prints the command in verbose mode'
            stub curl 'true'
            stub jq "printf '%s\n' 'https://github.com/alice/one'"

            When call _list_github alice -v
            The line 1 of output should equal 'curl -s "https://api.github.com/users/alice/repos" | jq -r '"'"'.[].html_url'"'"''
            The line 2 of output should equal 'https://github.com/alice/one'
            The status should be success
        End

        It 'prints the help'
            stub curl 'true'
            stub jq 'true'

            When call _list_github -h
            The output should include "Lists user's GitHub repositories"
            The status should be success
        End

        It 'rejects an invalid option'
            stub curl 'true'
            stub jq 'true'

            When call _list_github -z
            The output should equal 'error: invalid option "z"'
            The status should be failure
        End

        It 'fails when the owner is missing'
            stub curl 'true'
            stub jq 'true'

            When call _list_github
            The error should equal 'error: _list_github: some mandatory parameter is missing'
            The output should include 'usage:'
            The status should be failure
        End

        It 'fails with too many arguments'
            stub curl 'true'
            stub jq 'true'

            When call _list_github alice extra
            The error should equal 'error: _list_github: too many arguments (2)'
            The output should include 'usage:'
            The status should be failure
        End
    End

    Context 'without jq installed'
        Before 'spec_setup_limited_path curl'
        After 'spec_teardown_limited_path'

        It 'reports the missing dependency'
            When call _list_github alice
            The output should equal 'error: jq required, enter: "sudo apt-get install -y jq" to install'
            The status should be failure
        End
    End

    Context 'without curl installed'
        Before 'spec_setup_limited_path'
        After 'spec_teardown_limited_path'

        It 'reports the missing dependency'
            When call _list_github alice
            The output should equal 'error: curl required, enter: "sudo apt-get install -y curl" to install'
            The status should be failure
        End
    End
End
