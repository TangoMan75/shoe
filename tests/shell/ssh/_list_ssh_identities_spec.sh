# shellcheck shell=sh

Describe '_list_ssh_identities'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/ssh/_list_ssh_identities.sh"

    setup_list_env() {
        work="$(temp_dir)"
        record="${work}/record"
        old_path="${PATH}"
    }

    teardown_list_env() {
        set_path "${old_path}"
        rm -rf "${work}"
    }

    Before 'setup_list_env'
    After 'teardown_list_env'

    Context 'with ssh-add installed'
        Before 'setup_stubs'
        After 'teardown_stubs'

        It 'lists the identities with ssh-add'
            stub ssh-add "printf 'ssh-add:%s\\n' \"\$*\" > ${record}"

            When call _list_ssh_identities
            The status should be success
            The contents of file "${record}" should equal 'ssh-add:-l'
            The output should include 'ssh-add -l'
        End

        It 'returns the ssh-add failure status'
            stub ssh-add 'exit 1'

            When call _list_ssh_identities
            The status should be failure
            The output should include 'ssh-add -l'
        End
    End

    Context 'without ssh-add'
        Before 'setup_stubs'
        After 'teardown_stubs'

        It 'fails when ssh-add is missing'
            set_path "${__stub_dir__}"

            When call _list_ssh_identities
            The status should be failure
            The error should include '_list_ssh_identities: ssh-add required'
        End
    End

    It 'fails with too many arguments'
        When call _list_ssh_identities 'a'
        The status should be failure
        The error should include '_list_ssh_identities: too many arguments (1)'
    End
End
