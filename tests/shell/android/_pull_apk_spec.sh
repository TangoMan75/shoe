# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_pull_apk'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/android/_pull_apk.sh"

    _is_device_connected_with_adb() { [ -z "${__device_missing__:-}" ]; }
    _get_apk_path() { printf '%s' "${__apk_path__-}"; }

    adb() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; unset __device_missing__ __apk_path__; rm -rf "${__tmp__}"; teardown_stubs'

    It 'pulls the apk into the destination folder'
        __apk_path__='/data/app/com.example.app/base.apk'
        __destination__="${__tmp__}/output"
        mkdir -p "${__destination__}"

        When call _pull_apk 'com.example.app' "${__destination__}"
        The status should be success
        The line 1 of output should equal "adb pull \"/data/app/com.example.app/base.apk\" \"${__destination__}/com.example.app.apk\""
        The line 1 of contents of file "${__cmd_log__}" should equal "pull /data/app/com.example.app/base.apk ${__destination__}/com.example.app.apk"
    End

    It 'fails when no device is connected'
        __device_missing__='true'

        When call _pull_apk 'com.example.app' "${__tmp__}"
        The status should be failure
        The error should equal 'error: device not found'
    End

    It 'fails with a missing destination'
        When call _pull_apk 'com.example.app'
        The status should be failure
        The error should equal 'error: _pull_apk: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _pull_apk 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _pull_apk: too many arguments (3)'
    End

    It 'fails when the destination folder does not exist'
        When call _pull_apk 'com.example.app' "${__tmp__}/missing"
        The status should be failure
        The error should equal "error: _pull_apk: \"${__tmp__}/missing\" folder not found"
    End

    It 'rejects a package name that could escape the destination'
        __destination__="${__tmp__}/output"
        mkdir -p "${__destination__}"

        When call _pull_apk '../../etc/passwd' "${__destination__}"
        The status should be failure
        The error should equal 'error: _pull_apk: invalid package name "../../etc/passwd"'
    End

    It 'fails when the remote apk cannot be located'
        __apk_path__=''
        __destination__="${__tmp__}/output"
        mkdir -p "${__destination__}"

        When call _pull_apk 'com.example.app' "${__destination__}"
        The status should be failure
        The error should equal 'error: _pull_apk: could not locate the apk for "com.example.app"'
    End

    It 'fails when adb pull fails'
        __apk_path__='/data/app/com.example.app/base.apk'
        __destination__="${__tmp__}/output"
        mkdir -p "${__destination__}"
        adb() { return 1; }

        When call _pull_apk 'com.example.app' "${__destination__}"
        The status should be failure
        The line 1 of output should include 'adb pull'
        The error should equal 'error: _pull_apk: could not pull "/data/app/com.example.app/base.apk"'
    End
End
