# shellcheck shell=sh

Describe '_get_current_branch'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_get_current_branch.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints the current branch'
            When call _get_current_branch
            The output should equal 'main'
            The status should be success
        End

        It 'prints the git command in verbose mode'
            When call _get_current_branch -v
            The line 1 of output should equal 'git rev-parse --abbrev-ref HEAD 2>/dev/null'
            The line 2 of output should equal 'main'
            The status should be success
        End

        It 'fails on a detached HEAD'
            git checkout -q --detach

            When call _get_current_branch
            The error should equal 'error: HEAD is detached, no branch is checked out'
            The status should be failure
        End
    End

    Context 'with invalid arguments'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints the help'
            When call _get_current_branch -h
            The output should include 'Get current branch name'
            The status should be success
        End

        It 'rejects an invalid option'
            When call _get_current_branch -z
            The output should equal 'error: invalid option "z"'
            The status should be failure
        End

        It 'rejects a positional argument'
            When call _get_current_branch extra
            The line 1 of output should equal 'error: too many arguments (1)'
            The status should be failure
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _get_current_branch
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End

    Context 'without git installed'
        Before 'spec_setup_limited_path grep'
        After 'spec_teardown_limited_path'

        It 'reports the missing dependency'
            When call _get_current_branch
            The output should equal 'error: git required, enter: "sudo apt-get install -y git" to install'
            The status should be failure
        End
    End
End
