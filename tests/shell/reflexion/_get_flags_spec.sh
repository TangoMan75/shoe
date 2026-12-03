# shellcheck shell=sh

Describe '_get_flags'
    _DANGER=''
    _DEFAULT=''
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_flags.sh"

    It 'lists public flags'
        When call _get_flags "$(fixture_path 'reflexion_test.sh')"
        The output should equal "public_flag
another_flag"
        The status should be success
    End

    It 'does not list a private flag'
        When call _get_flags "$(fixture_path 'reflexion_test.sh')"
        The output should not include '_private_flag'
        The status should be success
    End

    It 'lists a flag declared in a standalone file'
        When call _get_flags "$(fixture_path 'scoped/flags.sh')"
        The output should equal 'verbose'
        The status should be success
    End

    It 'returns nothing when the script has no flag'
        When call _get_flags "$(fixture_path 'fixture1.sh')"
        The output should equal ''
        The status should be success
    End

    It 'fails when the mandatory argument is missing'
        When call _get_flags
        The status should be failure
        The error should equal 'error: _get_flags: some mandatory parameter is missing'
    End

    It 'fails when too many arguments are given'
        When call _get_flags 'a' 'b'
        The status should be failure
        The error should equal 'error: _get_flags: too many arguments (2)'
    End

    It 'fails when the file does not exist'
        When call _get_flags 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _get_flags: "nonexistent.sh" file not found'
    End
End
