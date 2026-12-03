# shellcheck shell=sh

Describe '_get_commit_type'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_parse_branch_type.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_parse_commit_type.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_get_branch_type.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_get_commit_type.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'returns the type parsed from the HEAD commit'
            When call _get_commit_type
            The output should equal 'feat'
            The status should be success
        End

        It 'prefers the type of a conventional branch over the commit'
            git checkout -q 'feat/BAR-02/feature-branch'
            git commit -q --allow-empty -m 'fix: Other subject'

            When call _get_commit_type
            The output should equal 'feat'
            The status should be success
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _get_commit_type
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End
End
