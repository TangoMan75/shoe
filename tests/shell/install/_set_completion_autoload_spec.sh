# shellcheck shell=sh

Describe '_set_completion_autoload'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_sed_i.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_collapse_blank_lines.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/_set_completion_autoload.sh"

    setup_work_dir() {
        work="$(temp_dir)"
        config="${work}/bashrc"
        script="${work}/myscript.sh"
        completion="${work}/my-alias-completion.sh"
        : > "${config}"
        printf '#!/bin/sh\n' > "${script}"
        printf '#!/bin/bash\n' > "${completion}"
        completion_real="$(realpath "${completion}")"
        config_real="$(realpath "${config}")"
        script_real="$(realpath "${script}")"
    }

    teardown_work_dir() {
        rm -rf "${work}"
    }

    Before 'setup_work_dir'
    After 'teardown_work_dir'

    Context 'with a completion file next to the script'
        It 'appends an autoload block to the configuration file'
            When call _set_completion_autoload "${config}" "${script}" 'my-alias'
            The status should be success
            The contents of file "${config}" should include "###> my-alias"
            The contents of file "${config}" should include "source ${completion_real}"
            The contents of file "${config}" should include "###< my-alias"
            The output should include '###>'
        End

        It 'replaces an existing autoload block for the same alias'
            printf '###> my-alias\nsource /old/completion.sh\n###< my-alias\n' > "${config}"

            When call _set_completion_autoload "${config}" "${script}" 'my-alias'
            The status should be success
            The contents of file "${config}" should not include '/old/completion.sh'
            The contents of file "${config}" should include "source ${completion_real}"
            The output should include '###>'
        End

        It 'keeps unrelated configuration lines'
            printf 'export FOO=bar\n###> other\nsource /other/completion.sh\n###< other\n' > "${config}"

            When call _set_completion_autoload "${config}" "${script}" 'my-alias'
            The status should be success
            The contents of file "${config}" should include 'export FOO=bar'
            The contents of file "${config}" should include '/other/completion.sh'
            The output should include '###>'
        End

        It 'does not duplicate an existing block'
            _set_completion_autoload "${config}" "${script}" 'my-alias' >/dev/null 2>&1

            When call _set_completion_autoload "${config}" "${script}" 'my-alias'
            The status should be success
            The contents of file "${config}" should include "source ${completion_real}"
            The contents of file "${config}" should not include "source ${completion_real}
###> my-alias"
            The output should include '###>'
        End
    End

    Context 'with the default alias'
        It 'derives the alias from the script name'
            completion="${work}/myscript-completion.sh"
            printf '#!/bin/bash\n' > "${completion}"

            When call _set_completion_autoload "${config}" "${script}"
            The status should be success
            The contents of file "${config}" should include "###> myscript"
            The output should include '###>'
        End
    End

    Context 'without any completion file'
        It 'leaves the configuration file unchanged'
            When call _set_completion_autoload "${config}" "${script}" 'missing-alias'
            The status should be success
            The contents of file "${config}" should equal ''
        End
    End

    Context 'with invalid parameters'
        It 'fails without arguments'
            When call _set_completion_autoload
            The status should be failure
            The error should include '_set_completion_autoload: some mandatory parameter is missing'
        End

        It 'fails with only the configuration file'
            When call _set_completion_autoload "${config}"
            The status should be failure
            The error should include '_set_completion_autoload: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _set_completion_autoload "${config}" "${script}" 'my-alias' 'extra'
            The status should be failure
            The error should include '_set_completion_autoload: too many arguments (4)'
        End

        It 'fails when the configuration file does not exist'
            When call _set_completion_autoload 'nonexistent' "${script}" 'my-alias'
            The status should be failure
            The error should include '_set_completion_autoload: "nonexistent" file not found'
        End

        It 'fails when the script does not exist'
            When call _set_completion_autoload "${config}" 'nonexistent.sh' 'my-alias'
            The status should be failure
            The error should include '_set_completion_autoload: "nonexistent.sh" file not found'
        End
    End
End
