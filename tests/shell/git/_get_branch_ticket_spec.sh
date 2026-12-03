# shellcheck shell=sh

Describe '_get_branch_ticket'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_parse_branch_ticket.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_get_branch_ticket.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'returns the ticket of the current branch'
            git checkout -q 'feat/BAR-02/feature-branch'

            When call _get_branch_ticket
            The output should equal 'BAR-02'
            The status should be success
        End

        It 'returns nothing when the branch has no ticket'
            When call _get_branch_ticket
            The output should equal ''
            The status should be success
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _get_branch_ticket
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End

    Context 'without git installed'
        Before 'spec_setup_limited_path'
        After 'spec_teardown_limited_path'

        It 'reports the missing dependency'
            When call _get_branch_ticket
            The output should equal 'error: git required, enter: "sudo apt-get install -y git" to install'
            The status should be failure
        End
    End
End
