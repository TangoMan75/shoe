# shellcheck shell=sh

Describe '_get_branch_subject'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_parse_branch_subject.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_get_branch_subject.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'returns the subject of a conventional branch'
            git checkout -q 'feat/BAR-02/feature-branch'

            When call _get_branch_subject
            The output should equal 'feature-branch'
            The status should be success
        End

        It 'returns the branch name when it is not conventional'
            When call _get_branch_subject
            The output should equal 'main'
            The status should be success
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _get_branch_subject
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End
End
