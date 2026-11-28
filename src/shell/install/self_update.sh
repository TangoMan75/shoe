#!/bin/sh

## Update script from @update
##
## @namespace src/shell/install
## @requires basename
## @depends src/shell/colors/_echo_danger.sh
## @depends src/shell/install/_update.sh
## @depends src/shell/shoedoc/_get_script_shoedoc.sh
## @depends src/shell/shoedoc/_get_shoedoc_tag.sh
## @assumes ALIAS __script__ global
self_update() {
    _annotations="$(_get_script_shoedoc "${__script__:-$0}")"
    _update_link="$(_get_shoedoc_tag "${_annotations}" 'update')"
    if [ -z "${_update_link}" ]; then
        _echo_danger 'cannot update: "@update" missing\n'

        return 1
    fi

    _update "${__script__:-$0}" "${_update_link}" "${ALIAS:-$(basename "${__script__:-$0}" .sh)}" "${global:-false}"
}

