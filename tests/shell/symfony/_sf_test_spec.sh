# shellcheck shell=sh

Describe '_sf_test'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/symfony/_sf_test.sh"

    setup_test_env() {
        record="$(mktemp)"
        work="$(temp_dir)"
        _phpunit() { printf './vendor/bin/phpunit'; }
        php() { printf 'php:%s\n' "$*" >> "${record}"; }
    }

    teardown_test_env() {
        rm -f "${record}"
        rm -rf "${work}"
    }

    Before 'setup_test_env'
    After 'teardown_test_env'

    It 'runs the whole test suite without a file'
        When call _sf_test
        The status should be success
        The contents of file "${record}" should equal 'php:-d memory-limit=-1 ./vendor/bin/phpunit --stop-on-failure'
        The output should include '--stop-on-failure'
    End

    It 'runs a single test file with testdox'
        test_file="${work}/Test.php"
        : > "${test_file}"
        test_real="$(realpath "${test_file}")"

        When call _sf_test "${test_file}"
        The status should be success
        The contents of file "${record}" should equal "php:-d memory-limit=-1 ./vendor/bin/phpunit --stop-on-failure --testdox ${test_real}"
        The output should include '--testdox'
    End

    It 'fails when the test file does not exist'
        When call _sf_test 'nonexistent.php'
        The status should be failure
        The error should include '_sf_tests: "nonexistent.php" file not found'
    End

    It 'fails with too many arguments'
        When call _sf_test 'a' 'b'
        The status should be failure
        The error should include '_sf_tests: too many arguments (2)'
    End
End
