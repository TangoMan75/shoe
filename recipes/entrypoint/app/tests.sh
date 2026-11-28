#!/bin/sh

## Run tests
##
## ShellSpec runs every spec file with the requested shell. Set
## TEST_SHELL to the target shell and SHELLSPEC to an alternate
## ShellSpec executable when it is not on PATH.
##
## @namespace recipes/entrypoint/app
## @requires shellspec
## @assumes SHELLSPEC TEST_SHELL
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
tests() {
    __shellspec__="${SHELLSPEC:-shellspec}"
    __shell__="${TEST_SHELL:-sh}"

    _echo_info "${__shellspec__} --shell \"${__shell__}\" --format documentation\n"
    if ! "${__shellspec__}" --shell "${__shell__}" --format documentation; then
        _echo_error 'error: shellspec failed\n'

        return 1
    fi

    return 0
}

