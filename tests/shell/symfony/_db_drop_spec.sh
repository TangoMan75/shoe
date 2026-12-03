# shellcheck shell=sh

Describe '_db_drop'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/symfony/_db_drop.sh"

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

    It 'drops the database for the given environment'
        When call _db_drop 'test'
        The status should be success
        The contents of file "${record}" should equal 'doctrine:database:drop --force --env test'
        The output should include 'doctrine:database:drop --force --env "test"'
    End

    It 'does not fail when the console fails'
        console() { return 1; }

        When call _db_drop 'dev'
        The status should be success
        The output should include 'doctrine:database:drop'
    End

    It 'fails without an argument'
        When call _db_drop
        The status should be failure
        The error should include '_db_drop: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _db_drop 'dev' 'prod'
        The status should be failure
        The error should include '_db_drop: too many arguments (2)'
    End
End
