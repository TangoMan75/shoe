# shellcheck shell=sh

Describe '_get_functions_names'
    _DANGER=''
    _DEFAULT=''
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_functions_names.sh"

    It 'lists public function names'
        When call _get_functions_names "$(fixture_path 'reflexion_test.sh')"
        The output should equal "public_function
another_public
one_liner"
        The status should be success
    End

    It 'lists private functions when the second argument is true'
        When call _get_functions_names "$(fixture_path 'reflexion_test.sh')" 'true'
        The output should equal "public_function
another_public
one_liner
_private_function"
        The status should be success
    End

    It 'keeps a private function declared with the function keyword private'
        When call _get_functions_names "$(fixture_path 'private_functions.sh')"
        The output should equal 'public_entry'
        The status should be success
    End

    It 'lists a function declared with the function keyword when private is true'
        When call _get_functions_names "$(fixture_path 'private_functions.sh')" 'true'
        The output should equal "public_entry
_private_entry"
        The status should be success
    End

    It 'returns nothing when the script has no function'
        When call _get_functions_names "$(fixture_path 'fixture1.sh')"
        The output should equal ''
        The status should be success
    End

    It 'fails when the mandatory argument is missing'
        When call _get_functions_names
        The status should be failure
        The error should equal 'error: _get_functions_names: some mandatory parameter is missing'
    End

    It 'fails when too many arguments are given'
        When call _get_functions_names "$(fixture_path 'reflexion_test.sh')" 'true' 'extra'
        The status should be failure
        The error should equal 'error: _get_functions_names: too many arguments (3)'
    End

    It 'fails when the file does not exist'
        When call _get_functions_names 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _get_functions_names: "nonexistent.sh" file not found'
    End

    Context 'when realpath fails'
        It 'reports the resolution failure instead of reading stdin'
            # A shell function shadows the command without relying on PATH
            # order: BusyBox keeps its applets reachable even when they are
            # not in PATH.
            realpath() { return 1; }

            When call _get_functions_names "$(fixture_path 'reflexion_test.sh')"
            The status should be failure
            The error should include 'could not resolve'
        End
    End
End
