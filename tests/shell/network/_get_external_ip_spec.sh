# shellcheck shell=sh

_DANGER=''
_DEFAULT=''

Describe '_get_external_ip'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/network/_get_external_ip.sh"

    # True when the shell resolves busybox applets even outside PATH, in
    # which case a missing downloader cannot be simulated safely.
    shell_resolves_applets() {
        PATH='' command -v wget >/dev/null 2>&1
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'returns the ip with curl'
        curl() { printf '203.0.113.42\n'; }

        When call _get_external_ip
        The status should be success
        The output should equal '203.0.113.42'
    End

    It 'falls back to the second service when the first one fails'
        curl() {
            case "$*" in
                *icanhazip*) return 1 ;;
                *) printf '198.51.100.7\n' ;;
            esac
        }

        When call _get_external_ip
        The status should be success
        The output should equal '198.51.100.7'
    End

    It 'falls back to wget when curl is missing'
        # A shell that resolves busybox applets outside PATH would run the
        # real wget and hit the network, so this case cannot be simulated.
        Skip if 'the shell falls back to busybox applets' shell_resolves_applets
        stub wget 'printf "198.51.100.7\n"'
        set_path "${__stub_dir__}"

        When call _get_external_ip
        The status should be success
        The output should equal '198.51.100.7'
    End

    It 'fails when the ip service cannot be reached'
        curl() { return 1; }

        When call _get_external_ip
        The status should be failure
        The error should equal 'error: _get_external_ip: could not reach the ip service'
    End

    It 'fails without any downloader'
        Skip if 'the shell falls back to busybox applets' shell_resolves_applets
        set_path "${__stub_dir__}"

        When call _get_external_ip
        The status should be failure
        The error should equal 'error: _get_external_ip: curl or wget required'
    End

    It 'fails with unexpected arguments'
        When call _get_external_ip 'unexpected'
        The status should be failure
        The error should equal 'error: _get_external_ip: too many arguments (1)'
    End
End
