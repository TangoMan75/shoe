# shellcheck shell=sh

Describe 'self_uninstall'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/self_uninstall.sh"

    # The uninstalled path is read from $0, so each example runs the command in
    # a subprocess where the path can be chosen.
    setup_runner() {
        __path__='/opt/scripts/myscript.sh'
        __runner__=". '${SHELLSPEC_PROJECT_ROOT}/src/shell/install/self_uninstall.sh'
_uninstall() { printf 'uninstall:%s:%s\n' \"\$1\" \"\$2\"; }
self_uninstall"
    }

    Before 'setup_runner'
    After 'unset __path__ __runner__ ALIAS'

    It 'uninstalls the running script with its basename as alias'
        When run env ALIAS='' sh -c "${__runner__}" "${__path__}"
        The status should be success
        The output should equal 'uninstall:/opt/scripts/myscript.sh:myscript'
    End

    It 'uses the ALIAS variable when set'
        When run env ALIAS='my-alias' sh -c "${__runner__}" "${__path__}"
        The status should be success
        The output should equal 'uninstall:/opt/scripts/myscript.sh:my-alias'
    End

    It 'returns the failure status of _uninstall'
        __runner__=". '${SHELLSPEC_PROJECT_ROOT}/src/shell/install/self_uninstall.sh'
_uninstall() { return 1; }
self_uninstall"

        When run sh -c "${__runner__}" "${__path__}"
        The status should be failure
    End
End
