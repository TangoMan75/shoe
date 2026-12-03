# shellcheck shell=sh

Describe '_validate'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_escape_printf.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_constraint.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/validation/_is_valid.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/validation/_validate.sh"

    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __work_dir__="$(temp_dir)"
        __fixture__="${__work_dir__}/script.sh"

        # When no constraint is given, _validate reads it from $0: the
        # examples below run it in a subprocess pointing $0 at the fixture.
        __sources__=''
        set -- \
            'colors/constants_echo_colors.sh' \
            'colors/_echo_error.sh' \
            'colors/_escape_printf.sh' \
            'reflexion/_get_constraint.sh' \
            'validation/_is_valid.sh' \
            'validation/_validate.sh'
        while [ $# -gt 0 ]; do
            __sources__="${__sources__}. '${SHELLSPEC_PROJECT_ROOT}/src/shell/$1'; "
            shift
        done
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
        unset __sources__ __fixture__
    }

    Context 'with an explicit constraint'
        It 'succeeds with a matching value'
            When call _validate 'count=12345' '/^[0-9]+$/'
            The status should be success
        End

        It 'fails with an invalid value'
            When run _validate 'count=abc' '/^[0-9]+$/'
            The status should be failure
            The error should equal 'error: invalid "count", expected "/^[0-9]+$/", "abc" given'
        End

        It 'supports a value containing an equals sign'
            When call _validate 'value=a=b' '.*'
            The status should be success
        End
    End

    Context 'with a constraint read from the script'
        Before 'create_script'

        create_script() {
            printf '%s\n' \
                '#!/bin/sh' \
                '' \
                '## @variable {str} <name> /^[a-z]+$/ The name.' \
                'name=hello' > "${__fixture__}"
        }

        It 'reads the constraint from the script'
            When run sh -c "${__sources__} _validate 'name=hello'" \
                "${__fixture__}"
            The status should be success
        End

        It 'fails on a value that does not match the script constraint'
            When run sh -c "${__sources__} _validate 'name=HELLO'" \
                "${__fixture__}"
            The status should be failure
            The error should equal 'error: invalid "name", expected "/^[a-z]+$/", "HELLO" given'
        End
    End

    Context 'with invalid arguments'
        It 'fails with a missing argument'
            When run _validate
            The status should be failure
            The error should equal 'error: _validate: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When run _validate 'a=b' 'c' 'd'
            The status should be failure
            The error should equal 'error: _validate: too many arguments (3)'
        End
    End
End
