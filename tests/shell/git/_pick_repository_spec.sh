# shellcheck shell=sh

Describe '_pick_repository'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_mktemp.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_pick_repository.sh"

    # The GitHub listing is replaced by a fixture, so the spec stays offline.
    _list_github() {
        if [ -n "${SPEC_EMPTY_REPOSITORIES:-}" ]; then
            return 0
        fi

        printf '%s\n' 'https://github.com/alice/one'
        printf '%s\n' 'https://github.com/alice/two'
    }

    It 'prints the selected repository'
        Data '2'

        When call _pick_repository alice
        The line 1 of output should equal '1) https://github.com/alice/one'
        The line 2 of output should equal '2) https://github.com/alice/two'
        The line 3 of output should equal 'Please select repository : '
        The line 4 of output should equal 'https://github.com/alice/two'
        The status should be success
    End

    It 'prints the first repository when the first choice is selected'
        Data '1'

        When call _pick_repository alice
        The line 4 of output should equal 'https://github.com/alice/one'
        The status should be success
    End

    It 'prints the help'
        When call _pick_repository -h
        The output should include 'Select a repository among multiple options'
        The status should be success
    End

    It 'rejects an invalid option'
        When call _pick_repository -z
        The output should equal 'error: invalid option "z"'
        The status should be failure
    End

    It 'fails when the owner is missing'
        When call _pick_repository
        The error should equal 'error: _pick_repository: some mandatory parameter is missing'
        The output should include 'usage:'
        The status should be failure
    End

    It 'fails with too many arguments'
        When call _pick_repository alice extra
        The error should equal 'error: _pick_repository: too many arguments (2)'
        The output should include 'usage:'
        The status should be failure
    End

    It 'fails when no repository is found'
        SPEC_EMPTY_REPOSITORIES='true'

        When call _pick_repository alice
        The line 1 of output should equal 'error: No repositories found'
        The status should be failure
    End

    It 'fails when the input is empty'
        Data ''

        When call _pick_repository alice
        The output should include 'Please select repository'
        The status should be failure
    End
End
