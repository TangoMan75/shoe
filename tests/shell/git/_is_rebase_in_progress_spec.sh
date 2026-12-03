# shellcheck shell=sh

Describe '_is_rebase_in_progress'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_is_rebase_in_progress.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints false when no rebase is in progress'
            When call _is_rebase_in_progress
            The output should equal 'false'
            The status should be success
        End

        It 'prints true during an interactive rebase'
            mkdir "$(git rev-parse --git-dir)/rebase-merge"

            When call _is_rebase_in_progress
            The output should equal 'true'
            The status should be success
        End

        It 'prints true during an applied rebase'
            mkdir "$(git rev-parse --git-dir)/rebase-apply"

            When call _is_rebase_in_progress
            The output should equal 'true'
            The status should be success
        End

        It 'prints the test command in verbose mode'
            When call _is_rebase_in_progress -v
            The line 1 of output should equal 'test -d ".git/rebase-merge" || test -d ".git/rebase-apply"'
            The line 2 of output should equal 'false'
            The status should be success
        End
    End

    Context 'with invalid arguments'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints the help'
            When call _is_rebase_in_progress -h
            The output should include 'Check rebase is in progress'
            The status should be success
        End

        It 'rejects an invalid option'
            When call _is_rebase_in_progress -z
            The output should equal 'error: invalid option "z"'
            The status should be failure
        End

        It 'rejects a positional argument'
            When call _is_rebase_in_progress extra
            The line 1 of output should equal 'error: too many arguments (1)'
            The status should be failure
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _is_rebase_in_progress
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End
End
