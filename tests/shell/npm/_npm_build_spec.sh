# shellcheck shell=sh

Describe '_npm_build'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/npm/_npm_build.sh"

    setup_build_env() {
        old_pwd="$(pwd)"
        work="$(temp_dir)"
        record="$(mktemp)"
        home="$(temp_dir)"
        HOME="${home}"
        destination="${work}/dist"
        mkdir -p "${destination}"
        : > "${destination}/app.js"
        _check_installed() { printf 'check:%s\n' "$1" >> "${record}"; }
        npm() { printf 'npm:%s\n' "$*" >> "${record}"; }
    }

    teardown_build_env() {
        cd "${old_pwd}" || true
        rm -rf "${work}" "${home}"
        rm -f "${record}"
    }

    Before 'setup_build_env'
    After 'teardown_build_env'

    It 'removes the destination folder and builds the app'
        When call _npm_build "${destination}"
        The status should be success
        The contents of file "${record}" should equal "check:npm
npm:run build"
        The path "${destination}" should not be exist
        # destination is already canonical (temp_dir resolves it), and it
        # no longer exists: realpath would fail on BSD at this point.
        The output should include "rm -rf \"${destination}\""
    End

    It 'fails without an argument'
        When call _npm_build
        The status should be failure
        The error should include '_npm_build: some mandatory parameter is missing'
        The contents of file "${record}" should equal 'check:npm'
    End

    It 'fails with too many arguments'
        When call _npm_build "${destination}" 'extra'
        The status should be failure
        The error should include '_npm_build: too many arguments (2)'
    End

    It 'fails when the folder does not exist'
        When call _npm_build "${work}/missing"
        The status should be failure
        The error should include '_npm_build: "'"${work}"'/missing" folder not found'
    End

    It 'refuses to delete the root folder'
        When call _npm_build '/'
        The status should be failure
        The error should include '_npm_build: refusing to delete "/"'
        The path "${destination}" should be exist
    End

    It 'refuses to delete the home folder'
        When call _npm_build "${home}"
        The status should be failure
        The error should include "_npm_build: refusing to delete \"${home}\""
        The path "${home}" should be exist
    End

    It 'refuses to delete an ancestor of the working directory'
        mkdir -p "${work}/project"
        cd "${work}/project" || exit 1

        When call _npm_build "${work}"
        The status should be failure
        The error should include "_npm_build: refusing to delete \"${work}\""
        The path "${destination}" should be exist
    End
End
