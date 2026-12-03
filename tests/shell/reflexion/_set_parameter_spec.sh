# shellcheck shell=sh

Describe '_set_parameter'
    _DANGER=''
    _DEFAULT=''
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_parameter.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_set_parameter.sh"

    Before 'tmp_file="$(mktemp)"'
    After 'rm -f "${tmp_file}"'

    Context 'updating an existing parameter'
        It 'replaces the value and stores it single-quoted'
            printf 'FOO=bar\nBAZ=qux\n' > "${tmp_file}"
            When call _set_parameter "${tmp_file}" 'FOO' 'updated'
            The status should be success
            The contents of file "${tmp_file}" should equal "FOO='updated'
BAZ=qux"
        End

        It 'keeps the update lossless when read back'
            printf 'FOO=bar\n' > "${tmp_file}"
            _set_parameter "${tmp_file}" 'FOO' 'hello world'
            When call _get_parameter "${tmp_file}" 'FOO'
            The output should equal 'hello world'
            The status should be success
        End

        It 'preserves an indented assignment'
            printf '  FOO=one\n' > "${tmp_file}"
            When call _set_parameter "${tmp_file}" 'FOO' 'two'
            The status should be success
            The contents of file "${tmp_file}" should equal "  FOO='two'"
        End

        It 'preserves an exported assignment'
            printf 'export FOO=one\n' > "${tmp_file}"
            When call _set_parameter "${tmp_file}" 'FOO' 'two'
            The status should be success
            The contents of file "${tmp_file}" should equal "export FOO='two'"
        End

        It 'leaves the file untouched when the value is unchanged'
            printf 'FOO=bar\n' > "${tmp_file}"
            When call _set_parameter "${tmp_file}" 'FOO' 'bar'
            The status should be success
            The contents of file "${tmp_file}" should equal 'FOO=bar'
        End

        It 'keeps an already quoted value idempotent'
            printf "FOO='bar'\n" > "${tmp_file}"
            When call _set_parameter "${tmp_file}" 'FOO' 'bar'
            The status should be success
            The contents of file "${tmp_file}" should equal "FOO='bar'"
        End
    End

    Context 'escaping'
        It 'writes a value that sources inertly'
            printf 'FOO=bar\n' > "${tmp_file}"
            _set_parameter "${tmp_file}" 'FOO' '$(printf injected)'
            When run sh -c ". '${tmp_file}'; printf '%s' \"\${FOO}\""
            The output should equal '$(printf injected)'
            The status should be success
        End

        It 'escapes an embedded single quote'
            printf 'FOO=bar\n' > "${tmp_file}"
            _set_parameter "${tmp_file}" 'FOO' "it's"
            When run sh -c ". '${tmp_file}'; printf '%s' \"\${FOO}\""
            The output should equal "it's"
            The status should be success
        End

        It 'writes the escaped form in the file'
            printf 'FOO=bar\n' > "${tmp_file}"
            When call _set_parameter "${tmp_file}" 'FOO' "it's"
            The status should be success
            The contents of file "${tmp_file}" should equal "FOO='it'\\''s'"
        End

        It 'does not interpret backslash escapes'
            printf 'FOO=bar\n' > "${tmp_file}"
            When call _set_parameter "${tmp_file}" 'FOO' 'C:\temp\new'
            The status should be success
            The contents of file "${tmp_file}" should equal "FOO='C:\\temp\\new'"
        End
    End

    Context 'appending a missing parameter'
        It 'appends the assignment when FORCE is true'
            printf 'FOO=bar\n' > "${tmp_file}"
            When call _set_parameter "${tmp_file}" 'NEW' 'value' 'true'
            The status should be success
            The contents of file "${tmp_file}" should equal "FOO=bar
NEW='value'"
        End

        It 'fails when the parameter is missing and FORCE is false'
            printf 'FOO=bar\n' > "${tmp_file}"
            When call _set_parameter "${tmp_file}" 'NEW' 'value'
            The status should be failure
            The error should equal 'error: _set_parameter: "NEW" parameter not found'
            The contents of file "${tmp_file}" should equal 'FOO=bar'
        End

        It 'does not append a second assignment when the key exists'
            printf 'FOO=bar\n' > "${tmp_file}"
            _set_parameter "${tmp_file}" 'FOO' 'baz' 'true'
            When call _set_parameter "${tmp_file}" 'FOO' 'baz' 'true'
            The status should be success
            The contents of file "${tmp_file}" should equal "FOO='baz'"
        End
    End

    Context 'argument validation'
        It 'fails when no argument is given'
            When call _set_parameter
            The status should be failure
            The error should equal 'error: _set_parameter: some mandatory parameter is missing'
        End

        It 'fails when the value is missing'
            When call _set_parameter "${tmp_file}" 'KEY1'
            The status should be failure
            The error should equal 'error: _set_parameter: some mandatory parameter is missing'
        End

        It 'fails when too many arguments are given'
            When call _set_parameter "${tmp_file}" 'KEY' 'value' 'true' 'extra'
            The status should be failure
            The error should equal 'error: _set_parameter: too many arguments (5)'
        End

        It 'rejects a parameter name starting with a digit'
            printf 'FOO=bar\n' > "${tmp_file}"
            When call _set_parameter "${tmp_file}" '1INVALID' 'value'
            The status should be failure
            The error should equal 'error: _set_parameter: invalid parameter name "1INVALID"'
            The contents of file "${tmp_file}" should equal 'FOO=bar'
        End

        It 'rejects a parameter name containing a dash'
            printf 'FOO=bar\n' > "${tmp_file}"
            When call _set_parameter "${tmp_file}" 'IN-VALID' 'value'
            The status should be failure
            The error should equal 'error: _set_parameter: invalid parameter name "IN-VALID"'
        End

        It 'fails when the file does not exist'
            When call _set_parameter 'nonexistent.env' 'KEY' 'value'
            The status should be failure
            The error should equal 'error: _set_parameter: "nonexistent.env" file not found'
        End
    End
End
