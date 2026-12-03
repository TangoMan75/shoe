# shellcheck shell=sh

Describe 'self_update'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/self_update.sh"

    # The updated path is read from $0, so each example runs the command in
    # a subprocess where the path can be chosen. The tag lookup is recorded
    # in a file: _get_shoedoc_tag returns the @update link on stdout.
    setup_runner() {
        __work_dir__="$(temp_dir)"
        __record__="${__work_dir__}/record"
        __path__='/opt/scripts/myscript.sh'
        __runner__=". '${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh'
. '${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh'
. '${SHELLSPEC_PROJECT_ROOT}/src/shell/install/self_update.sh'
_get_script_shoedoc() { printf 'annotations'; }
_get_shoedoc_tag() { printf 'tag:%s\n' \"\$2\" >> '${__record__}'; printf '%s' 'https://example.com/myscript.sh'; }
_update() { printf 'update:%s:%s:%s:%s\n' \"\$1\" \"\$2\" \"\$3\" \"\$4\"; }
self_update"
    }

    teardown_runner() {
        rm -rf "${__work_dir__}"
        unset __path__ __runner__ __record__ ALIAS global
    }

    Before 'setup_runner'
    After 'teardown_runner'

    It 'updates the running script from its @update tag'
        When run env ALIAS='' global='' sh -c "${__runner__}" "${__path__}"
        The status should be success
        The contents of file "${__record__}" should equal 'tag:update'
        The output should equal \
            'update:/opt/scripts/myscript.sh:https://example.com/myscript.sh:myscript:false'
    End

    It 'uses the ALIAS and global variables when set'
        When run env ALIAS='my-alias' global='true' \
            sh -c "${__runner__}" "${__path__}"
        The status should be success
        The output should equal \
            'update:/opt/scripts/myscript.sh:https://example.com/myscript.sh:my-alias:true'
    End

    It 'fails when the script has no @update tag'
        __runner__=". '${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh'
. '${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh'
. '${SHELLSPEC_PROJECT_ROOT}/src/shell/install/self_update.sh'
_get_script_shoedoc() { printf 'annotations'; }
_get_shoedoc_tag() { printf ''; }
self_update"

        When run sh -c "${__runner__}" "${__path__}"
        The status should be failure
        The output should include 'cannot update: "@update" missing'
    End

    It 'returns the failure status of _update'
        __runner__=". '${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh'
. '${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh'
. '${SHELLSPEC_PROJECT_ROOT}/src/shell/install/self_update.sh'
_get_script_shoedoc() { printf 'annotations'; }
_get_shoedoc_tag() { printf '%s' 'https://example.com/myscript.sh'; }
_update() { return 1; }
self_update"

        When run sh -c "${__runner__}" "${__path__}"
        The status should be failure
    End
End
