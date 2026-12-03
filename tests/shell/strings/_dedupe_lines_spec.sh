# shellcheck shell=sh

Describe '_dedupe_lines'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_sed_i.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_dedupe_lines.sh"

    # The info trace is not under test and would pollute stderr.
    _echo_info() { :; }

    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __work_dir__="$(temp_dir)"
        __source__="${__work_dir__}/source.txt"
        __target__="${__work_dir__}/target.txt"
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
    }

    It 'removes every matching line from the target file'
        printf 'remove-me\nfoo\n' > "${__source__}"
        printf 'keep\nremove-me\nfoo\nbar\n' > "${__target__}"

        When call _dedupe_lines "${__source__}" "${__target__}"
        The status should be success
        The contents of file "${__target__}" should equal "$(printf 'keep\nbar')"
    End

    It 'leaves the target file unchanged when nothing matches'
        printf 'absent\n' > "${__source__}"
        printf 'keep\nbar\n' > "${__target__}"

        When call _dedupe_lines "${__source__}" "${__target__}"
        The status should be success
        The contents of file "${__target__}" should equal "$(printf 'keep\nbar')"
    End

    It 'treats source lines as literal text'
        printf 'a.b\n' > "${__source__}"
        printf 'axb\na.b\n' > "${__target__}"

        When call _dedupe_lines "${__source__}" "${__target__}"
        The status should be success
        The contents of file "${__target__}" should equal 'axb'
    End

    It 'fails with a missing argument'
        When run _dedupe_lines
        The status should be failure
        The error should equal 'error: _dedupe_lines: some mandatory parameter is missing'
    End

    It 'fails with a missing target'
        printf 'a\n' > "${__source__}"

        When run _dedupe_lines "${__source__}"
        The status should be failure
        The error should equal 'error: _dedupe_lines: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _dedupe_lines 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _dedupe_lines: too many arguments (3)'
    End

    It 'fails with a nonexistent source file'
        printf 'a\n' > "${__target__}"

        When run _dedupe_lines "${__work_dir__}/missing.txt" "${__target__}"
        The status should be failure
        The error should equal "error: _dedupe_lines: \"${__work_dir__}/missing.txt\" file not found"
    End

    It 'fails with a nonexistent target file'
        printf 'a\n' > "${__source__}"

        When run _dedupe_lines "${__source__}" "${__work_dir__}/missing.txt"
        The status should be failure
        The error should equal "error: _dedupe_lines: \"${__work_dir__}/missing.txt\" file not found"
    End
End
