# shellcheck shell=sh

Describe '_check_duplicate_functions'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_functions_names.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/validation/_check_duplicate_functions.sh"

    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __work_dir__="$(temp_dir)"
        __fixture__="${__work_dir__}/script.sh"
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
    }

    It 'succeeds when every function is defined once'
        printf '%s\n' \
            '#!/bin/sh' \
            'hello() { :; }' \
            'goodbye() { :; }' > "${__fixture__}"

        When call _check_duplicate_functions "${__fixture__}"
        The status should be success
    End

    It 'fails when a function is defined twice'
        printf '%s\n' \
            '#!/bin/sh' \
            'hello() { :; }' \
            'goodbye() { :; }' \
            'hello() { :; }' > "${__fixture__}"

        When run _check_duplicate_functions "${__fixture__}"
        The status should be failure
        The error should equal 'error: function "hello" is defined multiple times'
    End

    It 'also inspects private functions'
        printf '%s\n' \
            '#!/bin/sh' \
            '_hidden() { :; }' \
            '_hidden() { :; }' > "${__fixture__}"

        When run _check_duplicate_functions "${__fixture__}"
        The status should be failure
        The error should equal 'error: function "_hidden" is defined multiple times'
    End

    It 'fails with a missing argument'
        When run _check_duplicate_functions
        The status should be failure
        The error should equal 'error: _check_duplicate_functions: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _check_duplicate_functions 'script.sh' 'extra'
        The status should be failure
        The error should equal 'error: _check_duplicate_functions: too many arguments (2)'
    End
End
