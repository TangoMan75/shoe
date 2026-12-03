# shellcheck shell=sh

Describe '_get_file_extension'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/files/_get_file_extension.sh"

    It 'returns the last extension'
        When call _get_file_extension 'archive.tar.gz'
        The output should equal '.gz'
        The status should be success
    End

    It 'returns a simple extension'
        When call _get_file_extension 'file.txt'
        The output should equal '.txt'
        The status should be success
    End

    It 'returns the whole name of a dotfile'
        When call _get_file_extension '.bashrc'
        The output should equal '.bashrc'
        The status should be success
    End

    It 'ignores the extension of a parent folder'
        When call _get_file_extension '/tmp/archive.tar.gz/folder'
        The output should equal ''
        The status should be failure
    End

    It 'fails for a file without an extension'
        When call _get_file_extension 'file'
        The output should equal ''
        The status should be failure
    End

    It 'fails with a missing argument'
        When run _get_file_extension
        The status should be failure
        The error should equal 'error: _get_file_extension: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _get_file_extension 'a.txt' 'b.txt'
        The status should be failure
        The error should equal 'error: _get_file_extension: too many arguments (2)'
    End
End
