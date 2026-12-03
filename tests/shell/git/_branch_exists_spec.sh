# shellcheck shell=sh

Describe '_branch_exists'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_branch_exists.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints true for an existing local branch'
            When call _branch_exists 'main'
            The output should equal 'true'
            The status should be success
        End

        It 'prints false for an unknown branch'
            When call _branch_exists 'nope'
            The output should equal 'false'
            The status should be success
        End

        It 'prints true for an existing branch in all references'
            When call _branch_exists -a 'feat/BAR-02/feature-branch'
            The output should equal 'true'
            The status should be success
        End

        It 'prints true for an existing remote branch'
            git update-ref refs/remotes/origin/remote-only HEAD

            When call _branch_exists -r 'remote-only'
            The output should equal 'true'
            The status should be success
        End

        It 'prints false for a local branch when only remotes are searched'
            When call _branch_exists -r 'main'
            The output should equal 'false'
            The status should be success
        End

        It 'prints the git command in verbose mode'
            When call _branch_exists -v 'main'
            The line 1 of output should equal 'git show-ref --quiet --heads main && echo true || echo false'
            The line 2 of output should equal 'true'
            The status should be success
        End
    End

    Context 'with invalid arguments'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints the help'
            When call _branch_exists -h
            The output should include 'Check branch exists'
            The status should be success
        End

        It 'rejects an invalid option'
            When call _branch_exists -z
            The output should equal 'error: invalid option "z"'
            The status should be failure
        End

        It 'fails when the branch name is missing'
            When call _branch_exists
            The error should equal 'error: _branch_exists: some mandatory parameter is missing'
            The output should include 'usage:'
            The status should be failure
        End

        It 'fails with too many arguments'
            When call _branch_exists a b
            The error should equal 'error: _branch_exists: too many arguments (2)'
            The output should include 'usage:'
            The status should be failure
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _branch_exists 'main'
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End
End
