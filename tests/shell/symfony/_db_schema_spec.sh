# shellcheck shell=sh

Describe '_db_schema'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/symfony/_db_schema.sh"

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

    It 'dumps the SQL then creates the schema'
        When call _db_schema 'dev'
        The status should be success
        The line 1 of contents of file "${record}" should equal 'doctrine:schema:create --dump-sql --env dev'
        The line 2 of contents of file "${record}" should equal 'doctrine:schema:create --env dev'
        The output should include 'doctrine:schema:create --dump-sql'
    End

    It 'does not fail when the second command fails'
        console() { printf '%s\n' "$*" >> "${record}"; return 1; }

        When call _db_schema 'dev'
        The status should be success
        The output should include 'doctrine:schema:create'
    End

    It 'fails without an argument'
        When call _db_schema
        The status should be failure
        The error should include '_db_create: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _db_schema 'dev' 'prod'
        The status should be failure
        The error should include '_db_create: too many arguments (2)'
    End
End
