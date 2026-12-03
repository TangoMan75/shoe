# shellcheck shell=sh

Describe '_commit_exists'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_commit_exists.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints true for the HEAD commit'
            When call _commit_exists 'HEAD'
            The output should equal 'true'
            The status should be success
        End

        It 'prints true for a full commit hash'
            __commit_hash__="$(git rev-parse HEAD)"

            When call _commit_exists "${__commit_hash__}"
            The output should equal 'true'
            The status should be success
        End

        It 'prints false for an unknown commit'
            When call _commit_exists '0000000000000000000000000000000000000000'
            The output should equal 'false'
            The status should be success
        End

        It 'prints the git command in verbose mode'
            When call _commit_exists 'HEAD' -v
            The line 1 of output should equal 'git cat-file commit HEAD >/dev/null 2>&1 && echo true || echo false'
            The line 2 of output should equal 'true'
            The status should be success
        End
    End

    Context 'with invalid arguments'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints the help'
            When call _commit_exists -h
            The output should include 'Check commit exists'
            The status should be success
        End

        It 'rejects an invalid option'
            When call _commit_exists -z
            The output should equal 'error: invalid option "z"'
            The status should be failure
        End

        It 'fails when the commit hash is missing'
            When call _commit_exists
            The error should equal 'error: _commit_exists: some mandatory parameter is missing'
            The output should include 'usage:'
            The status should be failure
        End

        It 'fails with too many arguments'
            When call _commit_exists a b
            The error should equal 'error: _commit_exists: too many arguments (2)'
            The output should include 'usage:'
            The status should be failure
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _commit_exists 'HEAD'
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End
End
