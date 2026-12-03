# shellcheck shell=sh

Describe '_print_jira_url'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_print_jira_url.sh"

    It 'prints the Jira URL for a ticket'
        export JIRA_SERVER='jira.example.com'

        When call _print_jira_url 'FOO-123'
        The output should equal 'https://jira.example.com/browse/FOO-123'
        The status should be success
    End

    It 'prints the URL with an empty server'
        export JIRA_SERVER=''

        When call _print_jira_url 'FOO-123'
        The output should equal 'https:///browse/FOO-123'
        The status should be success
    End

    It 'fails when the ticket is missing'
        export JIRA_SERVER='jira.example.com'

        When call _print_jira_url
        The error should equal 'error: _print_jira_url: some mandatory parameter is missing'
        The status should be failure
    End

    It 'fails with too many arguments'
        export JIRA_SERVER='jira.example.com'

        When call _print_jira_url 'FOO-1' 'BAR-2'
        The error should equal 'error: _print_jira_url: too many arguments (2)'
        The status should be failure
    End
End
