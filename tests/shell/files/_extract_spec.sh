# shellcheck shell=sh

Describe '_extract'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/files/_extract.sh"

    # The info trace and the installation check are not under test.
    _echo_info() { :; }
    _check_installed() { return 0; }

    # GNU tar prints the extraction trace on stdout, BSD tar on stderr:
    # merge them so "The output" assertions do not depend on the platform.
    tar() { command tar "$@" 2>&1; }

    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __work_dir__="$(temp_dir)"
        __destination__="${__work_dir__}/destination"
        mkdir -p "${__destination__}"
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
    }

    It 'extracts a tar.gz archive'
        mkdir -p "${__work_dir__}/source"
        printf 'content' > "${__work_dir__}/source/file.txt"
        tar -czf "${__work_dir__}/archive.tar.gz" -C "${__work_dir__}/source" file.txt

        When call _extract "${__work_dir__}/archive.tar.gz" "${__destination__}"
        The status should be success
        The output should include 'file.txt'
        The contents of file "${__destination__}/file.txt" should equal 'content'
    End

    It 'extracts a zip archive'
        printf 'archive' > "${__work_dir__}/archive.zip"
        unzip() {
            printf '%s\n' "$*" > "${__work_dir__}/unzip_args"
            printf 'content' > "$3/file.txt"
        }

        When call _extract "${__work_dir__}/archive.zip" "${__destination__}"
        The status should be success
        The contents of file "${__destination__}/file.txt" should equal 'content'
        The contents of file "${__work_dir__}/unzip_args" should equal \
            "${__work_dir__}/archive.zip -d ${__destination__}"
    End

    It 'extracts into the archive parent folder by default'
        mkdir -p "${__work_dir__}/source"
        printf 'content' > "${__work_dir__}/source/file.txt"
        tar -czf "${__work_dir__}/archive.tar.gz" -C "${__work_dir__}/source" file.txt

        When call _extract "${__work_dir__}/archive.tar.gz"
        The status should be success
        The output should include 'file.txt'
        The contents of file "${__work_dir__}/file.txt" should equal 'content'
    End

    It 'fails with an unsupported archive format'
        printf 'archive' > "${__work_dir__}/archive.rar"

        When run _extract "${__work_dir__}/archive.rar" "${__destination__}"
        The status should be failure
        The error should equal 'error: Unsupported archive format "rar".'
    End

    It 'fails with a missing argument'
        When run _extract
        The status should be failure
        The error should equal 'error: _extract: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _extract 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _extract: too many arguments (3)'
    End

    It 'fails with a nonexistent file'
        When run _extract "${__work_dir__}/missing.tar.gz"
        The status should be failure
        The error should equal "error: _extract: \"${__work_dir__}/missing.tar.gz\" file not found"
    End

    It 'fails with a nonexistent destination folder'
        printf 'archive' > "${__work_dir__}/archive.tar.gz"

        When run _extract "${__work_dir__}/archive.tar.gz" "${__work_dir__}/missing"
        The status should be failure
        The error should equal "error: _extract: \"${__work_dir__}/missing\" folder not found"
    End
End
