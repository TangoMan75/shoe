# shellcheck shell=sh

Describe '_db_query'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/symfony/_db_query.sh"

    setup_console_env() {
        record="$(mktemp)"
        _console() { printf 'console'; }
        console() { printf '%s\n' "$*" >> "${record}"; }
    }

    teardown_console_env() {
        rm -f "${record}"
    }

    Before 'setup_console_env'
    After 'teardown_console_env'

    It 'executes the given SQL query'
        When call _db_query 'SELECT 1'
        The status should be success
        The contents of file "${record}" should equal 'doctrine:query:sql SELECT 1'
        The output should include 'doctrine:query:sql'
    End

    It 'returns the console failure status'
        console() { return 1; }

        When call _db_query 'SELECT 1'
        The status should be failure
        The output should include 'doctrine:query:sql'
    End

    It 'fails without an argument'
        When call _db_query
        The status should be failure
        The error should include '_db_query: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _db_query 'SELECT 1' 'SELECT 2'
        The status should be failure
        The error should include '_db_query: too many arguments (2)'
    End
End
