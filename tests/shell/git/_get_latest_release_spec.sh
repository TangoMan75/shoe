# shellcheck shell=sh

Describe '_get_latest_release'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_get_latest_release.sh"

    Context 'with the github api stubbed'
        Before 'setup_stubs'
        After 'teardown_stubs'

        It 'prints the latest release without its v prefix'
            stub curl "printf '%s' '{\"tag_name\": \"v1.2.3\"}'"

            When call _get_latest_release 'owner/repository'
            The output should equal '1.2.3'
            The status should be success
        End

        It 'removes a version prefix'
            stub curl "printf '%s' '{\"tag_name\": \"Version4.5.6\"}'"

            When call _get_latest_release 'owner/repository'
            The output should equal '4.5.6'
            The status should be success
        End

        It 'keeps a bare version number'
            stub curl "printf '%s' '{\"tag_name\": \"7.8.9\"}'"

            When call _get_latest_release 'owner/repository'
            The output should equal '7.8.9'
            The status should be success
        End

        It 'fails when no release is found'
            stub curl "printf '%s' '{\"message\": \"Not Found\"}'"

            When call _get_latest_release 'owner/repository'
            The error should equal 'error: _get_latest_release: no release found for "owner/repository"'
            The status should be failure
        End

        It 'prints the help'
            When call _get_latest_release -h
            The output should include 'Get repository latest release'
            The status should be success
        End

        It 'rejects an invalid option'
            When call _get_latest_release -z
            The output should equal 'error: invalid option "z"'
            The status should be failure
        End

        It 'fails when the repository is missing'
            When call _get_latest_release
            The error should equal 'error: _get_latest_release: some mandatory parameter is missing'
            The output should include 'usage:'
            The status should be failure
        End

        It 'fails with too many arguments'
            When call _get_latest_release 'owner/repository' extra
            The error should equal 'error: _get_latest_release: too many arguments (2)'
            The output should include 'usage:'
            The status should be failure
        End
    End

    Context 'without curl installed'
        Before 'spec_setup_limited_path'
        After 'spec_teardown_limited_path'

        It 'reports the missing dependency'
            When call _get_latest_release 'owner/repository'
            The output should equal 'error: curl required, try: "sudo apt-get install -y curl"'
            The status should be failure
        End
    End
End
