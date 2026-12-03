# shellcheck shell=sh

Describe '_default'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/hooks/_default.sh"

    # The help dependency is stubbed: this spec only checks the invocation.
    Before 'help() { printf "help:%s\n" "$1"; }'

    It 'calls help with an empty command'
        When call _default
        The status should be success
        The output should equal 'help:'
    End
End
