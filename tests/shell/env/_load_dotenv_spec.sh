# shellcheck shell=sh

Describe '_load_dotenv'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/env/_load_env.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/env/_load_dotenv.sh"

    Before 'tmp_dir="$(temp_dir)"'
    After 'rm -rf "${tmp_dir}"'

    Context 'precedence'
        It 'prefers .env.<ENV>.local'
            printf 'SHOE_TEST_ENV=production-local\n' > "${tmp_dir}/.env.production.local"
            printf 'SHOE_TEST_ENV=production\n' > "${tmp_dir}/.env.production"
            printf 'SHOE_TEST_ENV=local\n' > "${tmp_dir}/.env.local"
            printf 'SHOE_TEST_ENV=default\n' > "${tmp_dir}/.env"
            When call _load_dotenv production "${tmp_dir}"
            The status should be success
            The variable SHOE_TEST_ENV should equal 'production-local'
        End

        It 'prefers .env.<ENV> over .env.local'
            printf 'SHOE_TEST_ENV=production\n' > "${tmp_dir}/.env.production"
            printf 'SHOE_TEST_ENV=local\n' > "${tmp_dir}/.env.local"
            When call _load_dotenv production "${tmp_dir}"
            The status should be success
            The variable SHOE_TEST_ENV should equal 'production'
        End

        It 'falls back to .env.local'
            printf 'SHOE_TEST_ENV=local\n' > "${tmp_dir}/.env.local"
            printf 'SHOE_TEST_ENV=default\n' > "${tmp_dir}/.env"
            When call _load_dotenv production "${tmp_dir}"
            The status should be success
            The variable SHOE_TEST_ENV should equal 'local'
        End

        It 'falls back to .env'
            printf 'SHOE_TEST_ENV=default\n' > "${tmp_dir}/.env"
            When call _load_dotenv production "${tmp_dir}"
            The status should be success
            The variable SHOE_TEST_ENV should equal 'default'
        End

        It 'uses the current directory by default'
            printf 'SHOE_TEST_ENV=cwd\n' > "${tmp_dir}/.env"
            cd "${tmp_dir}"
            When call _load_dotenv production
            The status should be success
            The variable SHOE_TEST_ENV should equal 'cwd'
        End

        It 'accepts an environment name containing a dash and underscore'
            printf 'SHOE_TEST_ENV=named\n' > "${tmp_dir}/.env.my-env_1"
            When call _load_dotenv my-env_1 "${tmp_dir}"
            The status should be success
            The variable SHOE_TEST_ENV should equal 'named'
        End
    End

    Context 'with invalid input'
        It 'fails when no dotenv file exists'
            When call _load_dotenv production "${tmp_dir}"
            The status should be failure
            The error should equal "error: _load_dotenv: no dotenv file found in \"$(realpath "${tmp_dir}")\""
        End

        It 'rejects an environment name that could escape the folder'
            When call _load_dotenv '../escape' "${tmp_dir}"
            The status should be failure
            The error should equal 'error: _load_dotenv: invalid environment name "../escape"'
        End

        It 'fails when the directory does not exist'
            When call _load_dotenv production "${tmp_dir}/missing"
            The status should be failure
            The error should equal "error: _load_dotenv: \"${tmp_dir}/missing\" is not a valid directory"
        End

        It 'fails without an environment name'
            When call _load_dotenv
            The status should be failure
            The error should equal 'error: _load_dotenv: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _load_dotenv production a b
            The status should be failure
            The error should equal 'error: _load_dotenv: too many arguments (3)'
        End
    End
End
