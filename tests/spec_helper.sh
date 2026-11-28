#!/bin/sh

# This file is part of TangoMan Shoe package.
#
# This file is distributed under to the MIT license.
#
# Copyright (c) 2026 "Matthias Morin" <mat@tangoman.io>

## ShellSpec helper for the Shoe test cases
##
## The case files contain the fixtures and assertions shared by the
## spec files. ShellSpec provides the runner, examples, setup/teardown
## hooks and reporting, while these helpers keep the assertions portable
## across every POSIX shell.

# zsh applies its own globbing and splitting rules to POSIX code.
if [ -n "${ZSH_VERSION:-}" ]; then setopt shwordsplit no_nomatch no_function_argzero; fi

__case_failed__=0
__case_skipped__=''

setup() { :; }
teardown() { :; }

__case_reset__() {
    __case_failed__=0
}

__case_run__() {
    __case_reset__
    "$@"
    [ "${__case_failed__}" -eq 0 ]
}

__case_fail__() {
    __case_failed__=1
    printf '%s\n' "$1" >&2
    return 1
}

assert_equals() {
    if [ "$1" != "$2" ]; then
        __case_fail__ "expected [$1] but was [$2]"
        return 1
    fi
}

assert_not_equals() {
    if [ "$1" = "$2" ]; then
        __case_fail__ "expected different value than [$1]"
        return 1
    fi
}

assert() {
    __case_status__=0
    eval "($1)" >/dev/null 2>&1 || __case_status__=$?
    if [ "${__case_status__}" -ne 0 ]; then
        __case_fail__ "expected success: $1"
        return 1
    fi
}

assert_fails() {
    __case_status__=0
    eval "($1)" >/dev/null 2>&1 || __case_status__=$?
    if [ "${__case_status__}" -eq 0 ]; then
        __case_fail__ "expected failure: $1"
        return 1
    fi
}

assert_status_code() {
    __case_status__=0
    eval "($2)" >/dev/null 2>&1 || __case_status__=$?
    if [ "${__case_status__}" -ne "$1" ]; then
        __case_fail__ "expected status [$1] but was [${__case_status__}]"
        return 1
    fi
}

skip_if() {
    if eval "$1" >/dev/null 2>&1; then
        __case_skipped__="${__case_skipped__} $2"
    fi
}

__case_is_skipped__() {
    case " ${__case_skipped__} " in
        *" $1 "*) return 0 ;;
    esac
    return 1
}
