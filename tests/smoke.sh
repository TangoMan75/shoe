#!/bin/sh

# This file is part of TangoMan Shoe package.
#
# This file is distributed under to the MIT license.
#
# Copyright (c) 2026 "Matthias Morin" <mat@tangoman.io>
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.
#
# Source code is available here: https://github.com/TangoMan75/shoe

## Run generated scripts with a target shell
##
## The full unit suite needs a Unix environment. This smoke test checks
## that the generated scripts run end to end with any shell, which makes
## it usable on BusyBox-w32 where the unit suite cannot run.
##
## @requires demo.sh printf shoe.sh
## @assumes TEST_SHELL
## @param {dir} <SCRIPT_DIR> (default:"build") Directory of generated scripts.
set -u

__smoke_shell__="${TEST_SHELL:-sh}"
__smoke_dir__="${1:-build}"
__smoke_failures__=0

## Run a generated script and capture its output and status
_smoke_run() {
    __smoke_output__="$("${__smoke_shell__}" "$@" 2>&1)"
    __smoke_status__=$?
}

## Report a successful smoke check
_smoke_success() {
    printf 'ok - %s\n' "$1"
}

## Report a failed smoke check
_smoke_failure() {
    printf 'not ok - %s\n' "$1" >&2
    printf '%s\n' "$2" >&2
    __smoke_failures__=$((__smoke_failures__ + 1))
}

## Check that a command printed the expected output
_smoke_assert_equals() {
    if [ "$2" = "$3" ]; then
        _smoke_success "$1"
    else
        __smoke_expected__="$(printf '%s' "$2")"
        __smoke_actual__="$(printf '%s' "$3")"
        _smoke_failure "$1" \
            "expected [${__smoke_expected__}] but was [${__smoke_actual__}]"
    fi
}

## Check that a command printed a value
_smoke_assert_contains() {
    case "$3" in
        *"$2"*) _smoke_success "$1" ;;
        *) _smoke_failure "$1" "expected output to contain [$2] but was [$3]" ;;
    esac
}

## Check a command status code
_smoke_assert_status() {
    if [ "$2" = "$3" ]; then
        _smoke_success "$1"
    else
        _smoke_failure "$1" "expected status [$2] but was [$3]"
    fi
}

#--------------------------------------------------
# A command with a positional parameter
#--------------------------------------------------

_smoke_run "${__smoke_dir__}/demo.sh" hello World
_smoke_assert_status 'hello exits with success' 0 "${__smoke_status__}"
_smoke_assert_equals 'hello greets the recipient' \
    'Hello, World !' "${__smoke_output__}"

#--------------------------------------------------
# Commands with options
#--------------------------------------------------

_smoke_run "${__smoke_dir__}/demo.sh" fizzbuzz --limit 5
_smoke_assert_status 'fizzbuzz exits with success' 0 "${__smoke_status__}"
_smoke_assert_equals 'fizzbuzz prints the sequence' \
    "$(printf '1\n2\nFizz\n4\nBuzz')" "${__smoke_output__}"

_smoke_run "${__smoke_dir__}/demo.sh" fibonacci --count 5
_smoke_assert_status 'fibonacci exits with success' 0 "${__smoke_status__}"
_smoke_assert_equals 'fibonacci prints five terms' \
    "$(printf '0\n1\n2\n4\n8')" "${__smoke_output__}"

#--------------------------------------------------
# Generated help
#--------------------------------------------------

_smoke_run "${__smoke_dir__}/demo.sh" help
_smoke_assert_status 'help exits with success' 0 "${__smoke_status__}"
_smoke_assert_contains 'help prints the script name' \
    'TangoMan Shoe Demo' "${__smoke_output__}"
_smoke_assert_contains 'help prints the usage' 'Usage:' "${__smoke_output__}"

_smoke_run "${__smoke_dir__}/shoe.sh" help
_smoke_assert_status 'shoe help exits with success' 0 "${__smoke_status__}"
_smoke_assert_contains 'shoe help prints the script name' \
    'TangoMan Shoe' "${__smoke_output__}"

#--------------------------------------------------
# Invalid command
#--------------------------------------------------

_smoke_run "${__smoke_dir__}/demo.sh" does-not-exist
_smoke_assert_status 'an unknown command fails' 1 "${__smoke_status__}"
_smoke_assert_contains 'an unknown command is reported' \
    'is not a valid command' "${__smoke_output__}"

#--------------------------------------------------

if [ "${__smoke_failures__}" -eq 0 ]; then
    printf 'All smoke tests passed with %s.\n' "${__smoke_shell__}"

    exit 0
fi

printf '%s smoke test(s) failed with %s.\n' \
    "${__smoke_failures__}" "${__smoke_shell__}" >&2

exit 1
