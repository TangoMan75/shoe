# shellcheck shell=sh

Describe '_get_main_branch'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_get_main_branch.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints main when the repository has a main branch'
            When call _get_main_branch
            The output should equal 'main'
            The status should be success
        End

        It 'prints master when the repository only has a master branch'
            git branch -m main master

            When call _get_main_branch
            The output should equal 'master'
            The status should be success
        End

        It 'prints nothing when there is no main nor master branch'
            git branch -m main trunk

            When call _get_main_branch
            The output should equal ''
            The status should be success
        End

        It 'prints the git command in verbose mode'
            When call _get_main_branch -v
            The line 1 of output should equal 'git show-ref --heads --quiet main || git show-ref --quiet refs/remotes/origin/main || git show-ref --heads --quiet master || git show-ref --quiet refs/remotes/origin/master'
            The status should be success
        End
    End

    Context 'with invalid arguments'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints the help'
            When call _get_main_branch -h
            The output should include 'Get main branch name'
            The status should be success
        End

        It 'rejects an invalid option'
            When call _get_main_branch -z
            The output should equal 'error: invalid option "z"'
            The status should be failure
        End

        It 'rejects a positional argument'
            When call _get_main_branch extra
            The line 1 of output should equal 'error: too many arguments (1)'
            The status should be failure
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _get_main_branch
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End

    Context 'without git installed'
        Before 'spec_setup_limited_path grep'
        After 'spec_teardown_limited_path'

        It 'reports the missing dependency'
            When call _get_main_branch
            The output should equal 'error: git required, enter: "sudo apt-get install -y git" to install'
            The status should be failure
        End
    End
End
