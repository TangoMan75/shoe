# shellcheck shell=sh

Describe 'generate_doc'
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
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/documentation/generate_doc.sh"

    # The documented path is read from $0, so the real generator runs in a
    # subprocess where the path can be chosen.
    setup_wrapper_workspace() {
        __wrapper_dir__="$(temp_dir)"
        __fixture_script__="${__wrapper_dir__}/documentation_test.sh"
        cp "$(fixture_path documentation_test.sh)" "${__fixture_script__}"

        __sources__=''
        set -- \
            'colors/constants_echo_colors.sh' \
            'colors/constants_alert_colors.sh' \
            'colors/_alert_primary.sh' \
            'colors/_echo_error.sh' \
            'colors/_echo_info.sh' \
            'colors/_echo_success.sh' \
            'shoedoc/_get_function_shoedoc.sh' \
            'shoedoc/_get_script_shoedoc.sh' \
            'shoedoc/_get_shoedoc_description.sh' \
            'shoedoc/_get_shoedoc_tag.sh' \
            'shoedoc/_get_shoedoc_title.sh' \
            'reflexion/_get_constants.sh' \
            'reflexion/_get_flags.sh' \
            'reflexion/_get_functions_names.sh' \
            'reflexion/_get_options.sh' \
            'reflexion/_print_synopsis.sh' \
            'documentation/_generate_doc.sh' \
            'documentation/generate_doc.sh'
        while [ $# -gt 0 ]; do
            __sources__="${__sources__}. '${SHELLSPEC_PROJECT_ROOT}/src/shell/$1'; "
            shift
        done
    }

    teardown_wrapper_workspace() {
        rm -rf "${__wrapper_dir__}"
        unset __sources__ __fixture_script__
    }

    generate_documentation() {
        sh -c "${__sources__} generate_doc" "${__fixture_script__}" \
            >/dev/null 2>&1
    }

    Before 'setup_wrapper_workspace'
    Before 'generate_documentation'
    After 'teardown_wrapper_workspace'

    Context 'when run from a shoe script'
        It 'creates the documentation file next to the script'
            The file "${__wrapper_dir__}/documentation_test.md" should be exist
        End

        It 'documents the running script'
            When call cat "${__wrapper_dir__}/documentation_test.md"
            The output should include 'TangoMan Documentation Fixture'
        End

        It 'reports the generated file on stdout'
            When run sh -c "${__sources__} generate_doc" \
                "${__fixture_script__}"
            The status should be success
            The output should include 'Documentation generated :'
            The output should include \
                "${__wrapper_dir__}/documentation_test.md"
        End
    End

    Context 'when the generator is replaced'
        Before '_generate_doc() { printf "%s" "$1"; }'

        It 'passes the running script path to the generator'
            # $0 is the shell running the spec: generate_doc passes its own.
            When call generate_doc
            The status should be success
            The output should equal "$0"
        End
    End
End
