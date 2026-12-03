# shellcheck shell=sh

Describe '_get_size'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/files/_get_size.sh"

    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __work_dir__="$(temp_dir)"
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
    }

    It 'prints the size of a file'
        printf 'content' > "${__work_dir__}/file.txt"

        When call _get_size "${__work_dir__}/file.txt"
        The status should be success
        The output should include "${__work_dir__}/file.txt"
    End

    It 'prints the size of a folder'
        mkdir -p "${__work_dir__}/folder"
        printf 'content' > "${__work_dir__}/folder/file.txt"

        When call _get_size "${__work_dir__}/folder"
        The status should be success
        The output should include "${__work_dir__}/folder"
    End

    It 'fails with an invalid path'
        When run _get_size "${__work_dir__}/missing"
        The status should be failure
        The error should equal "error: _get_size: \"${__work_dir__}/missing\" is invalid"
    End

    It 'fails with a missing argument'
        When run _get_size
        The status should be failure
        The error should equal 'error: _get_size: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _get_size 'a' 'b'
        The status should be failure
        The error should equal 'error: _get_size: too many arguments (2)'
    End
End
