# shellcheck shell=sh

Describe '_pick_branch'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_mktemp.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_get_main_branch.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_pick_branch.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'selects the first branch of the list'
            Data '1'

            When call _pick_branch
            The line 1 of output should equal '1) feat/BAR-02/feature-branch'
            The line 2 of output should equal 'Please select branch : '
            The line 3 of output should equal 'feat/BAR-02/feature-branch'
            The status should be success
        End

        It 'includes the main branch with the -m flag'
            git checkout -q 'feat/BAR-02/feature-branch'
            Data '1'

            When call _pick_branch -m
            The line 1 of output should equal '1) main'
            The line 3 of output should equal 'main'
            The status should be success
        End

        It 'includes the current branch with the -c flag'
            git checkout -q -b current-work
            Data '1'

            When call _pick_branch -c
            The line 1 of output should equal '1) current-work'
            The line 4 of output should equal 'current-work'
            The status should be success
        End

        It 'includes remote branches with the -a flag'
            git update-ref refs/remotes/origin/remote-only HEAD
            Data '1'

            When call _pick_branch -a
            The output should include 'remote-only'
            The status should be success
        End

        It 'filters the branch list with the -F option'
            Data '1'

            When call _pick_branch -F 'feature'
            The line 1 of output should equal '1) feat/BAR-02/feature-branch'
            The line 3 of output should equal 'feat/BAR-02/feature-branch'
            The status should be success
        End

        It 'prints the help'
            When call _pick_branch -h
            The output should include 'Select a branch among multiple options'
            The status should be success
        End

        It 'rejects an invalid option'
            When call _pick_branch -z
            The output should equal 'error: invalid option "z"'
            The status should be failure
        End

        It 'fails when the -F option has no value'
            When call _pick_branch -F
            The output should equal 'error: "-F" requires value'
            The status should be failure
        End

        It 'rejects a positional argument'
            When call _pick_branch 'extra'
            The line 1 of output should equal 'error: too many arguments (1)'
            The status should be failure
        End

        It 'fails when there is no branch to select'
            git branch -q -D 'feat/BAR-02/feature-branch'
            Data '1'

            When call _pick_branch
            The line 1 of output should equal 'error: No branches found'
            The status should be failure
        End

        It 'fails when the input is empty'
            Data ''

            When call _pick_branch
            The output should include 'Please select branch'
            The status should be failure
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _pick_branch
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End
End
