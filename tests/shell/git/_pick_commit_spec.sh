# shellcheck shell=sh

Describe '_pick_commit'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_mktemp.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_pick_commit.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints the hash of the selected commit'
            Data '1'

            When call _pick_commit
            The line 3 of output should equal "$(git rev-parse HEAD)"
            The status should be success
        End

        It 'lists the requested number of commits with the -n option'
            git commit -q --allow-empty -m 'fix: Other subject'
            Data '2'

            When call _pick_commit -n 2
            The line 4 of output should equal "$(git rev-parse HEAD~1)"
            The status should be success
        End

        It 'lists the commits of the given branch'
            Data '1'

            When call _pick_commit 'main'
            The line 3 of output should equal "$(git rev-parse HEAD)"
            The status should be success
        End

        It 'prints the git command in verbose mode'
            Data '1'

            When call _pick_commit -v
            The line 1 of output should equal 'git --no-pager log --no-decorate --oneline -n 16'
            The status should be success
        End

        It 'prints the help'
            When call _pick_commit -h
            The output should include 'Select a commit among multiple options'
            The status should be success
        End

        It 'rejects an invalid option'
            When call _pick_commit -z
            The output should equal 'error: invalid option "z"'
            The status should be failure
        End

        It 'fails when the -n option has no value'
            When call _pick_commit -n
            The output should equal 'error: "-n" requires value'
            The status should be failure
        End

        It 'rejects too many positional arguments'
            When call _pick_commit 'main' 'extra'
            The line 1 of output should equal 'error: too many arguments (2)'
            The status should be failure
        End

        It 'fails when the branch has no commit'
            git checkout -q --orphan unborn
            Data '1'

            When call _pick_commit
            The line 1 of output should equal 'error: No commits found'
            The status should be failure
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _pick_commit
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End
End
