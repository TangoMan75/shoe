# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_open_in_default_browser'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/network/_open_in_default_browser.sh"

    _open() { printf 'xdg-open'; }

    nohup() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'opens the default url'
        When call _open_in_default_browser
        The status should be success
        The output should equal 'nohup "xdg-open" "http://127.0.0.1:80" >/dev/null 2>&1'
        The line 1 of contents of file "${__cmd_log__}" should equal 'xdg-open http://127.0.0.1:80'
    End

    It 'opens the given url'
        When call _open_in_default_browser 'example.com' '8080' 'https'
        The status should be success
        The line 1 of output should include 'https://example.com:8080'
        The line 1 of contents of file "${__cmd_log__}" should equal 'xdg-open https://example.com:8080'
    End

    It 'fails with too many arguments'
        When call _open_in_default_browser 'a' 'b' 'c' 'd'
        The status should be failure
        The error should equal 'error: _open_in_default_browser: too many arguments (4)'
    End
End
