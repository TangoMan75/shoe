#!/bin/sh

## Rename apks like "%label%_%package_name%_%version%.apk"
##
## @namespace recipes/apk_renamer/renamer
## @requires dirname find mv realpath sed sort
## @depends src/shell/android/_get_apk_label.sh
## @depends src/shell/android/_get_apk_package_name.sh
## @depends src/shell/android/_get_apk_version.sh
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/colors/_echo_warning.sh
## @depends src/shell/strings/_file_link.sh
## @param {folder} <source> (default:".") The source folder.
## @flag <force> [-f|--force] Force rename.
## @flag <recursive> [-r|--recursive] Search apks in subfolders.
rename_apks() {
    if [ ! -d "${source}" ]; then _echo_error "rename_apks: \"${source}\" is not a valid directory\n"; return 1; fi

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
        label="$(_get_apk_label "${file_path}" | sed 's/[/\&+]/_/g')"
        package_name="$(_get_apk_package_name "${file_path}")"
        version="$(_get_apk_version "${file_path}")"
        newfile_path="$(realpath "$(dirname "${file_path}")")/${label}_${package_name}_${version}.apk"

        # ignore if file is the same
        if [ "${file_path}" = "${newfile_path}" ]; then
            _echo_warning "skipping: \"${file_path}\" already exists.\n"
            continue
        fi

        # rename file
        __source__="$(_file_link "${file_path}")"
        __destination__="$(_file_link "${newfile_path}")"
        if [ "${force}" = 'true' ]; then
            _echo_info "mv -fv \"${__source__}\" \"${__destination__}\"\n"
            mv -fv "${file_path}" "${newfile_path}"
        else
            _echo_info "mv -nv \"${__source__}\" \"${__destination__}\"\n"
            mv -nv "${file_path}" "${newfile_path}"
        fi
    done
}

