#!/bin/sh

## Rename apks with label
##
## @namespace recipes/apk_renamer/renamer
## @requires dirname find mv realpath sort
## @depends src/shell/android/_get_apk_label.sh
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @param {folder} <source> (default:".") The source folder.
## @flag <recursive> [-r|--recursive] Search apks in subfolders.
rename_to_label() {
    if [ ! -d "${source}" ]; then _echo_error "rename_to_label: \"${source}\" is not a valid directory\n"; return 1; fi

    # Prevent find from parsing a leading dash as an option.
    case "${source}" in
        -*) source="./${source}" ;;
    esac

    if [ "${recursive}" = 'true' ]; then
        find "${source}" -type f -name '*.apk'
    else
        find "${source}" -maxdepth 1 -type f -name '*.apk'
    fi | sort -t '\0' -n | while read -r file_path
    do
        file_path="$(realpath "${file_path}")"
        label="$(_get_apk_label "${file_path}")"
        new_file_path="$(realpath "$(dirname "${file_path}")")/${label}.apk"

        # ignore if file is the same
        if [ "${file_path}" = "${new_file_path}" ]; then
            continue
        fi

        # rename file
        __source__="$(_file_link "${file_path}")"
        __destination__="$(_file_link "${new_file_path}")"
        _echo_info "mv -nv \"${__source__}\" \"${__destination__}\"\n"
        mv -nv "${file_path}" "${new_file_path}"
    done
}

