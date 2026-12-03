# shellcheck shell=sh

Describe '_validate_positionals'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_escape_printf.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/validation/_is_valid.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/validation/_validate.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/validation/_validate_positionals.sh"

    # The shoedoc parser is not under test: the records are supplied here.
    _get_function_parameters() { printf '%s\n' "${__records__}"; }

    Before 'create_separator'
    Before 'create_work_dir'
    After 'unset_separator'
    After 'remove_work_dir'

    create_separator() {
        __separator__="$(printf '\037')"
        __records__=''
    }

    unset_separator() {
        unset __separator__
        unset __records__
    }

    create_work_dir() {
        __work_dir__="$(temp_dir)" || return 1
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
    }

    It 'assigns positional values to the declared variables'
        __records__="param${__separator__}WHO${__separator__}${__separator__}${__separator__}/^[A-Za-z-]+$/${__separator__}${__separator__}${__separator__}The recipient.
param${__separator__}COUNT${__separator__}${__separator__}${__separator__}${__separator__}1${__separator__}${__separator__}Repetition count."

        When call _validate_positionals 'script.sh' 'greet' 'World' '42'
        The status should be success
        The variable WHO should equal 'World'
        The variable COUNT should equal '42'
    End

    It 'assigns the declared default value'
        __records__="param${__separator__}WHO${__separator__}${__separator__}${__separator__}/^[A-Za-z-]+$/${__separator__}${__separator__}${__separator__}The recipient.
param${__separator__}COUNT${__separator__}${__separator__}${__separator__}${__separator__}1${__separator__}${__separator__}Repetition count."

        When call _validate_positionals 'script.sh' 'greet' 'World'
        The status should be success
        The variable COUNT should equal '1'
    End

    It 'resets a parameter that has no value and no default'
        __records__="param${__separator__}WHO${__separator__}${__separator__}${__separator__}${__separator__}${__separator__}${__separator__}The recipient."
        WHO='leaked'

        When call _validate_positionals 'script.sh' 'greet'
        The status should be success
        The variable WHO should equal ''
    End

    It 'rejects a value that does not match its constraint'
        __records__="param${__separator__}WHO${__separator__}${__separator__}${__separator__}/^[A-Za-z-]+$/${__separator__}${__separator__}${__separator__}The recipient."
        WHO='unchanged'

        When run _validate_positionals 'script.sh' 'greet' 'W0rld'
        The status should be failure
        The error should equal 'error: invalid "WHO", expected "/^[A-Za-z-]+$/", "W0rld" given'
        The variable WHO should equal 'unchanged'
    End

    It 'fails when surplus values are supplied'
        __records__="param${__separator__}WHO${__separator__}${__separator__}${__separator__}${__separator__}${__separator__}${__separator__}The recipient."

        When run _validate_positionals 'script.sh' 'greet' 'World' 'extra'
        The status should be failure
        The error should equal 'error: _validate_positionals: too many arguments (2)'
    End

    It 'fails when a required parameter has no value'
        __records__="param${__separator__}WHO${__separator__}${__separator__}${__separator__}${__separator__}${__separator__}true${__separator__}The recipient."

        When run _validate_positionals 'script.sh' 'greet'
        The status should be failure
        The error should equal 'error: _validate_positionals: "WHO" is required'
    End

    It 'preserves spaces in values'
        __records__="param${__separator__}RANGE${__separator__}${__separator__}${__separator__}${__separator__}${__separator__}${__separator__}Range."

        When call _validate_positionals 'script.sh' 'greet' 'local range'
        The status should be success
        The variable RANGE should equal 'local range'
    End

    It 'preserves spaces in default values'
        __records__="param${__separator__}RANGE${__separator__}${__separator__}${__separator__}${__separator__}\"local range\"${__separator__}${__separator__}Range."

        When call _validate_positionals 'script.sh' 'greet'
        The status should be success
        The variable RANGE should equal 'local range'
    End

    It 'assigns a default as literal text'
        __records__="param${__separator__}PAYLOAD${__separator__}${__separator__}${__separator__}${__separator__}\`touch ${__work_dir__}/pwned\`${__separator__}${__separator__}Payload."

        When call _validate_positionals 'script.sh' 'greet'
        The status should be success
        The variable PAYLOAD should equal "\`touch ${__work_dir__}/pwned\`"
        The path "${__work_dir__}/pwned" should not be exist
    End

    It 'keeps a redirection in a default literal'
        __records__="param${__separator__}TARGET${__separator__}${__separator__}${__separator__}${__separator__}2 > ${__work_dir__}/sideeffect${__separator__}${__separator__}Target."

        When call _validate_positionals 'script.sh' 'greet'
        The status should be success
        The variable TARGET should equal "2 > ${__work_dir__}/sideeffect"
        The path "${__work_dir__}/sideeffect" should not be exist
    End

    It 'rejects a parameter name reserved for the kernel'
        __records__="param${__separator__}__command__${__separator__}${__separator__}${__separator__}${__separator__}${__separator__}${__separator__}Reserved."

        When call _validate_positionals 'script.sh' 'greet'
        The status should be failure
        The error should equal 'error: _validate_positionals: invalid parameter name: __command__'
    End

    It 'rejects a parameter name that is not an identifier'
        __records__="param${__separator__}X;Y${__separator__}${__separator__}${__separator__}${__separator__}${__separator__}${__separator__}Invalid."

        When call _validate_positionals 'script.sh' 'greet'
        The status should be failure
        The error should equal 'error: _validate_positionals: invalid parameter name: X;Y'
    End

    It 'ignores options and flags declared in the shoedoc'
        __records__="option${__separator__}COUNT${__separator__}c${__separator__}count${__separator__}${__separator__}1${__separator__}${__separator__}Repetition count.
flag${__separator__}VERBOSE${__separator__}${__separator__}verbose${__separator__}${__separator__}${__separator__}${__separator__}Verbose."

        When call _validate_positionals 'script.sh' 'greet'
        The status should be success
        The variable COUNT should be undefined
        The variable VERBOSE should be undefined
    End

    It 'fails with a missing argument'
        When run _validate_positionals
        The status should be failure
        The error should equal 'error: _validate_positionals: some mandatory parameter is missing'
    End

    It 'fails with a missing function name'
        When run _validate_positionals 'script.sh'
        The status should be failure
        The error should equal 'error: _validate_positionals: some mandatory parameter is missing'
    End
End
