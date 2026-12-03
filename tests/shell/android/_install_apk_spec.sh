# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_install_apk'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_install_apk.sh"

    _is_device_connected_with_adb() { [ -z "${__device_missing__:-}" ]; }

    adb() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __device_missing__ grant_all; rm -rf "${__tmp__}"; teardown_stubs'

    It 'installs the apk'
        __apk__="${__tmp__}/app.apk"
        : > "${__apk__}"

        When call _install_apk "${__apk__}"
        The status should be success
        The line 1 of output should equal "adb install \"${__apk__}\""
        The line 1 of contents of file "${__cmd_log__}" should equal "install ${__apk__}"
    End

    It 'replaces the application when forced'
        __apk__="${__tmp__}/app.apk"
        : > "${__apk__}"

        When call _install_apk "${__apk__}" 'true'
        The status should be success
        The line 1 of output should equal "adb install -r \"${__apk__}\""
        The line 1 of contents of file "${__cmd_log__}" should equal "install -r ${__apk__}"
    End

    It 'does not grant permissions by default'
        __apk__="${__tmp__}/app.apk"
        : > "${__apk__}"

        When call _install_apk "${__apk__}"
        The line 1 of output should equal "adb install \"${__apk__}\""
        The line 1 of contents of file "${__cmd_log__}" should equal "install ${__apk__}"
    End

    It 'grants all permissions on request'
        __apk__="${__tmp__}/app.apk"
        : > "${__apk__}"
        grant_all='true'

        When call _install_apk "${__apk__}"
        The status should be success
        The line 1 of output should equal "adb install -g \"${__apk__}\""
        The line 1 of contents of file "${__cmd_log__}" should equal "install -g ${__apk__}"
    End

    It 'combines force and grant-all'
        __apk__="${__tmp__}/app.apk"
        : > "${__apk__}"
        grant_all='true'

        When call _install_apk "${__apk__}" 'true'
        The status should be success
        The line 1 of output should equal "adb install -r -g \"${__apk__}\""
        The line 1 of contents of file "${__cmd_log__}" should equal "install -r -g ${__apk__}"
    End

    It 'fails when adb install fails'
        __apk__="${__tmp__}/app.apk"
        : > "${__apk__}"
        adb() { return 1; }

        When call _install_apk "${__apk__}"
        The status should be failure
        The line 1 of output should equal "adb install \"${__apk__}\""
        The error should equal "error: _install_apk: could not install \"${__apk__}\""
    End

    It 'retries without streaming when the package verifier rejects the apk'
        __apk__="${__tmp__}/app.apk"
        : > "${__apk__}"
        adb() {
            printf '%s\n' "$*" >> "${__cmd_log__}"
            case "$*" in
                'install --no-streaming '*)
                    return 0
                    ;;
                'install '*)
                    printf '%s\n' 'Failure [INSTALL_FAILED_VERIFICATION_FAILURE: Package Verification Result]'

                    return 1
                    ;;
            esac
        }

        When call _install_apk "${__apk__}"
        The status should be success
        The line 5 of output should equal "adb install --no-streaming \"${__apk__}\""
        The line 2 of contents of file "${__cmd_log__}" should equal 'shell settings put global verifier_verify_adb_installs 0'
        The line 3 of contents of file "${__cmd_log__}" should equal "install --no-streaming ${__apk__}"
    End

    It 'fails when the verifier rejects the apk without streaming too'
        __apk__="${__tmp__}/app.apk"
        : > "${__apk__}"
        adb() {
            printf '%s\n' "$*" >> "${__cmd_log__}"
            printf '%s\n' 'Failure [INSTALL_FAILED_VERIFICATION_FAILURE: Package Verification Result]'

            return 1
        }

        When call _install_apk "${__apk__}"
        The status should be failure
        The line 8 of output should equal 'adb install: disable "scan apps with Play Protect"'
        The line 9 of output should equal 'and "verify apps over USB" on the device'
        The error should equal "error: _install_apk: could not install \"${__apk__}\""
    End

    It 'fails when no device is connected'
        __device_missing__='true'

        When call _install_apk "${__tmp__}/app.apk"
        The status should be failure
        The error should equal 'error: device not found'
    End

    It 'fails with a missing parameter'
        When call _install_apk
        The status should be failure
        The error should equal 'error: _install_apk: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _install_apk 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _install_apk: too many arguments (3)'
    End

    It 'fails when the apk does not exist'
        When call _install_apk "${__tmp__}/missing.apk"
        The status should be failure
        The error should equal "error: _install_apk: \"${__tmp__}/missing.apk\" file not found"
    End
End
