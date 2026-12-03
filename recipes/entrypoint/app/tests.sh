#!/bin/sh

## Run tests
##
## ShellSpec runs every spec file with the requested shell. Set
## TEST_SHELL to the target shell and SHELLSPEC to an alternate
## ShellSpec executable when it is not on PATH.
##
## The suite uses the `should exist` path matcher, added in ShellSpec
## 0.29.0. Earlier releases abort every spec using it with
## "Unknown word 'exist'", so the version is checked upfront to report
## the real cause instead.
##
## @namespace recipes/entrypoint/app
## @requires shellspec
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @assumes SHELLSPEC TEST_SHELL
tests() {
    _shellspec="${SHELLSPEC:-shellspec}"
    _shell="${TEST_SHELL:-sh}"

    # Drop the pre-release suffix (0.29.0-dev) before comparing.
    _version="$("${_shellspec}" --version 2>/dev/null || true)"
    _version="${_version%%-*}"
    _minor="${_version#*.}"
    _minor="${_minor%%.*}"

    # An unparseable version is never rejected: the guard must not fail
    # a working ShellSpec through a wrong guess.
    case "${_minor}" in
        '' | *[!0-9]*) ;;
        *)
            _major="${_version%%.*}"
            if [ "${_major}" -eq 0 ] && [ "${_minor}" -lt 29 ]; then
                _echo_error "ShellSpec >= 0.29.0 required, found ${_version}\n"
                _echo_error 'Set SHELLSPEC to a newer executable.\n'

                return 1
            fi
            ;;
    esac

    _echo_info "${_shellspec} --shell \"${_shell}\" --format documentation\n"
    if ! "${_shellspec}" --shell "${_shell}" --format documentation; then
        _echo_error 'shellspec failed\n'

        return 1
    fi

    return 0
}

