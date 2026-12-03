# shellcheck shell=sh

Describe '_file_url'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"

    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __work_dir__="$(temp_dir)" || return 1
        __file_path__="${__work_dir__}/example.sh"
        __folder_path__="${__work_dir__}/nested"
        printf '#!/bin/sh\n' > "${__file_path__}"
        mkdir "${__folder_path__}"
        __real_path__="$(realpath "${__file_path__}")"
        __real_folder__="$(realpath "${__folder_path__}")"
        __hostname__="$(uname -n)"
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
    }

    It 'builds a file URL for the resolved path'
        When call _file_url "${__file_path__}"
        The output should equal "file://${__hostname__}${__real_path__}"
        The status should be success
    End

    It 'resolves the path before building the URL'
        When call _file_url "${__work_dir__}/./example.sh"
        The output should equal "file://${__hostname__}${__real_path__}"
    End

    It 'accepts a folder'
        When call _file_url "${__folder_path__}"
        The output should equal "file://${__hostname__}${__real_folder__}"
    End

    It 'appends a line number as a fragment'
        When call _file_url "${__file_path__}" 42
        The output should equal "file://${__hostname__}${__real_path__}#L42"
        The status should be success
    End

    It 'fails when the path does not exist'
        When run _file_url "${__work_dir__}/missing.sh"
        The status should be failure
        The error should equal "error: _file_url: \"${__work_dir__}/missing.sh\" not found"
    End

    It 'rejects a line number that is not a number'
        When run _file_url "${__file_path__}" 'abc'
        The status should be failure
        The error should equal 'error: _file_url: invalid line number: "abc"'
    End

    It 'rejects a zero line number'
        When run _file_url "${__file_path__}" 0
        The status should be failure
        The error should equal 'error: _file_url: invalid line number: "0"'
    End

    It 'fails with a missing argument'
        When run _file_url
        The status should be failure
        The error should equal 'error: _file_url: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _file_url "${__file_path__}" 42 'extra'
        The status should be failure
        The error should equal 'error: _file_url: too many arguments (3)'
    End
End
