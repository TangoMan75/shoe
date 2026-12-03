# shellcheck shell=sh

Describe '_npm_lint'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/npm/_npm_lint.sh"

    setup_npm_env() {
        record="$(mktemp)"
        _check_installed() { printf 'check:%s\n' "$1" >> "${record}"; }
        npm() { printf 'npm:%s\n' "$*" >> "${record}"; }
    }

    teardown_npm_env() {
        rm -f "${record}"
    }

    Before 'setup_npm_env'
    After 'teardown_npm_env'

    It 'checks that npm is installed'
        When call _npm_lint
        The status should be success
        The line 1 of contents of file "${record}" should equal 'check:npm'
        The output should include 'npm run lint'
    End

    It 'runs the lint script'
        When call _npm_lint
        The status should be success
        The line 2 of contents of file "${record}" should equal 'npm:run lint'
        The output should include 'npm run lint'
    End

    It 'returns the npm failure status'
        npm() { return 1; }

        When call _npm_lint
        The status should be failure
        The output should include 'npm run lint'
    End
End
