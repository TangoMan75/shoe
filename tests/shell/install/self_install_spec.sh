# shellcheck shell=sh

Describe 'self_install'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/self_install.sh"

    # The installed path is read from $0, so each example runs the command in
    # a subprocess where the path can be chosen.
    setup_runner() {
        __path__='/opt/scripts/myscript.sh'
        __runner__=". '${SHELLSPEC_PROJECT_ROOT}/src/shell/install/self_install.sh'
_install() { printf 'install:%s:%s:%s\n' \"\$1\" \"\$2\" \"\$3\"; }
self_install"
    }

    Before 'setup_runner'
    After 'unset __path__ __runner__ ALIAS global'

    It 'installs the running script with its basename as alias'
        When run env ALIAS='' global='' sh -c "${__runner__}" "${__path__}"
        The status should be success
        The output should equal 'install:/opt/scripts/myscript.sh:myscript:false'
    End

    It 'uses the ALIAS variable when set'
        When run env ALIAS='my-alias' global='' \
            sh -c "${__runner__}" "${__path__}"
        The status should be success
        The output should equal 'install:/opt/scripts/myscript.sh:my-alias:false'
    End

    It 'uses the global variable when set'
        When run env ALIAS='' global='true' \
            sh -c "${__runner__}" "${__path__}"
        The status should be success
        The output should equal 'install:/opt/scripts/myscript.sh:myscript:true'
    End

    It 'returns the failure status of _install'
        __runner__=". '${SHELLSPEC_PROJECT_ROOT}/src/shell/install/self_install.sh'
_install() { return 1; }
self_install"

        When run sh -c "${__runner__}" "${__path__}"
        The status should be failure
    End
End
