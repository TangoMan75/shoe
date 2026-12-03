# shellcheck shell=sh

# Call _load_env and report whether the allexport flag is still set.
_load_env_report_flag() {
    _load_env "$1"
    case "$-" in
        *a*) printf 'allexport' ;;
        *) printf 'no-allexport' ;;
    esac
}

# Enable allexport first, then load the file and report the resulting flag.
_load_env_with_allexport() {
    set -a
    _load_env "$1"
    case "$-" in
        *a*) printf 'allexport' ;;
        *) printf 'no-allexport' ;;
    esac
}

# Load the file and read a variable from a child process.
_load_env_then_child() {
    _load_env "$1" || return 1
    sh -c 'printf "%s" "$KEY1"'
}

Describe '_load_env'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/env/_load_env.sh"

    Before 'tmp_dir="$(temp_dir)"'
    After 'rm -rf "${tmp_dir}"'

    It 'loads variables from a dotenv file'
        When call _load_env "$(fixture_path parameters.env)"
        The status should be success
        The output should equal ''
        The variable KEY1 should equal 'value1'
        The variable KEY2 should equal 'value2'
    End

    It 'loads quoted values'
        When call _load_env "$(fixture_path parameters.env)"
        The variable QUOTED_KEY should equal 'quoted_value'
    End

    It 'exports the loaded variables to child processes'
        When call _load_env_then_child "$(fixture_path parameters.env)"
        The output should equal 'value1'
    End

    It 'overrides variables that were already set'
        KEY1='previous'
        When call _load_env "$(fixture_path parameters.env)"
        The variable KEY1 should equal 'value1'
    End

    It 'leaves allexport disabled when it was disabled'
        When call _load_env_report_flag "$(fixture_path parameters.env)"
        The output should equal 'no-allexport'
    End

    It 'keeps allexport enabled when it was already enabled'
        When call _load_env_with_allexport "$(fixture_path parameters.env)"
        The output should equal 'allexport'
    End

    It 'fails when a command in the file fails'
        printf 'KEY=value\nfalse\n' > "${tmp_dir}/broken.env"
        When call _load_env "${tmp_dir}/broken.env"
        The status should be failure
        The error should equal ''
    End

    It 'fails without a file path'
        When call _load_env
        The status should be failure
        The error should equal 'error: _load_env: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _load_env a b
        The status should be failure
        The error should equal 'error: _load_env: too many arguments (2)'
    End

    It 'fails when the file does not exist'
        When call _load_env "${tmp_dir}/missing.env"
        The status should be failure
        The error should equal "error: _load_env: \"${tmp_dir}/missing.env\" file not found"
    End
End
