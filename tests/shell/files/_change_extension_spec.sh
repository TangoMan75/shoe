# shellcheck shell=sh

Describe '_change_extension'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/files/_change_extension.sh"

    # The info trace is not under test and would pollute stdout.
    _echo_info() { :; }

    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __work_dir__="$(temp_dir)"
        __file__="${__work_dir__}/file.txt"
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
    }

    Context 'when the file exists'
        It 'renames the file and keeps its content'
            printf 'content' > "${__file__}"

            When call _change_extension "${__file__}" 'md'
            The status should be success
            The file "${__file__}" should not exist
            The contents of file "${__work_dir__}/file.md" should equal 'content'
        End

        It 'accepts an extension with a leading dot'
            printf 'content' > "${__file__}"

            When call _change_extension "${__file__}" '.md'
            The status should be success
            The contents of file "${__work_dir__}/file.md" should equal 'content'
        End

        It 'does nothing when the extension is unchanged'
            printf 'content' > "${__file__}"

            When call _change_extension "${__file__}" 'txt'
            The status should be success
            The file "${__file__}" should exist
        End

        It 'keeps the leading dot of a hidden file'
            printf 'content' > "${__work_dir__}/.bashrc"

            When call _change_extension "${__work_dir__}/.bashrc" 'txt'
            The status should be success
            The file "${__work_dir__}/.bashrc.txt" should exist
        End

        It 'does not overwrite an existing destination file'
            printf 'content' > "${__file__}"
            printf 'existing' > "${__work_dir__}/file.md"

            When run _change_extension "${__file__}" 'md'
            The status should be failure
            The error should equal "error: _change_extension: \"${__work_dir__}/file.md\" already exists"
            The file "${__file__}" should exist
            The contents of file "${__work_dir__}/file.md" should equal 'existing'
        End
    End

    Context 'with invalid arguments'
        It 'fails with a missing argument'
            When run _change_extension "${__work_dir__}/file.txt"
            The status should be failure
            The error should equal 'error: _change_extension: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When run _change_extension 'a.txt' 'md' 'extra'
            The status should be failure
            The error should equal 'error: _change_extension: too many arguments (3)'
        End

        It 'fails with a nonexistent source file'
            When run _change_extension "${__work_dir__}/missing.txt" 'md'
            The status should be failure
            The error should equal "error: _change_extension: \"${__work_dir__}/missing.txt\" file not found"
        End
    End
End
