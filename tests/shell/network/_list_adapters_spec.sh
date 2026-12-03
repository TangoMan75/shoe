# shellcheck shell=sh

_DANGER=''
_DEFAULT=''
_INFO=''
_PRIMARY=''
_SUCCESS=''
_WARNING=''

Describe '_list_adapters'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/network/_list_adapters.sh"

    # Rebuild PATH with stub wrappers for the given real commands only.
    # The wrapper uses an absolute PATH because command -v may return a
    # bare name for a command found in PATH.
    restrict_path() {
        for __name__ in "$@"; do
            stub "${__name__}" "PATH=/usr/bin:/bin exec ${__name__} \"\$@\""
        done
        set_path "${__stub_dir__}"
        export PATH
    }

    # True when the shell runs busybox applets even outside PATH, in which
    # case a missing system utility cannot be simulated.
    shell_resolves_applets() {
        PATH='' command -v arp >/dev/null 2>&1
    }

    Before 'saved_path="$PATH"; setup_stubs; __tmp__="$(temp_dir)"'
    After 'PATH="$saved_path"; rm -rf "${__tmp__}"; teardown_stubs'

    It 'lists the adapters reported by ip'
        ip() { printf 'token ::1 dev lo\n'; }

        When call _list_adapters
        The status should be success
        The output should equal 'lo'
    End

    It 'prints the command in verbose mode'
        ip() { printf 'token ::1 dev lo\n'; }

        When call _list_adapters -v
        The status should be success
        The line 1 of output should equal "ip token | cut -d' ' -f4 | sort"
        The line 2 of output should equal 'lo'
    End

    It 'lists connected adapters with arp'
        arp() { printf '? (192.168.1.1) at aa:bb:cc:dd:ee:ff [ether] on wlan0\n'; }

        When call _list_adapters -c
        The status should be success
        The output should equal 'wlan0'
    End

    It 'lists connected wireless adapters with arp'
        arp() { printf '? (192.168.1.1) at aa:bb:cc:dd:ee:ff [ether] on wlan0\n'; }

        When call _list_adapters -c -w
        The status should be success
        The output should equal 'wlan0'
    End

    It 'lists wireless adapters with iwconfig'
        iwconfig() {
            printf 'wlan0     IEEE 802.11  ESSID:"home"\n'
            printf 'lo        no wireless extensions.\n'
        }

        When call _list_adapters -w
        The status should be success
        The output should equal 'wlan0'
    End

    It 'prints the help'
        When call _list_adapters -h
        The status should be success
        The output should include 'List network adapters'
        The output should include '_list_adapters -c (connected) -w (wifi) -v (verbose) -h (help)'
    End

    It 'rejects an unknown option'
        When call _list_adapters -z
        The status should be failure
        The output should equal 'error: invalid option "z"'
    End

    It 'fails with too many arguments'
        When call _list_adapters 'extra'
        The status should be failure
        The error should equal 'error: _list_adapters: too many arguments (1)'
    End

    It 'reports a missing arp installation'
        Skip if 'the shell resolves busybox applets' shell_resolves_applets
        restrict_path grep

        When call _list_adapters -c
        The status should be failure
        The error should equal \
            'error: _list_adapters: arp required, try "sudo apt-get install -y net-tools"'
    End

    It 'reports a missing iwconfig installation'
        Skip if 'the shell resolves busybox applets' shell_resolves_applets
        restrict_path grep

        When call _list_adapters -w
        The status should be failure
        The error should equal \
            'error: _list_adapters: iwconfig required, try "sudo apt-get install -y wireless-tools"'
    End

    It 'reports when no adapter utility is available'
        Skip if 'the shell resolves busybox applets' shell_resolves_applets
        restrict_path grep

        When call _list_adapters
        The status should be failure
        The error should equal 'error: _list_adapters: no network adapter utility found'
    End
End
