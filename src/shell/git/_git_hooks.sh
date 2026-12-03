#!/bin/sh

## Update .git/hooks folder
##
## @namespace src/shell/git
## @requires chmod cp git realpath rm true
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @param {folder} <SOURCE> (required) The source directory.
_git_hooks() {
    if [ -z "$(git rev-parse --show-toplevel 2>/dev/null)" ]; then _echo_error 'not a git repository (or any of the parent directories)\n'; return 1; fi
    if [ -z "$1" ]; then _echo_error '_git_hooks: some mandatory parameter is missing\n'; return 1; fi
    if [ $# -gt 1 ]; then _echo_error "_git_hooks: too many arguments ($#)\n"; return 1; fi

    if [ ! -d "${1:-.githooks}" ]; then _echo_error "_git_hooks: \"${1:-.githooks}\" folder not found\n"; return 1; fi

    set -- "$(realpath "${1:-.githooks}")" "$(git rev-parse --git-path hooks)"

    _echo_info "rm -rf \"$(_file_link "$2")\"\n"
    rm -rf "$2"

    _echo_info "cp -R \"$(_file_link "$1")\" \"$(_file_link "$2")\"\n"
    if ! cp -R "$1" "$2"; then
        _echo_error "_git_hooks: could not copy \"$1\" to \"$2\"\n"

        return 1
    fi

    _echo_info "chmod +x \"$(_file_link "$2")\"/*\n"
    chmod +x "$2"/* 2>/dev/null || true
}

