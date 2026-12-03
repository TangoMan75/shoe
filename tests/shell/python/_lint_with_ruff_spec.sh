# shellcheck shell=sh

Describe '_lint_with_ruff'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/python/_lint_with_ruff.sh"

    setup_lint_env() {
        record="$(mktemp)"
        _check_installed() { printf 'check:%s\n' "$1" >> "${record}"; }
        find() { printf './example.py\n'; }
        # The source orders the file list with "sort -t '\0' -n", which
        # BusyBox sort rejects: stub it so the assertions only depend on
        # the file list produced by the find stub.
        sort() { cat; }
        ruff() { printf 'ruff:%s\n' "$*" >> "${record}"; }
    }

    teardown_lint_env() {
        rm -f "${record}"
    }

    Before 'setup_lint_env'
    After 'teardown_lint_env'

    It 'checks the Python files found'
        When call _lint_with_ruff
        The status should be success
        The contents of file "${record}" should equal "check:ruff
ruff:check ./example.py"
        The output should include 'ruff check'
    End

    It 'fixes the files with the short flag'
        When call _lint_with_ruff '-f'
        The status should be success
        The contents of file "${record}" should equal "check:ruff
ruff:check --fix ./example.py"
        The output should include 'ruff check --fix'
    End

    It 'fixes the files with the long flag'
        When call _lint_with_ruff '--fix'
        The status should be success
        The contents of file "${record}" should equal "check:ruff
ruff:check --fix ./example.py"
        The output should include 'ruff check --fix'
    End

    It 'checks every Python file found'
        find() { printf './a.py\n./b.py\n'; }

        When call _lint_with_ruff
        The status should be success
        The line 2 of contents of file "${record}" should equal 'ruff:check ./a.py'
        The line 3 of contents of file "${record}" should equal 'ruff:check ./b.py'
        The output should include 'ruff check'
    End

    It 'prints the help'
        When call _lint_with_ruff '-h'
        The status should be success
        The output should include '_lint_with_ruff'
        The output should include 'usage:'
    End

    It 'rejects an invalid option'
        When call _lint_with_ruff '-x'
        The status should be failure
        The output should include 'error: invalid option'
    End

    It 'rejects positional arguments'
        When call _lint_with_ruff 'file.py'
        The status should be failure
        The output should include 'error: too many arguments (1)'
    End
End
