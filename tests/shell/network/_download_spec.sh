# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_download'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/network/_download.sh"

    _is_installed() { [ "$1" = "${__downloader__:-curl}" ]; }

    curl() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        printf '%s' "${__content__-downloaded}" > "$4"
    }

    wget() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        printf '%s' "${__content__-downloaded}" > "$4"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __downloader__ __content__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'downloads the file with curl'
        __file__="${__tmp__}/file.txt"

        When call _download 'https://example.com/file.txt' "${__file__}"
        The status should be success
        The line 1 of output should equal "curl -sSLf \"https://example.com/file.txt\" -o \"${__file__}\""
        The line 1 of contents of file "${__cmd_log__}" should equal \
            "-sSLf https://example.com/file.txt -o ${__file__}"
        The contents of file "${__file__}" should equal 'downloaded'
    End

    It 'creates the destination folder'
        __file__="${__tmp__}/nested/folder/file.txt"

        When call _download 'https://example.com/file.txt' "${__file__}"
        The status should be success
        The line 1 of output should equal "mkdir -p \"${__tmp__}/nested/folder\""
        The contents of file "${__file__}" should equal 'downloaded'
    End

    It 'falls back to wget'
        __downloader__='wget'
        __file__="${__tmp__}/file.txt"

        When call _download 'https://example.com/file.txt' "${__file__}"
        The status should be success
        The line 1 of output should equal "wget -q \"https://example.com/file.txt\" -O \"${__file__}\""
        The contents of file "${__file__}" should equal 'downloaded'
    End

    It 'fails when no downloader is available'
        _is_installed() { return 1; }
        __file__="${__tmp__}/file.txt"

        When call _download 'https://example.com/file.txt' "${__file__}"
        The status should be failure
        The error should equal 'error: Neither curl nor wget is available for downloading files.'
    End

    It 'fails when the downloaded file is empty'
        __content__=''
        __file__="${__tmp__}/file.txt"

        When call _download 'https://example.com/file.txt' "${__file__}"
        The status should be failure
        The line 1 of output should include 'curl -sSLf'
        The error should equal 'error: Downloaded file is invalid or not found.'
    End

    It 'fails when the download is an html error page'
        __content__='<!DOCTYPE html><html></html>'
        __file__="${__tmp__}/file.txt"

        When call _download 'https://example.com/file.txt' "${__file__}"
        The status should be failure
        The line 1 of output should include 'curl -sSLf'
        The error should equal 'error: Downloaded file is invalid or not found.'
    End

    It 'fails with a missing parameter'
        When call _download
        The status should be failure
        The error should equal 'error: _download: some mandatory parameter is missing'
    End

    It 'fails with a missing destination'
        When call _download 'https://example.com/file.txt'
        The status should be failure
        The error should equal 'error: _download: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _download 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _download: too many arguments (3)'
    End
End
