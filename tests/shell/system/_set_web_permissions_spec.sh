# shellcheck shell=sh

# Stub helpers shared by the examples.
_stub_setfacl() {
    stub setfacl 'printf "setfacl %s\n" "$*"'
}

_stub_ps_nginx() {
    stub ps 'printf "www-data nginx\n"'
}

Describe '_set_web_permissions'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_get_web_user.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_set_web_permissions.sh"

    Context 'when setfacl is installed'
        Before 'setup_stubs'
        Before '_stub_setfacl'
        After 'teardown_stubs'
        Before 'tmp_dir="$(temp_dir)"'
        Before 'mkdir "${tmp_dir}/sub"'
        After 'rm -rf "${tmp_dir}"'

        It 'fails without a directory'
            When call _set_web_permissions
            The status should be failure
            The error should include '_set_web_permissions: some mandatory parameter is missing'
            The output should include 'usage:'
        End

        It 'fails with an invalid directory'
            When call _set_web_permissions "${tmp_dir}/missing"
            The status should be failure
            The error should include 'is not a valid directory'
        End

        It 'fails with too many arguments'
            When call _set_web_permissions "${tmp_dir}/sub" "${tmp_dir}/sub"
            The status should be failure
            The error should equal 'error: _set_web_permissions: too many arguments (2)'
            The output should include 'usage:'
        End

        It 'fails when -u has no value'
            When call _set_web_permissions -u
            The status should be failure
            The output should include 'error: "-u" requires value'
        End

        It 'fails with an invalid option'
            When call _set_web_permissions -z "${tmp_dir}/sub"
            The status should be failure
            The output should include 'error: invalid option "z"'
        End

        It 'prints help'
            When call _set_web_permissions -h
            The status should be success
            The output should include 'description:'
            The output should include 'usage:'
        End

        It 'grants access to the detected web server user'
            _stub_ps_nginx
            When call _set_web_permissions "${tmp_dir}/sub"
            The status should be success
            The output should include 'setfacl -dR -m "u:www-data:rwX"'
            The output should include 'setfacl -R -m "u:www-data:rwX"'
            The output should include 'setfacl -dR -m u:www-data:rwX'
        End

        It 'grants access to an explicit user'
            When call _set_web_permissions -u alice "${tmp_dir}/sub"
            The status should be success
            The output should include 'setfacl -dR -m "u:alice:rwX"'
            The output should include 'setfacl -R -m "u:alice:rwX"'
        End
    End

    Context 'when setfacl is not installed'
        Before 'setup_stubs'
        Before 'tmp_dir="$(temp_dir)"'
        # setfacl is not part of the linked plumbing, so restricting PATH to
        # the stub directory hides it while awk and printf stay available.
        Before 'set_path "${__stub_dir__}"'
        After 'teardown_stubs'
        After 'rm -rf "${tmp_dir}"'

        It 'fails with an install hint'
            When call _set_web_permissions "${tmp_dir}"
            The status should be failure
            The error should equal 'error: _set_web_permissions: setfacl required, try "sudo apt-get install -y acl"'
        End
    End
End
