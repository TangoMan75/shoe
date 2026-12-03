# shellcheck shell=sh

Describe '_phpunit'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/symfony/_phpunit.sh"

    setup_project() {
        old_pwd="$(pwd)"
        work="$(temp_dir)"
        project="${work}/project"
        mkdir -p "${project}"
        cd "${project}" || return 1
    }

    teardown_project() {
        cd "${old_pwd}" || true
        rm -rf "${work}"
    }

    Before 'setup_project'
    After 'teardown_project'

    It 'returns the vendor phpunit binary when present'
        mkdir -p ./vendor/bin
        : > ./vendor/bin/phpunit

        When call _phpunit
        The output should equal './vendor/bin/phpunit'
        The status should be success
    End

    It 'returns simple-phpunit when present'
        mkdir -p ./vendor/bin
        : > ./vendor/bin/simple-phpunit

        When call _phpunit
        The output should equal './vendor/bin/simple-phpunit'
        The status should be success
    End

    It 'returns the phpunit bridge binary when present'
        mkdir -p ./vendor/symfony/phpunit-bridge/bin
        : > ./vendor/symfony/phpunit-bridge/bin/simple-phpunit

        When call _phpunit
        The output should equal './vendor/symfony/phpunit-bridge/bin/simple-phpunit'
        The status should be success
    End

    It 'returns the bin phpunit when present'
        mkdir -p ./bin
        : > ./bin/phpunit

        When call _phpunit
        The output should equal './bin/phpunit'
        The status should be success
    End

    It 'prefers vendor/bin/phpunit over the other binaries'
        mkdir -p ./vendor/bin ./bin
        : > ./vendor/bin/phpunit
        : > ./bin/phpunit

        When call _phpunit
        The output should equal './vendor/bin/phpunit'
        The status should be success
    End

    It 'fails when no binary is found'
        When call _phpunit
        The status should be failure
        The error should include "requires phpunit, try: 'composer install'"
    End
End
