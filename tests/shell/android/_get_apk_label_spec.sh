# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_get_apk_label'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_get_apk_label.sh"

    _check_installed() { return 0; }

    # Minimal aapt badging dump.
    aapt() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
        printf "package: name='com.example.app' versionCode='42' versionName='1.2.3'\n"
        printf "application-label:'My App'\n"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'prints the application label'
        __apk__="${__tmp__}/app.apk"
        : > "${__apk__}"

        When call _get_apk_label "${__apk__}"
        The status should be success
        The output should equal 'My App'
        The line 1 of contents of file "${__cmd_log__}" should equal "dump badging ${__apk__}"
    End

    It 'fails with a missing parameter'
        When call _get_apk_label
        The status should be failure
        The error should equal 'error: _get_apk_label: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _get_apk_label 'a' 'b'
        The status should be failure
        The error should equal 'error: _get_apk_label: too many arguments (2)'
    End

    It 'fails when the apk does not exist'
        When call _get_apk_label "${__tmp__}/missing.apk"
        The status should be failure
        The error should equal "error: _get_apk_label: \"${__tmp__}/missing.apk\" file not found"
    End
End
