#!/bin/sh

## Install tools
##
## @namespace recipes/csv_tools
## @requires python3
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
install() {
    for FILE in \
        csv_to_json.py \
        json_to_csv.py \
        json_to_yaml.py \
        yaml_to_csv.py \
        yaml_to_json.py \
    ; do
        _echo_info "python3 \"$(_file_link "${FILE}")\" --install\n"
        python3 "${FILE}" --install
    done
}

