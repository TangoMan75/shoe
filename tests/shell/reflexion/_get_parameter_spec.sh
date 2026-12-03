# shellcheck shell=sh

Describe '_get_parameter'
    _DANGER=''
    _DEFAULT=''
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_parameter.sh"

    Before 'tmp_file="$(mktemp)"'
    After 'rm -f "${tmp_file}"'

    It 'returns the value of an existing key'
        When call _get_parameter "$(fixture_path 'parameters.env')" 'KEY1'
        The output should equal 'value1'
        The status should be success
    End

    It 'returns the value of a private key'
        When call _get_parameter "$(fixture_path 'parameters.env')" 'PRIVATE_KEY'
        The output should equal 'priv'
        The status should be success
    End

    It 'strips double quotes around a value'
        When call _get_parameter "$(fixture_path 'parameters.env')" 'QUOTED_KEY'
        The output should equal 'quoted_value'
        The status should be success
    End

    It 'strips single quotes around a value'
        printf "SPACED='x y'\n" > "${tmp_file}"
        When call _get_parameter "${tmp_file}" 'SPACED'
        The output should equal 'x y'
        The status should be success
    End

    It 'restores a single quote escaped by _set_parameter'
        printf '%s\n' "QUOTE='it'\\''s'" > "${tmp_file}"
        When call _get_parameter "${tmp_file}" 'QUOTE'
        The output should equal "it's"
        The status should be success
    End

    It 'returns nothing for an unknown key'
        When call _get_parameter "$(fixture_path 'parameters.env')" 'NONEXISTENT'
        The output should equal ''
        The status should be success
    End

    It 'fails when both arguments are missing'
        When call _get_parameter
        The status should be failure
        The error should equal 'error: _get_parameter: some mandatory parameter is missing'
    End

    It 'fails when the key is missing'
        When call _get_parameter "$(fixture_path 'parameters.env')"
        The status should be failure
        The error should equal 'error: _get_parameter: some mandatory parameter is missing'
    End

    It 'fails when too many arguments are given'
        When call _get_parameter "$(fixture_path 'parameters.env')" 'KEY1' 'extra'
        The status should be failure
        The error should equal 'error: _get_parameter: too many arguments (3)'
    End

    It 'rejects an invalid key'
        When call _get_parameter "$(fixture_path 'parameters.env')" 'KEY1.*'
        The status should be failure
        The error should equal 'error: _get_parameter: invalid parameter name "KEY1.*"'
    End

    It 'rejects a key starting with a digit'
        When call _get_parameter "$(fixture_path 'parameters.env')" '1KEY'
        The status should be failure
        The error should equal 'error: _get_parameter: invalid parameter name "1KEY"'
    End

    It 'fails when the file does not exist'
        When call _get_parameter 'nonexistent.env' 'KEY1'
        The status should be failure
        The error should equal 'error: _get_parameter: "nonexistent.env" file not found'
    End
End
