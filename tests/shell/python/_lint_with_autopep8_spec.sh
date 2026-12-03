# shellcheck shell=sh

Describe '_lint_with_autopep8'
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
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/python/_lint_with_autopep8.sh"

    setup_lint_env() {
        record="$(mktemp)"
        _check_installed() { printf 'check:%s\n' "$1" >> "${record}"; }
        find() { printf './example.py\n'; }
        # The source orders the file list with "sort -t '\0' -n", which
        # BusyBox sort rejects: stub it so the assertions only depend on
        # the file list produced by the find stub.
        sort() { cat; }
        autopep8() { printf 'autopep8:%s\n' "$*" >> "${record}"; }
    }

    teardown_lint_env() {
        rm -f "${record}"
    }

    Before 'setup_lint_env'
    After 'teardown_lint_env'

    It 'formats the Python files found'
        When call _lint_with_autopep8
        The status should be success
        The contents of file "${record}" should equal "check:autopep8
autopep8:--in-place --aggressive --max-line-length 255 ./example.py"
        The output should include 'autopep8 --in-place --aggressive'
    End

    It 'formats every Python file found'
        find() { printf './a.py\n./b.py\n'; }

        When call _lint_with_autopep8
        The status should be success
        The line 2 of contents of file "${record}" should equal 'autopep8:--in-place --aggressive --max-line-length 255 ./a.py'
        The line 3 of contents of file "${record}" should equal 'autopep8:--in-place --aggressive --max-line-length 255 ./b.py'
        The output should include 'autopep8 --in-place'
    End

    It 'accepts the end of options marker'
        When call _lint_with_autopep8 '--'
        The status should be success
        The contents of file "${record}" should include 'autopep8:--in-place'
        The output should include 'autopep8 --in-place'
    End

    It 'prints the help'
        When call _lint_with_autopep8 '-h'
        The status should be success
        The output should include '_lint_with_autopep8'
        The output should include 'usage:'
    End

    It 'rejects an invalid option'
        When call _lint_with_autopep8 '-x'
        The status should be failure
        The output should include 'error: invalid option'
    End

    It 'rejects positional arguments'
        When call _lint_with_autopep8 'file.py'
        The status should be failure
        The output should include 'error: too many arguments (1)'
    End
End
