# shellcheck shell=sh

Describe '_has_parameter'
    _DANGER=''
    _DEFAULT=''
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_has_parameter.sh"

    It 'succeeds when the key exists'
        When call _has_parameter "$(fixture_path 'parameters.env')" 'KEY1'
        The status should be success
    End

    It 'succeeds when a private key exists'
        When call _has_parameter "$(fixture_path 'parameters.env')" 'PRIVATE_KEY'
        The status should be success
    End

    It 'fails when the key does not exist'
        When call _has_parameter "$(fixture_path 'parameters.env')" 'NONEXISTENT'
        The status should be failure
    End

    It 'does not match a key used as a value'
        When call _has_parameter "$(fixture_path 'parameters.env')" 'value1'
        The status should be failure
    End

    It 'fails when both arguments are missing'
        When call _has_parameter
        The status should be failure
        The error should equal 'error: _has_parameter: some mandatory parameter is missing'
    End

    It 'fails when the key is missing'
        When call _has_parameter "$(fixture_path 'parameters.env')"
        The status should be failure
        The error should equal 'error: _has_parameter: some mandatory parameter is missing'
    End

    It 'fails when too many arguments are given'
        When call _has_parameter "$(fixture_path 'parameters.env')" 'KEY1' 'extra'
        The status should be failure
        The error should equal 'error: _has_parameter: too many arguments (3)'
    End

    It 'rejects an invalid key'
        When call _has_parameter "$(fixture_path 'parameters.env')" 'KEY1.*'
        The status should be failure
        The error should equal 'error: _has_parameter: invalid parameter name "KEY1.*"'
    End

    It 'fails when the file does not exist'
        When call _has_parameter 'nonexistent.env' 'KEY1'
        The status should be failure
        The error should equal 'error: _has_parameter: "nonexistent.env" file not found'
    End
End
