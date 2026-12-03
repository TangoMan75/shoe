# shellcheck shell=sh

Describe '_ssh_add_all_identities'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/ssh/_ssh_add_all_identities.sh"

    setup_identity_env() {
        work="$(temp_dir)"
        home="${work}/home"
        record="${work}/record"
        ssh_dir="${home}/.ssh"
        mkdir -p "${ssh_dir}"
        old_home="${HOME}"
        old_path="${PATH}"
        HOME="${home}"
    }

    teardown_identity_env() {
        HOME="${old_home}"
        set_path "${old_path}"
        rm -rf "${work}"
    }

    add_public_key() {
        printf 'private' > "${ssh_dir}/$1"
        printf 'public' > "${ssh_dir}/$1.pub"
    }

    Before 'setup_identity_env'
    After 'teardown_identity_env'

    Context 'with ssh-add installed'
        Before 'setup_stubs'
        After 'teardown_stubs'

        It 'adds the private key matching the public key'
            add_public_key 'id_test'
            stub ssh-add "printf 'ssh-add:%s\\n' \"\$*\" > ${record}"

            When call _ssh_add_all_identities
            The status should be success
            The contents of file "${record}" should equal "ssh-add:${ssh_dir}/id_test"
            The output should include "ssh-add \"${ssh_dir}/id_test\""
        End

        It 'adds every matching private key'
            add_public_key 'id_a'
            add_public_key 'id_b'
            stub ssh-add "printf 'ssh-add:%s\\n' \"\$*\" >> ${record}"

            When call _ssh_add_all_identities
            The status should be success
            The contents of file "${record}" should include "${ssh_dir}/id_a"
            The contents of file "${record}" should include "${ssh_dir}/id_b"
            The output should include "${ssh_dir}/id_a"
        End

        It 'warns when a public key has no private key'
            printf 'public' > "${ssh_dir}/orphan.pub"
            stub ssh-add "printf 'ssh-add:%s\\n' \"\$*\" > ${record}"

            When call _ssh_add_all_identities
            The status should be success
            The output should include "error: \"${ssh_dir}/orphan\" private key not found"
            The path "${record}" should not be exist
        End

        It 'fails when the .ssh folder does not exist'
            rm -rf "${ssh_dir}"
            stub ssh-add 'true'

            When call _ssh_add_all_identities
            The status should be failure
            The error should include "folder not found"
        End

        It 'fails when HOME is not set'
            HOME=''
            stub ssh-add 'true'

            When call _ssh_add_all_identities
            The status should be failure
            The error should include '_ssh_add_all_identities: HOME is not set'
        End
    End

    Context 'without ssh-add'
        Before 'setup_stubs'
        After 'teardown_stubs'

        It 'fails when ssh-add is missing'
            set_path "${__stub_dir__}"

            When call _ssh_add_all_identities
            The status should be failure
            The error should include '_ssh_add_all_identities: ssh-add required'
        End
    End

    It 'fails with too many arguments'
        When call _ssh_add_all_identities 'a'
        The status should be failure
        The error should include '_ssh_add_all_identities: too many arguments (1)'
    End
End
