# shellcheck shell=sh

Describe '_escape_printf'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_escape_printf.sh"

    It 'doubles backslashes so printf prints them verbatim'
        When call _escape_printf 'a\nb'
        The output should equal 'a\\nb'
    End

    It 'removes terminal escape sequences'
        When call _escape_printf "$(printf 'a\033[31mb')"
        The output should equal 'a[31mb'
    End

    It 'removes newlines so input cannot forge output lines'
        When call _escape_printf "$(printf 'first\nsecond')"
        The output should equal 'firstsecond'
    End

    It 'keeps ordinary text unchanged'
        When call _escape_printf 'hello world'
        The output should equal 'hello world'
    End

    It 'accepts an empty string'
        When call _escape_printf ''
        The output should equal ''
        The status should be success
    End
End
