# shellcheck shell=sh

Describe '_composer_install'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/symfony/_composer_install.sh"

    setup_composer_env() {
        record="$(mktemp)"
        _check_installed() { printf 'check:%s\n' "$1" >> "${record}"; }
        _pwd() { printf '%s' '/srv/project'; }
        composer() { printf '%s\n' "$*" >> "${record}"; }
    }

    teardown_composer_env() {
        rm -f "${record}"
    }

    Before 'setup_composer_env'
    After 'teardown_composer_env'

    It 'checks that composer is installed'
        When call _composer_install
        The status should be success
        The line 1 of contents of file "${record}" should equal 'check:composer'
        The output should include 'composer install'
    End

    It 'installs the dependencies in the project directory'
        When call _composer_install
        The status should be success
        The line 2 of contents of file "${record}" should equal 'install --no-interaction --prefer-dist --optimize-autoloader --working-dir=/srv/project'
        The output should include 'composer install'
    End
End
