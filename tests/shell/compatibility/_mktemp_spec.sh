# shellcheck shell=sh

Describe '_mktemp'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_mktemp.sh"

    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __saved_tmpdir__="${TMPDIR-}"
        __work_dir__="$(temp_dir)"
        TMPDIR="${__work_dir__}"
        export TMPDIR
    }

    remove_work_dir() {
        if [ -z "${__saved_tmpdir__}" ]; then
            unset TMPDIR
        else
            TMPDIR="${__saved_tmpdir__}"
            export TMPDIR
        fi
        rm -rf "${__work_dir__}"
    }

    It 'creates a file in TMPDIR with the given prefix'
        When call _mktemp 'shoe'
        The status should be success
        The output should start with "${__work_dir__}/shoe."
    End

    It 'creates a file with the default prefix'
        When call _mktemp
        The status should be success
        The output should start with "${__work_dir__}/tmp."
    End

    It 'creates a file in the given directory'
        mkdir -p "${__work_dir__}/nested"

        When call _mktemp 'shoe' "${__work_dir__}/nested"
        The status should be success
        The output should start with "${__work_dir__}/nested/shoe."
    End

    It 'passes a complete template through'
        When call _mktemp "${__work_dir__}/custom.XXXXXX"
        The status should be success
        The output should start with "${__work_dir__}/custom."
    End

    It 'fails with too many arguments'
        When run _mktemp 'shoe' "${__work_dir__}" 'extra'
        The status should be failure
        The error should equal 'error: _mktemp: too many arguments (3)'
    End

    It 'fails with an invalid directory'
        When run _mktemp 'shoe' "${__work_dir__}/missing"
        The status should be failure
        The error should equal 'error: _mktemp: could not create temporary file'
    End
End
