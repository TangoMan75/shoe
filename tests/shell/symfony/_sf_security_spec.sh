# shellcheck shell=sh

Describe '_sf_security'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/symfony/_sf_security.sh"

    setup_security_env() {
        record="$(mktemp)"
        _is_installed() { return 1; }
        symfony() { printf 'symfony:%s\n' "$*" >> "${record}"; }
        composer() { printf 'composer:%s\n' "$*" >> "${record}"; }
    }

    teardown_security_env() {
        rm -f "${record}"
    }

    Before 'setup_security_env'
    After 'teardown_security_env'

    Context 'when symfony is installed'
        Before '_is_installed() { [ "$1" = "symfony" ]; }'

        It 'checks the security with the symfony CLI'
            When call _sf_security
            The status should be success
            The contents of file "${record}" should equal 'symfony:security:check'
            The output should include 'symfony security:check'
        End
    End

    Context 'when only composer is installed'
        Before '_is_installed() { [ "$1" = "composer" ]; }'

        It 'falls back to composer audit'
            When call _sf_security
            The status should be success
            The contents of file "${record}" should equal 'composer:audit'
            The output should include 'composer audit'
        End
    End

    It 'fails when neither tool is installed'
        When call _sf_security
        The status should be failure
        The error should include 'requires symfony or composer'
    End
End
