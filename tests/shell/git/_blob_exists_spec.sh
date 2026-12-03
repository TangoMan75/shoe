# shellcheck shell=sh

Describe '_blob_exists'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_blob_exists.sh"

    add_blob() {
        __blob_hash__="$(printf 'hello' | git hash-object -w --stdin)"
    }

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints true for an existing blob'
            add_blob

            When call _blob_exists "${__blob_hash__}"
            The output should equal 'true'
            The status should be success
        End

        It 'prints false for an unknown blob'
            When call _blob_exists '0000000000000000000000000000000000000000'
            The output should equal 'false'
            The status should be success
        End

        It 'prints the git command in verbose mode'
            add_blob

            When call _blob_exists "${__blob_hash__}" -v
            The line 1 of output should equal "git cat-file -e \"${__blob_hash__}^{blob}\""
            The line 2 of output should equal 'true'
            The status should be success
        End
    End

    Context 'with invalid arguments'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'prints the help'
            When call _blob_exists -h
            The output should include 'Check blob exists'
            The status should be success
        End

        It 'rejects an invalid option'
            When call _blob_exists -z
            The output should equal 'error: invalid option "z"'
            The status should be failure
        End

        It 'fails when the blob hash is missing'
            When call _blob_exists
            The error should equal 'error: _blob_exists: some mandatory parameter is missing'
            The output should include 'usage:'
            The status should be failure
        End

        It 'fails with too many arguments'
            When call _blob_exists a b
            The error should equal 'error: _blob_exists: too many arguments (2)'
            The output should include 'usage:'
            The status should be failure
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _blob_exists 'abc'
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End
End
