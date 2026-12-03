# shellcheck shell=sh

Describe '_sf_cache'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/symfony/_sf_cache.sh"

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

    It 'clears then warms up the cache'
        When call _sf_cache 'prod'
        The status should be success
        The line 1 of contents of file "${record}" should equal 'cache:clear --env prod'
        The line 2 of contents of file "${record}" should equal 'cache:warmup --env prod'
        The output should include 'cache:clear --env "prod"'
    End

    It 'returns the console failure status'
        console() { return 1; }

        When call _sf_cache 'dev'
        The status should be failure
        The output should include 'cache:clear'
    End

    It 'fails without an argument'
        When call _sf_cache
        The status should be failure
        The error should include '_sf_cache: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _sf_cache 'dev' 'prod'
        The status should be failure
        The error should include '_sf_cache: too many arguments (2)'
    End
End
