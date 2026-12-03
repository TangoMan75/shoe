#!/bin/sh

## Install APK on connected device
##
## Devices that verify packages over USB reject an APK Play Protect has
## never seen with INSTALL_FAILED_VERIFICATION_FAILURE. The install is
## then retried without streaming: adb pushes the APK to the device and
## runs "pm install", which uses a different install path on the device.
##
## @namespace src/shell/android
## @requires adb install realpath true
## @depends src/shell/android/_is_device_connected_with_adb.sh
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/strings/_file_link.sh
## @param {file} <FILE_PATH> (required) The path to the input file.
## @param {bool} <FORCE> (default:false) Force install.
## @flag <grant_all> [--grant-all] Grant all runtime permissions.
_install_apk() {
    if ! _is_device_connected_with_adb; then
        _echo_error 'device not found\n'

        return 1
    fi

    if [ -z "$1" ]; then _echo_error '_install_apk: some mandatory parameter is missing\n'; return 1; fi
    if [ $# -gt 2 ]; then _echo_error "_install_apk: too many arguments ($#)\n"; return 1; fi

    if [ ! -f "$1" ]; then _echo_error "_install_apk: \"$1\" file not found\n"; return 1; fi

    # "$2": force install (-r), "$3": grant all runtime permissions (-g).
    # Both are opt-in: granting every permission is a deliberate choice,
    # never a default, and installing must not replace a version by
    # accident.
    set -- "$(realpath "$1")" "${2:-false}" "${grant_all:-false}"

    __options__=''
    if [ "$2" = 'true' ]; then __options__='-r'; fi
    if [ "$3" = 'true' ]; then __options__="${__options__}${__options__:+ }-g"; fi

    if [ -z "${__options__}" ]; then
        _echo_info "adb install \"$(_file_link "$1")\"\n"
    else
        _echo_info "adb install ${__options__} \"$(_file_link "$1")\"\n"
    fi

    # The output is kept to detect a package verifier rejection, and the
    # status of this command is not inspected before it is known whether
    # the fallback below runs.
    __status__=0
    # shellcheck disable=SC2086
    __output__="$(adb install ${__options__} "$1" 2>&1)" || __status__=$?
    printf '%s\n' "${__output__}"

    if [ "${__status__}" -ne 0 ]; then
        case "${__output__}" in
            *INSTALL_FAILED_VERIFICATION_FAILURE*)
                # The verifier refused the package. Disabling it needs
                # WRITE_SECURE_SETTINGS and is refused on some devices:
                # the install is retried from a pushed file either way.
                _echo_warning 'adb install: package verification failed\n'
                _echo_info "adb shell settings put global verifier_verify_adb_installs 0\n"
                adb shell settings put global verifier_verify_adb_installs 0 || true

                __options__="${__options__}${__options__:+ }--no-streaming"
                _echo_info "adb install ${__options__} \"$(_file_link "$1")\"\n"
                __status__=0
                # shellcheck disable=SC2086
                __output__="$(adb install ${__options__} "$1" 2>&1)" || __status__=$?
                printf '%s\n' "${__output__}"
                if [ "${__status__}" -ne 0 ]; then
                    _echo_warning 'adb install: disable "scan apps with Play Protect"\n'
                    _echo_warning 'and "verify apps over USB" on the device\n'
                fi
                ;;
        esac
    fi

    if [ "${__status__}" -ne 0 ]; then
        _echo_error "_install_apk: could not install \"$1\"\n"

        return 1
    fi
}

