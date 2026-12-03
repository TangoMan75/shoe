# shellcheck shell=sh

Describe '_move'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/files/_move.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"

    # The info trace is not under test and would pollute stdout.
    _echo_info() { :; }

    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __work_dir__="$(temp_dir)"
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
    }

    It 'moves a file and creates the destination folder'
        printf 'content' > "${__work_dir__}/file.txt"

        When call _move "${__work_dir__}/file.txt" "${__work_dir__}/nested/destination"
        The status should be success
        The file "${__work_dir__}/file.txt" should not exist
        The contents of file "${__work_dir__}/nested/destination/file.txt" should equal 'content'
    End

    It 'merges a folder into an existing destination and removes the source'
        mkdir -p "${__work_dir__}/source" "${__work_dir__}/destination"
        printf 'moved' > "${__work_dir__}/source/file.txt"
        printf 'kept' > "${__work_dir__}/destination/existing.txt"

        When call _move "${__work_dir__}/source" "${__work_dir__}/destination"
        The status should be success
        The directory "${__work_dir__}/source" should not exist
        The contents of file "${__work_dir__}/destination/file.txt" should equal 'moved'
        The contents of file "${__work_dir__}/destination/existing.txt" should equal 'kept'
    End

    It 'keeps dotfiles when merging folders'
        mkdir -p "${__work_dir__}/source" "${__work_dir__}/destination"
        printf 'hidden' > "${__work_dir__}/source/.hidden"

        When call _move "${__work_dir__}/source" "${__work_dir__}/destination"
        The status should be success
        The contents of file "${__work_dir__}/destination/.hidden" should equal 'hidden'
    End

    It 'moves a symbolic link without touching its target'
        # Git Bash on Windows copies the target of ln -s instead of linking.
        Skip if 'symbolic links are not available' is_windows
        printf 'target' > "${__work_dir__}/target.txt"
        ln -s "${__work_dir__}/target.txt" "${__work_dir__}/link"
        mkdir -p "${__work_dir__}/destination"

        When call _move "${__work_dir__}/link" "${__work_dir__}/destination"
        The status should be success
        The file "${__work_dir__}/link" should not exist
        The file "${__work_dir__}/destination/link" should be symlink
        The contents of file "${__work_dir__}/target.txt" should equal 'target'
    End

    It 'refuses to move a folder into itself'
        mkdir -p "${__work_dir__}/source"
        printf 'precious' > "${__work_dir__}/source/file.txt"

        When run _move "${__work_dir__}/source" "${__work_dir__}/source"
        The status should be failure
        The error should equal "error: _move: destination \"${__work_dir__}/source\" is inside source \"${__work_dir__}/source\""
        The contents of file "${__work_dir__}/source/file.txt" should equal 'precious'
    End

    It 'refuses to move a folder into one of its descendants'
        mkdir -p "${__work_dir__}/source"
        printf 'precious' > "${__work_dir__}/source/file.txt"

        When run _move "${__work_dir__}/source" "${__work_dir__}/source/nested"
        The status should be failure
        The error should equal "error: _move: destination \"${__work_dir__}/source/nested\" is inside source \"${__work_dir__}/source\""
        The contents of file "${__work_dir__}/source/file.txt" should equal 'precious'
    End

    Context 'with hyperlinks enabled'
        # Print the trace and replace the escape sequences with readable
        # markers, so assertions stay independent from terminal detection.
        Before '_LINK_START="<link>"; _LINK_END="</link>"'
        # The stub is a function definition, not an expansion: "$1" must stay
        # literal so the stub reads its own argument when the trace is printed.
        # shellcheck disable=SC2016
        Before '_echo_info() { printf "%b" "$1"; }'

        It 'makes the moved path and its destination clickable'
            printf 'content' > "${__work_dir__}/file.txt"
            mkdir -p "${__work_dir__}/destination"

            __source_url__="$(_file_url "${__work_dir__}/file.txt")"
            __destination_url__="$(_file_url "${__work_dir__}/destination")"

            __source__="<link>${__source_url__}</link>"
            __source__="${__source__}${__work_dir__}/file.txt<link></link>"
            __destination__="<link>${__destination_url__}</link>"
            __destination__="${__destination__}${__work_dir__}/destination"
            __destination__="${__destination__}<link></link>"

            When call _move "${__work_dir__}/file.txt" \
                "${__work_dir__}/destination"
            The status should be success
            The output should equal "mv \"${__source__}\" \"${__destination__}\""
        End

        Context 'with a dangling symbolic link'
            # Git Bash on Windows cannot link to a missing target, and a
            # Skip inside an example body only flags the example after it
            # has already run, so the skip belongs to the group.
            Skip if 'symbolic links are not available' is_windows

            It 'prints the link as plain text'
                ln -s "${__work_dir__}/missing" "${__work_dir__}/link"
                mkdir -p "${__work_dir__}/destination"

                When call _move "${__work_dir__}/link" \
                    "${__work_dir__}/destination"
                The status should be success
                The output should start with "mv \"${__work_dir__}/link\" \"<link>"
            End
        End
    End

    It 'fails with a missing argument'
        When run _move
        The status should be failure
        The error should equal 'error: _move: some mandatory parameter is missing'
    End

    It 'fails with a missing destination'
        When run _move "${__work_dir__}/file.txt"
        The status should be failure
        The error should equal 'error: _move: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _move 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _move: too many arguments (3)'
    End

    It 'fails with a nonexistent source'
        When run _move "${__work_dir__}/missing" "${__work_dir__}/destination"
        The status should be failure
        The error should equal "error: _move: \"${__work_dir__}/missing\" no such file or directory"
    End
End
