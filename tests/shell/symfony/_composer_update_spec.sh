# shellcheck shell=sh

Describe '_composer_update'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/symfony/_composer_update.sh"

    setup_composer_env() {
        record="$(mktemp)"
        _check_installed() { printf 'check:%s\n' "$1" >> "${record}"; }
        composer() { printf '%s\n' "$*" >> "${record}"; }
    }

    teardown_composer_env() {
        rm -f "${record}"
    }

    Before 'setup_composer_env'
    After 'teardown_composer_env'

    It 'checks that composer is installed'
        When call _composer_update
        The status should be success
        The line 1 of contents of file "${record}" should equal 'check:composer'
        The output should include 'composer update --with-dependencies'
    End

    It 'updates the dependencies with their dependencies'
        When call _composer_update
        The status should be success
        The line 2 of contents of file "${record}" should equal 'update --with-dependencies'
        The output should include 'composer update --with-dependencies'
    End
End
