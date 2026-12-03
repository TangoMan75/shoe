# shellcheck shell=sh

Describe '_sf_serve'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/symfony/_sf_serve.sh"

    setup_serve_env() {
        record="$(mktemp)"
        _check_installed() { printf 'check:%s\n' "$1" >> "${record}"; }
        symfony() { printf 'symfony:%s\n' "$*" >> "${record}"; }
    }

    teardown_serve_env() {
        rm -f "${record}"
    }

    Before 'setup_serve_env'
    After 'teardown_serve_env'

    It 'checks that symfony is installed'
        When call _sf_serve
        The status should be success
        The line 1 of contents of file "${record}" should equal 'check:symfony'
        The output should include 'symfony local:server:start'
    End

    It 'starts the local web server without TLS'
        When call _sf_serve
        The status should be success
        The line 2 of contents of file "${record}" should equal 'symfony:local:server:start --no-tls'
        The output should include 'symfony local:server:start --no-tls'
    End
End
