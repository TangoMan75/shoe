# shellcheck shell=sh

Describe '_sf_lint'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/symfony/_sf_lint.sh"

    setup_lint_env() {
        old_pwd="$(pwd)"
        work="$(temp_dir)"
        project="${work}/project"
        mkdir -p "${project}/src" "${project}/tests"
        : > "${project}/compose.yaml"
        : > "${project}/compose.ci.yaml"
        cd "${project}" || return 1
        record="${work}/record"
        _check_installed() { printf 'check:%s\n' "$1" >> "${record}"; }
        _console() { printf 'console'; }
        composer() { printf 'composer:%s\n' "$*" >> "${record}"; }
        console() { printf 'console:%s\n' "$*" >> "${record}"; }
        php() { printf 'php:%s\n' "$*" >> "${record}"; }
        find() { :; }
    }

    teardown_lint_env() {
        cd "${old_pwd}" || true
        rm -rf "${work}"
    }

    Before 'setup_lint_env'
    After 'teardown_lint_env'

    It 'checks php and composer, then runs every linter'
        When call _sf_lint
        The status should be success
        The contents of file "${record}" should equal "check:php
check:composer
composer:validate
console:lint:container
console:lint:twig ./templates --show-deprecations
console:lint:yaml ./compose.yaml ./compose.ci.yaml"
        The output should include 'composer validate'
    End

    It 'checks the syntax of every PHP file found'
        find() { printf './src/Foo.php\n./tests/FooTest.php\n'; }

        When call _sf_lint
        The status should be success
        The contents of file "${record}" should include 'php:-l -d memory-limit=-1 -d display_errors=0 ./src/Foo.php'
        The contents of file "${record}" should include 'php:-l -d memory-limit=-1 -d display_errors=0 ./tests/FooTest.php'
        The output should include 'php -l'
    End
End
