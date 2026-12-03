# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''

Describe '_py_serve'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/network/_py_serve.sh"

    _check_installed() { return 0; }

    python3() {
        printf '%s\n' "$*" >> "${__cmd_log__}"
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"; __cmd_log__="${__tmp__}/commands.log"; : > "${__cmd_log__}"; export __cmd_log__'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'serves the docroot with the default ip and port'
        __docroot__="${__tmp__}/www"
        mkdir -p "${__docroot__}"

        When call _py_serve "${__docroot__}"
        The status should be success
        The line 1 of output should equal \
            "python3 -m http.server --directory \"${__docroot__}\" --bind \"127.0.0.1\" \"8080\""
        The line 1 of contents of file "${__cmd_log__}" should equal \
            "-m http.server --directory ${__docroot__} --bind 127.0.0.1 8080"
    End

    It 'serves the docroot with the given ip and port'
        __docroot__="${__tmp__}/www"
        mkdir -p "${__docroot__}"

        When call _py_serve "${__docroot__}" '0.0.0.0' '9000'
        The status should be success
        The line 1 of output should include '0.0.0.0'
        The line 1 of contents of file "${__cmd_log__}" should equal \
            "-m http.server --directory ${__docroot__} --bind 0.0.0.0 9000"
    End

    It 'fails with a missing parameter'
        When call _py_serve
        The status should be failure
        The error should equal 'error: _py_serve: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When call _py_serve 'a' 'b' 'c' 'd'
        The status should be failure
        The error should equal 'error: _py_serve: too many arguments (4)'
    End

    It 'fails when the docroot does not exist'
        When call _py_serve "${__tmp__}/missing"
        The status should be failure
        The error should equal "error: _py_serve: \"${__tmp__}/missing\" folder not found"
    End
End
