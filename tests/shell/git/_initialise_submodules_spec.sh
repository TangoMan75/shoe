# shellcheck shell=sh

Describe '_initialise_submodules'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_is_installed.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_get_package_name.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_check_installed.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_initialise_submodules.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'updates the submodules'
            When call _initialise_submodules
            The output should include 'git submodule update --init --recursive'
            The status should be success
        End

        It 'succeeds when the repository has no submodule'
            When call _initialise_submodules
            The output should include 'git submodule update --init --recursive'
            The error should equal ''
            The status should be success
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _initialise_submodules
            The error should equal 'error: not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End
End
