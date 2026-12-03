# shellcheck shell=sh

Describe '_remove_completion_autoload'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_sed_i.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/_remove_completion_autoload.sh"

    setup_work_dir() {
        work="$(temp_dir)"
        config="${work}/bashrc"
        : > "${config}"
    }

    teardown_work_dir() {
        rm -rf "${work}"
    }

    Before 'setup_work_dir'
    After 'teardown_work_dir'

    Context 'with an autoload block'
        It 'removes the whole block'
            printf 'before\n###> my-alias\nsource /path/to/completion.sh\n###< my-alias\nafter\n' > "${config}"

            When call _remove_completion_autoload "${config}" 'my-alias'
            The status should be success
            The contents of file "${config}" should equal "before
after"
            The output should include '###>'
        End

        It 'collapses the blank lines left behind'
            printf 'before\n\n\n###> my-alias\nsource /path/to/completion.sh\n###< my-alias\nafter\n' > "${config}"

            When call _remove_completion_autoload "${config}" 'my-alias'
            The status should be success
            The output should include '_sed_i'
            The line 1 of contents of file "${config}" should equal 'before'
            The line 2 of contents of file "${config}" should equal ''
            The line 3 of contents of file "${config}" should equal 'after'
        End

        It 'keeps unrelated content untouched'
            printf 'export FOO=bar\n###> other\nsource /other/completion.sh\n###< other\n' > "${config}"

            When call _remove_completion_autoload "${config}" 'my-alias'
            The status should be success
            The output should include '_sed_i'
            The contents of file "${config}" should include 'export FOO=bar'
            The contents of file "${config}" should include '/other/completion.sh'
        End

        It 'treats the alias as literal text'
            printf '###> my.alias\nsource /dot.sh\n###< my.alias\n###> myXalias\nsource /other.sh\n###< myXalias\n' > "${config}"

            When call _remove_completion_autoload "${config}" 'my.alias'
            The status should be success
            The output should include '_sed_i'
            The contents of file "${config}" should not include '/dot.sh'
            The contents of file "${config}" should include '/other.sh'
        End

        It 'derives the default alias from the configuration file name'
            printf '###> bashrc\nsource /dot.sh\n###< bashrc\n' > "${config}"

            When call _remove_completion_autoload "${config}"
            The status should be success
            The output should include '_sed_i'
            The contents of file "${config}" should not include '/dot.sh'
        End
    End

    Context 'with invalid parameters'
        It 'fails without an argument'
            When call _remove_completion_autoload
            The status should be failure
            The error should include '_remove_completion_autoload: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _remove_completion_autoload "${config}" 'a' 'b'
            The status should be failure
            The error should include '_remove_completion_autoload: too many arguments (3)'
        End

        It 'fails when the file does not exist'
            When call _remove_completion_autoload 'nonexistent' 'my-alias'
            The status should be failure
            The error should include '_remove_completion_autoload: "nonexistent" file not found'
        End
    End
End
