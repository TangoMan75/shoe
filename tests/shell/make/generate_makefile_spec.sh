# shellcheck shell=sh

Describe 'generate_makefile'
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
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/make/generate_makefile.sh"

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
            'colors/_echo_success.sh' \
            'shoedoc/_get_script_shoedoc.sh' \
            'shoedoc/_get_shoedoc_description.sh' \
            'shoedoc/_get_shoedoc_tag.sh' \
            'shoedoc/_get_shoedoc_title.sh' \
            'make/_generate_makefile.sh' \
            'make/generate_makefile.sh'
        while [ $# -gt 0 ]; do
            __sources__="${__sources__}. '${SHELLSPEC_PROJECT_ROOT}/src/shell/$1'; "
            shift
        done
    }

    teardown_wrapper_workspace() {
        rm -rf "${__wrapper_dir__}"
        unset __sources__ __fixture_script__
    }

    generate_makefile_document() {
        sh -c "${__sources__} generate_makefile" "${__fixture_script__}" \
            >/dev/null 2>&1
    }

    Before 'setup_wrapper_workspace'
    Before 'generate_makefile_document'
    After 'teardown_wrapper_workspace'

    Context 'when run from a shoe script'
        It 'creates the Makefile next to the script'
            The file "${__wrapper_dir__}/documentation_test.makefile" \
                should be exist
        End

        It 'generates the Makefile for the running script'
            When call cat "${__wrapper_dir__}/documentation_test.makefile"
            The output should include '## TangoMan Documentation Fixture'
        End

        It 'reports the generated file on stdout'
            When run sh -c "${__sources__} generate_makefile" \
                "${__fixture_script__}"
            The status should be success
            The output should include 'Makefile generated :'
            The output should include \
                "${__wrapper_dir__}/documentation_test.makefile"
        End
    End

    Context 'when the generator is replaced'
        Before '_generate_makefile() { printf "%s" "$1"; }'

        It 'passes the running script path to the generator'
            # $0 is the shell running the spec: generate_makefile passes its own.
            When call generate_makefile
            The status should be success
            The output should equal "$0"
        End
    End
End
