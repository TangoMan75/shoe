# shellcheck shell=sh

Describe '_lint_with_pylint'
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
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/python/_lint_with_pylint.sh"

    setup_lint_env() {
        record="$(mktemp)"
        _check_installed() { printf 'check:%s\n' "$1" >> "${record}"; }
        find() { printf './example.py\n'; }
        # The source orders the file list with "sort -t '\0' -n", which
        # BusyBox sort rejects: stub it so the assertions only depend on
        # the file list produced by the find stub.
        sort() { cat; }
        # The record is written with a "%s" format: printf implementations
        # that follow uutils coreutils read a leading "--" in an argument
        # as an option, and "pylint --version" would print the version
        # banner of printf itself.
        pylint() { printf '%s\n' "pylint:$*" >> "${record}"; }
    }

    teardown_lint_env() {
        rm -f "${record}"
    }

    Before 'setup_lint_env'
    After 'teardown_lint_env'

    It 'prints the pylint version then lints the files found'
        When call _lint_with_pylint
        The status should be success
        The contents of file "${record}" should equal "check:pylint
pylint:--version
pylint:--max-line-length 255 ./example.py"
        The output should include 'pylint --version'
    End

    It 'lints every Python file found'
        find() { printf './a.py\n./b.py\n'; }

        When call _lint_with_pylint
        The status should be success
        The line 3 of contents of file "${record}" should equal 'pylint:--max-line-length 255 ./a.py'
        The line 4 of contents of file "${record}" should equal 'pylint:--max-line-length 255 ./b.py'
        The output should include 'pylint --max-line-length'
    End

    It 'prints the help'
        When call _lint_with_pylint '-h'
        The status should be success
        The output should include '_lint_with_pylint'
        The output should include 'usage:'
    End

    It 'rejects an invalid option'
        When call _lint_with_pylint '-x'
        The status should be failure
        The output should include 'error: invalid option'
    End

    It 'rejects positional arguments'
        When call _lint_with_pylint 'file.py'
        The status should be failure
        The output should include 'error: too many arguments (1)'
    End
End
