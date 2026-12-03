# shellcheck shell=sh

Describe '_generate_doc'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_alert_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_alert_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_function_shoedoc.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_script_shoedoc.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_description.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_tag.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_title.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_constants.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_flags.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_functions_names.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_get_options.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_print_synopsis.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/documentation/_generate_doc.sh"

    setup_doc_workspace() {
        doc_dir="$(temp_dir)"
        doc_fixture="${doc_dir}/documentation_test.sh"
        doc_output="${doc_dir}/output.md"
        cp "$(fixture_path documentation_test.sh)" "${doc_fixture}"
        touch "${doc_dir}/not_a_script.txt"
        cat > "${doc_dir}/private_test.sh" <<'END_OF_FIXTURE'
#!/bin/sh

## TangoMan Private Fixture
##
## A script used to check the private sections.
##
## @author  "Fixture"
## @version 1.0.0

## Public constant
PUBLIC_CONSTANT=public

## Private constant
_PRIVATE_CONSTANT=private

## Private option
_private_option=value

## Public entry point
##
## @namespace tests/private
## @requires printf
public_entry() {
    printf 'public\n'
}

## Private entry point
##
## @namespace tests/private
_private_entry() {
    printf 'private\n'
}
END_OF_FIXTURE
    }

    teardown_doc_workspace() {
        rm -rf "${doc_dir}"
    }

    Before 'setup_doc_workspace'
    After 'teardown_doc_workspace'

    Context 'with default arguments'
        Before '_generate_doc "${doc_fixture}" "${doc_dir}" "output.md" \
            >/dev/null 2>&1'

        It 'creates the requested markdown file'
            The file "${doc_output}" should be exist
        End

        It 'writes the script title and its underline'
            When call cat "${doc_output}"
            The output should include 'TangoMan Documentation Fixture'
            The output should include '==='
        End

        It 'writes the metadata block'
            When call cat "${doc_output}"
            The output should include '## ℹ️ Infos'
            The output should include \
                '- author:  "Matthias Morin" <mat@tangoman.io>'
            The output should include '- version: 0.1.0'
            The output should include \
                '- link:    https://github.com/TangoMan75/shoe'
        End

        It 'writes the description block'
            When call cat "${doc_output}"
            The output should include '## 📑 Description'
            The output should include \
                'Example script for testing documentation generation.'
        End

        It 'writes the usage line built from the script variables'
            When call cat "${doc_output}"
            The output should include '## 🔥 Usage'
            The output should include \
                '`sh documentation_test.sh [command] (--public_option value) (--public_flag)`'
        End

        It 'writes the public constants'
            When call cat "${doc_output}"
            The output should include '## 🧱 Constants'
            The output should include '**PUBLIC_CONSTANT**'
            The output should include '> Public constant'
            The output should include '  - Value: _value_'
        End

        It 'writes the public flags'
            When call cat "${doc_output}"
            The output should include '## 🚩 Flags'
            The output should include '**`--public_flag`**'
        End

        It 'writes the public options with their constraint and default'
            When call cat "${doc_output}"
            The output should include '## ⚙️ Options'
            The output should include '**`--public_option`**'
            The output should include '  - 🧩 Constraint: `/^[a-z]+$/`'
            The output should include '  - 🚩 Default: _value_'
        End

        It 'writes the public command with its namespace and synopsis'
            When call cat "${doc_output}"
            The output should include '## 🤖 Commands'
            The output should include '### ⚡ TESTS/FIXTURES'
            The output should include '#### ⌨️ 1. `public_command` (public)'
            The output should include '> `public_command [WHO]`'
        End

        It 'omits private commands'
            When call cat "${doc_output}"
            The output should not include '_private_command'
        End

        It 'reports its progress on stdout'
            When call _generate_doc "${doc_fixture}" "${doc_dir}" "output.md"
            The status should be success
            The output should include 'Generating output.md'
            The output should include 'public_command'
            The output should include \
                "Documentation generated : \"${doc_output}\""
        End
    End

    Context 'with GET_PRIVATE enabled'
        Before '_generate_doc "${doc_fixture}" "${doc_dir}" "output.md" \
            "true" >/dev/null 2>&1'

        It 'documents private commands as well'
            When call cat "${doc_output}"
            The output should include '`_private_command` (private)'
        End
    End

    Context 'with a script that has private sections'
        Context 'when private sections are requested'
            Before '_generate_doc "${doc_dir}/private_test.sh" "${doc_dir}" \
                "private.md" "true" >/dev/null 2>&1'

            It 'documents the private constant'
                When call cat "${doc_dir}/private.md"
                The output should include '**_PRIVATE_CONSTANT (private)**'
                The output should include '> Private constant'
            End

            It 'documents the private option as a global variable'
                When call cat "${doc_dir}/private.md"
                The output should include '## ⚙️ Global Variables'
                The output should include '**`_private_option` (private)**'
                The output should include '  - 🚩 Default: _value_'
            End

            It 'documents the private command'
                When call cat "${doc_dir}/private.md"
                The output should include '`_private_entry` (private)'
            End
        End

        Context 'by default'
            Before '_generate_doc "${doc_dir}/private_test.sh" "${doc_dir}" \
                "public.md" >/dev/null 2>&1'

            It 'omits the private constant'
                When call cat "${doc_dir}/public.md"
                The output should include '**PUBLIC_CONSTANT**'
                The output should not include '_PRIVATE_CONSTANT'
            End

            It 'omits the private option'
                When call cat "${doc_dir}/public.md"
                The output should not include '## ⚙️ Global Variables'
                The output should not include '_private_option'
            End

            It 'omits the private command'
                When call cat "${doc_dir}/public.md"
                The output should include '`public_entry` (public)'
                The output should not include '_private_entry'
            End
        End
    End

    Context 'when the output file name is omitted'
        It 'defaults to the script basename with the .md extension'
            When call _generate_doc "${doc_fixture}" "${doc_dir}"
            The status should be success
            The output should include \
                "Documentation generated : \"${doc_dir}/documentation_test.md\""
            The file "${doc_dir}/documentation_test.md" should be exist
        End
    End

    Describe 'validation'
        It 'fails when the script path is missing'
            When call _generate_doc
            The status should be failure
            The error should equal \
                'error: _generate_doc: some mandatory parameter is missing'
        End

        It 'fails when there are too many arguments'
            When call _generate_doc 'a' 'b' 'c' 'd' 'e'
            The status should be failure
            The error should equal 'error: _generate_doc: too many arguments (5)'
        End

        It 'fails when the script does not exist'
            When call _generate_doc 'nonexistent.sh'
            The status should be failure
            The error should equal \
                'error: _generate_doc: "nonexistent.sh" file not found'
        End

        It 'fails when the destination folder does not exist'
            When call _generate_doc "${doc_fixture}" 'nonexistent'
            The status should be failure
            The error should equal \
                'error: _generate_doc: "nonexistent" folder not found'
        End

        It 'fails when the input file is not a shell script'
            When call _generate_doc "${doc_dir}/not_a_script.txt" "${doc_dir}"
            The status should be failure
            The error should equal \
                'error: _generate_doc: file should be type ".sh"'
        End
    End
End
