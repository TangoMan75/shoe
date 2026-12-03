# shellcheck shell=sh

Describe '_compress'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/files/_compress.sh"

    # The info trace is not under test and would pollute stdout.
    _echo_info() { :; }

    # GNU tar prints the archive trace on stdout, BSD tar on stderr: merge
    # them so "The output" assertions do not depend on the platform.
    tar() { command tar "$@" 2>&1; }

    Before 'create_work_dir'
    After 'restore_work_dir'

    create_work_dir() {
        __saved_path__="${PATH}"
        setup_stubs
        __work_dir__="$(temp_dir)"
        __destination__="${__work_dir__}/archives"
        mkdir -p "${__destination__}"
        printf 'content' > "${__work_dir__}/file.txt"
    }

    restore_work_dir() {
        set_path "${__saved_path__}"
        export PATH
        teardown_stubs
        rm -rf "${__work_dir__}"
    }

    It 'creates one archive for the file with 7z'
        stub 7z ': > "$2"'

        When call _compress "${__work_dir__}/file.txt" "${__destination__}"
        The status should be success
        The file "${__destination__}/file.txt.7z" should exist
    End

    It 'creates one archive per direct subfolder with the recursive flag'
        stub 7z ': > "$2"'
        mkdir -p "${__work_dir__}/source/one" "${__work_dir__}/source/two"
        printf 'a' > "${__work_dir__}/source/one/a.txt"
        printf 'b' > "${__work_dir__}/source/two/b.txt"

        When call _compress -r "${__work_dir__}/source" "${__destination__}"
        The status should be success
        The file "${__destination__}/one.7z" should exist
        The file "${__destination__}/two.7z" should exist
    End

    It 'falls back to tar.gz when 7z is not available'
        mkdir -p "${__work_dir__}/bin"
        # Only these commands stay reachable, so 7z is not found and the
        # tar.gz branch runs. "[" , echo and test are not used by _compress:
        # they keep the shell and ShellSpec working once PATH is reduced to
        # this directory, because yash resolves all three through PATH.
        for __command__ in '[' basename cat dirname echo find grep gzip printf \
            realpath sed sort tar test; do
            expose_command "${__command__}" "${__work_dir__}/bin" || continue
        done
        set_path "${__work_dir__}/bin"

        When run _compress "${__work_dir__}/file.txt" "${__destination__}"
        set_path "${__saved_path__}"
        The status should be success
        The output should include 'file.txt'
        The file "${__destination__}/file.txt.tar.gz" should exist
    End

    It 'prints the help'
        When call _compress -h
        The status should be success
        The output should include 'Compress a file or folder into an archive'
    End

    It 'fails with an invalid option'
        When run _compress -x
        The status should be failure
        The output should equal 'error: invalid option "x"'
    End

    It 'fails with a missing argument'
        When run _compress
        The status should be failure
        The error should equal 'error: _compress: some mandatory parameter is missing'
        The output should include '_compress [source] [destination]'
    End

    It 'fails with too many arguments'
        When run _compress 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _compress: too many arguments (3)'
        The output should include '_compress [source] [destination]'
    End

    It 'fails with an invalid source'
        When run _compress "${__work_dir__}/missing.txt" "${__destination__}"
        The status should be failure
        The error should equal "error: _compress: \"${__work_dir__}/missing.txt\" is invalid"
    End

    It 'fails with an invalid destination'
        When run _compress "${__work_dir__}/file.txt" "${__work_dir__}/missing"
        The status should be failure
        The error should equal "error: _compress: \"${__work_dir__}/missing\" is not a valid directory"
    End
End
