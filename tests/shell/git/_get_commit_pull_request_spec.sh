# shellcheck shell=sh

Describe '_get_commit_pull_request'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_parse_commit_pull_request.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_get_commit_pull_request.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'returns the pull request of the HEAD commit'
            When call _get_commit_pull_request
            The output should equal '4321'
            The status should be success
        End

        It 'returns nothing when the commit has no pull request'
            git commit -q --allow-empty -m 'fix: Subject (BAR-2)'

            When call _get_commit_pull_request
            The output should equal ''
            The status should be success
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _get_commit_pull_request
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End
End
