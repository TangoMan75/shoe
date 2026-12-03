# shellcheck shell=sh

Describe '_sanitize'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_sanitize.sh"

    It 'escapes backticks'
        When call _sanitize 'echo `date`'
        The output should equal 'echo \`date\`'
        The status should be success
    End

    It 'escapes dollar signs'
        When call _sanitize 'echo $(date)'
        The output should equal 'echo \$(date)'
        The status should be success
    End

    It 'escapes double quotes'
        When call _sanitize 'say "hello"'
        The output should equal 'say \"hello\"'
        The status should be success
    End

    It 'escapes backslashes once'
        When call _sanitize 'C:\temp'
        The output should equal 'C:\\temp'
        The status should be success
    End

    It 'escapes every special character in a single pass'
        When call _sanitize 'a"b$c`d\e'
        The output should equal 'a\"b\$c\`d\\e'
        The status should be success
    End

    It 'leaves a plain string unchanged'
        When call _sanitize 'hello world'
        The output should equal 'hello world'
        The status should be success
    End

    It 'returns an empty string for an empty input'
        When call _sanitize ''
        The output should equal ''
        The status should be success
    End

    It 'replaces newlines with spaces'
        When call _sanitize "$(printf 'first\nsecond')"
        The output should equal 'first second'
        The status should be success
    End
End
