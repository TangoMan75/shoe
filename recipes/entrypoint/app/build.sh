#!/bin/sh

## Build all scripts in recipes folder
##
## Each step is run from a temporary list instead of a pipeline, so a
## failure in the middle of a loop is reported instead of being lost,
## and the command fails when any of them fails.
##
## @namespace recipes/entrypoint/app
## @requires chmod find mktemp python3 rm sh true
## @depends src/shell/colors/_alert_info.sh
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_link.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/strings/_file_url.sh
build() {
    if [ ! -f "./shoemaker.py" ] || [ ! -d "./recipes" ]; then
        _echo_error "\"$1\" is not a Shoe project (shoemaker.py or recipes folder not found)\n"

        return 1
    fi

    _echo_info "rm -rf \"$(_file_link "./build")\" || true\n"
    rm -rf "./build" || true

    _alert_info 'Build all scripts from recipes folder'

    _echo_info "rm -f \"$(_file_link "./build")/*.sh\" || true\n"
    rm -f "./build"/*.sh || true

    _status=0
    _list="$(mktemp)" || return 1

    find "./recipes" -type f -name '*.shoe' > "${_list}"
    while read -r _file_path
    do
        _url="$(_echo_link "$(_file_url "${_file_path}")" "${_file_path}")"
        __shoemaker__="$(_file_link "./shoemaker.py")"
        _echo_info "python3 \"${__shoemaker__}\" build \"${_url}\"\n"
        if ! python3 "./shoemaker.py" build "${_file_path}"; then
            _status=1
        fi
    done < "${_list}"

    find "./build" -type f -name '*.sh' > "${_list}"
    while read -r _file_path
    do
        _url="$(_echo_link "$(_file_url "${_file_path}")" "${_file_path}")"
        _echo_info "chmod 775 \"${_url}\"\n"
        if ! chmod 775 "${_file_path}"; then
            _status=1
        fi
    done < "${_list}"

    _alert_info 'Generate documentation for all scripts from build folder'

    _echo_info "rm -f \"$(_file_link "./doc")/*.md\" || true\n"
    rm -f "./doc"/*.md || true

    find "./build" -type f -name '*.sh' > "${_list}"
    while read -r _file_path
    do
        if [ "${_file_path}" = "./build/shoe.sh" ]; then
            _url="$(_echo_link "$(_file_url "${_file_path}")" "${_file_path}")"
            __shoemaker__="$(_file_link "./shoemaker.py")"
            __file_path__="$(_file_link "${_file_path}")"
            __doc__="$(_file_link "./doc")"
            _echo_info "python3 \"${__shoemaker__}\" generate_doc \"${__file_path__}\" --destination \"${__doc__}\" --private\n"
            if ! python3 "./shoemaker.py" generate_doc "${_file_path}" \
                --destination "./doc" --private; then
                _status=1
            fi

            continue
        fi

        _url="$(_echo_link "$(_file_url "${_file_path}")" "${_file_path}")"
        __shoemaker__="$(_file_link "./shoemaker.py")"
        __doc__="$(_file_link "./doc")"
        _echo_info "python3 \"${__shoemaker__}\" generate_doc \"${_url}\" --destination \"${__doc__}\"\n"
        if ! python3 "./shoemaker.py" generate_doc "${_file_path}" \
            --destination "./doc"; then
            _status=1
        fi
    done < "${_list}"

    _alert_info 'Generate makefiles for all scripts from build folder'

    _echo_info "rm -f \"$(_file_link "./build")/*.makefile\" || true\n"
    rm -f "./build"/*.makefile || true

    find "./build" -type f -name '*.sh' > "${_list}"
    while read -r _file_path
    do
        _url="$(_echo_link "$(_file_url "${_file_path}")" "${_file_path}")"
        __shoemaker__="$(_file_link "./shoemaker.py")"
        _echo_info "python3 \"${__shoemaker__}\" generate_makefile \"${_url}\"\n"
        if ! python3 "./shoemaker.py" generate_makefile "${_file_path}"; then
            _status=1
        fi
    done < "${_list}"

    rm -f -- "${_list}"

    return "${_status}"
}

