# shellcheck shell=sh

Describe 'help'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/help/help.sh"

    # _help is covered by its own spec; this one checks the delegation only.
    # The command path comes from $0, so the delegation runs in a subprocess
    # where the path can be chosen.
    setup_runner() {
        __path__='/opt/scripts/example.sh'
        __runner__=". '${SHELLSPEC_PROJECT_ROOT}/src/shell/help/help.sh'
_help() { printf 'help:%s:%s\n' \"\$1\" \"\$2\"; }
help"
    }

    Before 'setup_runner'
    After 'unset __path__ __runner__'

    It 'delegates to _help with the running script'
        When run sh -c "${__runner__}" "${__path__}"
        The output should equal 'help:/opt/scripts/example.sh:'
        The status should be success
    End

    It 'forwards the requested command name'
        When run sh -c "${__runner__} serve" "${__path__}"
        The output should equal 'help:/opt/scripts/example.sh:serve'
    End

    It 'fails with too many arguments'
        When run help 'a' 'b'
        The output should equal ''
        The error should equal 'error: help: too many arguments (2)'
        The status should be failure
    End
End
