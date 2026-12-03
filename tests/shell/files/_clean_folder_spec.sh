# shellcheck shell=sh

Describe '_clean_folder'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/files/_clean_folder.sh"

    # The info trace is not under test and would pollute stdout.
    _echo_info() { :; }

    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __work_dir__="$(temp_dir)"
        __junk__="${__work_dir__}/junk"
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
    }

    It 'removes junk folders'
        mkdir -p "${__junk__}/__MACOSX" "${__junk__}/__pycache__"

        When call _clean_folder "${__junk__}"
        The status should be success
        The directory "${__junk__}/__MACOSX" should not exist
        The directory "${__junk__}/__pycache__" should not exist
    End

    It 'removes junk files'
        mkdir -p "${__junk__}/nested"
        printf 'x' > "${__junk__}/Thumbs.db"
        printf 'x' > "${__junk__}/desktop.ini"
        printf 'x' > "${__junk__}/file.log"
        printf 'x' > "${__junk__}/.DS_Store"
        printf 'x' > "${__junk__}/nested/file_undo.sh"

        When call _clean_folder "${__junk__}"
        The status should be success
        The file "${__junk__}/Thumbs.db" should not exist
        The file "${__junk__}/desktop.ini" should not exist
        The file "${__junk__}/file.log" should not exist
        The file "${__junk__}/.DS_Store" should not exist
        The file "${__junk__}/nested/file_undo.sh" should not exist
    End

    It 'keeps regular files'
        mkdir -p "${__junk__}"
        printf 'keep' > "${__junk__}/keep.txt"
        printf 'keep' > "${__junk__}/nested.log.txt"

        When call _clean_folder "${__junk__}"
        The status should be success
        The file "${__junk__}/keep.txt" should exist
        The file "${__junk__}/nested.log.txt" should exist
    End

    It 'fails with a missing argument'
        When run _clean_folder
        The status should be failure
        The error should equal 'error: _clean_folder: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _clean_folder 'a' 'b'
        The status should be failure
        The error should equal 'error: _clean_folder: too many arguments (2)'
    End

    It 'fails with an invalid directory'
        printf 'x' > "${__work_dir__}/file.txt"

        When run _clean_folder "${__work_dir__}/file.txt"
        The status should be failure
        The error should equal "error: _clean_folder: \"${__work_dir__}/file.txt\" is not a valid directory"
    End
End
