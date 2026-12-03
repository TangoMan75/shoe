# shellcheck shell=sh

Describe '_create_env'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/env/_create_env.sh"

    Before 'tmp_dir="$(temp_dir)"'
    After 'rm -rf "${tmp_dir}"'

    It 'creates an empty file'
        When call _create_env "${tmp_dir}/.env"
        The status should be success
        The path "${tmp_dir}/.env" should be file
        The contents of file "${tmp_dir}/.env" should equal ''
    End

    It 'creates the parent folder when missing'
        When call _create_env "${tmp_dir}/app/.env"
        The status should be success
        The output should include "mkdir -p \"${tmp_dir}/app\""
        The path "${tmp_dir}/app/.env" should be file
    End

    It 'copies the template content'
        printf 'FOO=bar\n' > "${tmp_dir}/template"
        When call _create_env "${tmp_dir}/.env" "${tmp_dir}/template"
        The status should be success
        The output should include "cp \"${tmp_dir}/template\" \"${tmp_dir}/.env\""
        The contents of file "${tmp_dir}/.env" should equal 'FOO=bar'
    End

    It 'does not overwrite an existing file'
        printf 'EXISTING=1\n' > "${tmp_dir}/.env"
        When call _create_env "${tmp_dir}/.env"
        The status should be success
        The output should equal ''
        The contents of file "${tmp_dir}/.env" should equal 'EXISTING=1'
    End

    It 'does not overwrite an existing file with the template'
        printf 'EXISTING=1\n' > "${tmp_dir}/.env"
        printf 'FOO=bar\n' > "${tmp_dir}/template"
        When call _create_env "${tmp_dir}/.env" "${tmp_dir}/template"
        The status should be success
        The contents of file "${tmp_dir}/.env" should equal 'EXISTING=1'
    End

    It 'fails when the template does not exist'
        When call _create_env "${tmp_dir}/.env" "${tmp_dir}/missing"
        The status should be failure
        The error should equal "error: _create_env: \"${tmp_dir}/missing\" template not found"
    End

    It 'fails without a file path'
        When call _create_env
        The status should be failure
        The error should equal 'error: _create_env: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _create_env a b c
        The status should be failure
        The error should equal 'error: _create_env: too many arguments (3)'
    End
End
