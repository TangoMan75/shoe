# shellcheck shell=sh

Describe '_file_link'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"

    # Replace the escape sequences with readable markers so assertions stay
    # independent from the terminal detection done in constants_echo_colors.
    Before '_LINK_START="<link>"; _LINK_END="</link>"'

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

    It 'links an existing file'
        When call _file_link "${__file_path__}"
        The status should be success
        The output should equal \
            "<link>file://${__hostname__}${__real_path__}</link>${__file_path__}<link></link>"
    End

    It 'links an existing folder'
        When call _file_link "${__folder_path__}"
        The status should be success
        The output should equal \
            "<link>file://${__hostname__}${__real_folder__}</link>${__folder_path__}<link></link>"
    End

    It 'resolves the path for the URL and keeps the text as typed'
        When call _file_link "${__work_dir__}/./example.sh"
        The status should be success
        The output should equal \
            "<link>file://${__hostname__}${__real_path__}</link>${__work_dir__}/./example.sh<link></link>"
    End

    It 'prints a path that does not exist as plain text'
        When call _file_link "${__work_dir__}/missing.sh"
        The status should be success
        The output should equal "${__work_dir__}/missing.sh"
        The error should be blank
    End

    Context 'with a dangling symbolic link'
        # Git Bash on Windows copies the target of ln -s instead of linking,
        # and a Skip inside an example body only flags the example after it
        # has already run, so the skip belongs to the group.
        Skip if 'symbolic links are not available' is_windows

        It 'prints the link as plain text'
            ln -s "${__work_dir__}/missing" "${__work_dir__}/link"

            When call _file_link "${__work_dir__}/link"
            The status should be success
            The output should equal "${__work_dir__}/link"
            The error should be blank
        End
    End

    Context 'when the URL cannot be built'
        Before '_file_url() { _echo_error "error: _file_url: could not resolve\n"; return 1; }'

        It 'prints the path as plain text and discards the error'
            When call _file_link "${__file_path__}"
            The status should be success
            The output should equal "${__file_path__}"
            The error should be blank
        End
    End

    Context 'when hyperlinks are disabled'
        Before '_LINK_START=""; _LINK_END=""'

        It 'prints the path only'
            When call _file_link "${__file_path__}"
            The status should be success
            The output should equal "${__file_path__}"
        End
    End

    It 'fails when the path is missing'
        When run _file_link
        The status should be failure
        The error should equal 'error: _file_link: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _file_link "${__file_path__}" 'extra'
        The status should be failure
        The error should equal 'error: _file_link: too many arguments (2)'
    End
End
