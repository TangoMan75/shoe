# shellcheck shell=sh

Describe '_generate_makefile'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_alert_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_alert_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_script_shoedoc.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_description.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_tag.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_title.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/make/_generate_makefile.sh"

    setup_make_workspace() {
        make_dir="$(temp_dir)"
        make_fixture="${make_dir}/documentation_test.sh"
        make_output="${make_dir}/output.makefile"
        cp "$(fixture_path documentation_test.sh)" "${make_fixture}"
        touch "${make_dir}/not_a_script.txt"
    }

    teardown_make_workspace() {
        rm -rf "${make_dir}"
    }

    Before 'setup_make_workspace'
    After 'teardown_make_workspace'

    Context 'with the fixture copied next to the Makefile'
        Before '_generate_makefile "${make_fixture}" "${make_dir}" \
            "output.makefile" >/dev/null 2>&1'

        It 'creates the requested Makefile'
            The file "${make_output}" should be exist
        End

        It 'writes the script title and metadata'
            When call cat "${make_output}"
            The output should include '## TangoMan Documentation Fixture'
            The output should include \
                '## Example script for testing documentation generation.'
            The output should include '## @version 0.1.0'
            The output should include \
                '## @author  "Matthias Morin" <mat@tangoman.io>'
            The output should include '## @license MIT'
            The output should include \
                '## @link    https://github.com/TangoMan75/shoe'
        End

        It 'declares the public targets as phony'
            When call cat "${make_output}"
            The output should include '.PHONY: help public_command'
        End

        It 'writes the colour and helper definitions'
            When call cat "${make_output}"
            The output should include '_PRIMARY   ='
            The output should include '_ALERT_PRIMARY   ='
            The output should include 'define _echo_primary'
            The output should include 'define _alert_primary'
        End

        It 'writes the help target'
            When call cat "${make_output}"
            The output should include 'help:'
            The output should include 'make [command]'
            The output should include 'Description:'
        End

        It 'writes a rule that calls the command through the script'
            When call cat "${make_output}"
            The output should include '## Public command'
            The output should include 'public_command:'
            The output should include \
                'sh documentation_test.sh public_command'
        End

        It 'does not write rules for private commands'
            When call cat "${make_output}"
            The output should not include '_private_command'
        End

        It 'reports the generated file on stdout'
            When call _generate_makefile "${make_fixture}" "${make_dir}" \
                "output.makefile"
            The status should be success
            The output should include 'Generating output.makefile'
            The output should include \
                "Makefile generated : \"${make_output}\""
        End
    End

    Context 'when the script is outside the destination folder'
        Before '_generate_makefile "$(fixture_path documentation_test.sh)" \
            "${make_dir}" "outside.makefile" >/dev/null 2>&1'

        It 'references the script by its absolute path'
            When call cat "${make_dir}/outside.makefile"
            The output should include \
                "sh $(fixture_path documentation_test.sh) public_command"
        End
    End

    Context 'when the output file name is omitted'
        It 'defaults to the script basename with the .makefile extension'
            When call _generate_makefile "${make_fixture}" "${make_dir}"
            The status should be success
            The output should include "Makefile generated : \
\"${make_dir}/documentation_test.makefile\""
            The file "${make_dir}/documentation_test.makefile" should be exist
        End
    End

    Describe 'validation'
        It 'fails when the script path is missing'
            When call _generate_makefile
            The status should be failure
            The error should equal \
                'error: _generate_makefile: some mandatory parameter is missing'
        End

        It 'fails when there are too many arguments'
            When call _generate_makefile 'a' 'b' 'c' 'd'
            The status should be failure
            The error should equal \
                'error: _generate_makefile: too many arguments (4)'
        End

        It 'fails when the script does not exist'
            When call _generate_makefile 'nonexistent.sh'
            The status should be failure
            The error should equal \
                'error: _generate_makefile: "nonexistent.sh" file not found'
        End

        It 'fails when the destination folder does not exist'
            When call _generate_makefile "${make_fixture}" 'nonexistent'
            The status should be failure
            The error should equal \
                'error: _generate_makefile: "nonexistent" folder not found'
        End

        It 'fails when the input file is not a shell script'
            When call _generate_makefile "${make_dir}/not_a_script.txt" \
                "${make_dir}"
            The status should be failure
            The error should equal \
                'error: _generate_makefile: file should be type ".sh"'
        End
    End
End
