# shellcheck shell=sh

Describe '_get_constraint'
    _DANGER=''
    _DEFAULT=''
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_constraint.sh"

    Context 'inline constraint after the description'
        It 'returns the regular expression declared on the comment line'
            When call _get_constraint "$(fixture_path 'reflexion_test.sh')" 'public_option'
            The output should equal '/^[a-z]+$/'
            The status should be success
        End

        It 'returns a regular expression containing a character class'
            When call _get_constraint "$(fixture_path 'reflexion_test.sh')" 'another_option'
            The output should equal '/[0-9]+/'
            The status should be success
        End

        It 'keeps a regular expression containing spaces'
            When call _get_constraint "$(fixture_path 'reflexion_test.sh')" 'spaced_option'
            The output should equal '/^[a-z ]+$/'
            The status should be success
        End

        It 'keeps a regular expression containing a space and a hyphen'
            When call _get_constraint "$(fixture_path 'help_test.sh')" 'who'
            The output should equal '/^[a-zA-Z -]+$/'
            The status should be success
        End
    End

    Context 'classic @-tag annotations'
        It 'reads the @constraint tag of an extended block'
            When call _get_constraint "$(fixture_path 'extended_annotations.sh')" 'default_name'
            The output should equal '/^[a-zA-Z-]+$/'
            The status should be success
        End

        It 'reads a constraint declared by a @variable tag'
            When call _get_constraint "$(fixture_path 'extended_annotations.sh')" 'legacy_name'
            The output should equal '/^[a-z]+$/'
            The status should be success
        End

        It 'reads a constraint with a quantifier'
            When call _get_constraint "$(fixture_path 'help_test.sh')" 'count'
            The output should equal '/^[1-9][0-9]?$/'
            The status should be success
        End
    End

    Context 'variables without a constraint'
        It 'returns nothing for a constant without a constraint'
            When call _get_constraint "$(fixture_path 'reflexion_test.sh')" 'PUBLIC_CONSTANT'
            The output should equal ''
            The status should be success
        End

        It 'ignores a regular expression written in the block title'
            When call _get_constraint "$(fixture_path 'constraint_title.sh')" 'titled'
            The output should equal ''
            The status should be success
        End

        It 'returns nothing for a plain description'
            When call _get_constraint "$(fixture_path 'extended_annotations.sh')" 'plain_name'
            The output should equal ''
            The status should be success
        End

        It 'returns nothing for an @type tag only'
            When call _get_constraint "$(fixture_path 'help_test.sh')" 'ALIAS'
            The output should equal ''
            The status should be success
        End

        It 'does not read a path from a default value'
            When call _get_constraint "$(fixture_path 'extended_annotations.sh')" 'PREFIX'
            The output should equal ''
            The status should be success
        End

        It 'does not leak the constraint of a named entry'
            When call _get_constraint "$(fixture_path 'function_parameters.sh')" 'count'
            The output should equal ''
            The status should be success
        End

        It 'returns nothing for an unknown variable'
            When call _get_constraint "$(fixture_path 'reflexion_test.sh')" 'nonexistent'
            The output should equal ''
            The status should be success
        End
    End

    Context 'script level annotation forms'
        Before 'tmp_file="$(mktemp)"'
        After 'rm -f "${tmp_file}"'

        It 'reads a constraint declared by a @constant tag'
            printf '%s\n' \
                '## Store file' \
                '##' \
                '## @constant {str} <STORE> /^[a-z]+$/ Store file.' \
                'STORE=store' > "${tmp_file}"
            When call _get_constraint "${tmp_file}" 'STORE'
            The output should equal '/^[a-z]+$/'
            The status should be success
        End

        It 'reads a constraint declared by an @option tag'
            printf '%s\n' \
                '## Output format' \
                '##' \
                '## @option {str} <OUT> /^[0-9]+$/ Output format.' \
                'OUT=1' > "${tmp_file}"
            When call _get_constraint "${tmp_file}" 'OUT'
            The output should equal '/^[0-9]+$/'
            The status should be success
        End

        It 'does not apply a @constraint tag to a later assignment'
            printf '%s\n' \
                '## @constraint /^[a-z]+$/' \
                'FIRST=1' \
                'SECOND=2' > "${tmp_file}"
            When call _get_constraint "${tmp_file}" 'SECOND'
            The output should equal ''
            The status should be success
        End
    End

    Context 'argument validation'
        It 'fails when both arguments are missing'
            When call _get_constraint
            The status should be failure
            The error should equal 'error: _get_constraint: some mandatory parameter is missing'
        End

        It 'fails when the variable name is missing'
            When call _get_constraint "$(fixture_path 'reflexion_test.sh')"
            The status should be failure
            The error should equal 'error: _get_constraint: some mandatory parameter is missing'
        End

        It 'fails when too many arguments are given'
            When call _get_constraint "$(fixture_path 'reflexion_test.sh')" 'public_option' 'extra'
            The status should be failure
            The error should equal 'error: _get_constraint: too many arguments (3)'
        End

        It 'fails when the file does not exist'
            When call _get_constraint 'nonexistent.sh' 'public_option'
            The status should be failure
            The error should equal 'error: _get_constraint: "nonexistent.sh" file not found'
        End
    End
End
