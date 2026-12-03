# shellcheck shell=sh

Describe '_collapse_blank_lines'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_sed_i.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_collapse_blank_lines.sh"

    # The info trace is not under test and would pollute stdout.
    _echo_info() { :; }

    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __work_dir__="$(temp_dir)"
        __file__="${__work_dir__}/collapse.txt"
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
    }

    It 'collapses consecutive blank lines'
        printf 'a\n\n\nb\n' > "${__file__}"

        When call _collapse_blank_lines "${__file__}"
        The status should be success
        The contents of file "${__file__}" should equal "$(printf 'a\n\nb')"
    End

    It 'leaves a single blank line unchanged'
        printf 'a\n\nb\n' > "${__file__}"

        When call _collapse_blank_lines "${__file__}"
        The status should be success
        The contents of file "${__file__}" should equal "$(printf 'a\n\nb')"
    End

    It 'leaves a file without blank lines unchanged'
        printf 'a\nb\n' > "${__file__}"

        When call _collapse_blank_lines "${__file__}"
        The status should be success
        The contents of file "${__file__}" should equal "$(printf 'a\nb')"
    End

    It 'fails with a missing argument'
        When run _collapse_blank_lines
        The status should be failure
        The error should equal 'error: _collapse_blank_lines: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _collapse_blank_lines 'a' 'b'
        The status should be failure
        The error should equal 'error: _collapse_blank_lines: too many arguments (2)'
    End

    It 'fails with a nonexistent file'
        When run _collapse_blank_lines "${__work_dir__}/missing.txt"
        The status should be failure
        The error should equal "error: _collapse_blank_lines: \"${__work_dir__}/missing.txt\" file not found"
    End
End
