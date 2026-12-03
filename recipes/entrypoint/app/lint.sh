#!/bin/sh

## Sniff errors with linter
##
## @namespace recipes/entrypoint/app
## @requires find grep python3 shellcheck sort
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_link.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/strings/_file_url.sh
## @depends src/shell/system/_check_installed.sh
## @assumes fix
lint() {
    _check_installed shellcheck
    _check_installed python3

    # `;&`, `;;&` and `;|` are Bash/ksh extensions, not POSIX.
    if grep -rn --include='*.sh' -- ';&\|;;&\|;|' ./src/shell; then
        _echo_error 'error: non-POSIX case terminators are forbidden in src/shell\n'

        return 1
    fi

    find ./build ./recipes ./src -type f -name '*.sh' | LC_ALL=C sort | while read -r _file_path
    do
        _url="$(_echo_link "$(_file_url "${_file_path}")" "${_file_path}")"
        _echo_info "SHELLCHECK_OPTS='--exclude=SC2034,SC2154,SC2317,SC2329' shellcheck \"${_url}\"\n"
        SHELLCHECK_OPTS='--exclude=SC2034,SC2154,SC2317,SC2329' shellcheck "${_file_path}"
    done

    if [ "${fix}" = 'true' ]; then
        __shoemaker__="$(_file_link "shoemaker.py")"
        __build__="$(_file_link "./build")"
        __recipes__="$(_file_link "./recipes")"
        __src__="$(_file_link "./src")"
        _echo_info "python3 ${__shoemaker__} lint ${__build__} ${__recipes__} ${__src__} --fix\n"
        python3 shoemaker.py lint ./build ./recipes ./src --fix

        return 0
    fi

    __shoemaker__="$(_file_link "shoemaker.py")"
    __build__="$(_file_link "./build")"
    __recipes__="$(_file_link "./recipes")"
    __src__="$(_file_link "./src")"
    _echo_info "python3 ${__shoemaker__} lint ${__build__} ${__recipes__} ${__src__}\n"
    python3 shoemaker.py lint ./build ./recipes ./src
}

