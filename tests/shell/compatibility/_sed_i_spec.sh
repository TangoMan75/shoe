# shellcheck shell=sh

Describe '_sed_i'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_sed_i.sh"

    Before 'create_work_file'
    After 'remove_work_file'

    create_work_file() {
        __work_dir__="$(temp_dir)"
        __file__="${__work_dir__}/file.txt"
        printf 'alpha\nbeta\n' > "${__file__}"
    }

    remove_work_file() {
        rm -rf "${__work_dir__}"
    }

    It 'edits the file in place'
        When call _sed_i 's/alpha/gamma/' "${__file__}"
        The status should be success
        The contents of file "${__file__}" should equal "$(printf 'gamma\nbeta')"
    End

    It 'uses the GNU syntax on Linux'
        uname() { printf 'Linux'; }
        sed() {
            printf '<%s>' "$@"
        }

        When call _sed_i 's/alpha/gamma/' "${__file__}"
        The status should be success
        The output should equal "<-i><-e><s/alpha/gamma/><${__file__}>"
    End

    It 'uses the GNU syntax on Darwin with GNU sed'
        uname() { printf 'Darwin'; }
        sed() {
            if [ "$1" = '--version' ]; then
                printf 'sed (GNU sed) 4.9'

                return 0
            fi
            printf '<%s>' "$@"
        }

        When call _sed_i 's/alpha/gamma/' "${__file__}"
        The status should be success
        The output should equal "<-i><-e><s/alpha/gamma/><${__file__}>"
    End

    It 'uses the BSD empty suffix on Darwin with BSD sed'
        uname() { printf 'Darwin'; }
        sed() {
            if [ "$1" = '--version' ]; then

                return 1
            fi
            printf '<%s>' "$@"
        }

        When call _sed_i 's/alpha/gamma/' "${__file__}"
        The status should be success
        The output should equal "<-i><><-e><s/alpha/gamma/><${__file__}>"
    End

    It 'fails with a missing argument'
        When run _sed_i
        The status should be failure
        The error should equal 'error: _sed_i: some mandatory parameter is missing'
    End

    It 'fails with a missing file argument'
        When run _sed_i 's/a/b/'
        The status should be failure
        The error should equal 'error: _sed_i: some mandatory parameter is missing'
    End

    It 'fails with a nonexistent file'
        When run _sed_i 's/a/b/' "${__work_dir__}/missing"
        The status should be failure
        The error should equal "error: _sed_i: \"${__work_dir__}/missing\" file not found"
    End

    It 'fails with too many arguments'
        When run _sed_i 's/a/b/' 'file' 'extra'
        The status should be failure
        The error should equal 'error: _sed_i: too many arguments (3)'
    End
End
