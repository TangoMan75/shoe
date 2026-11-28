#!/bin/sh

## Run tests
##
## @namespace recipes/csv_tools
## @requires find python3 sort
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
tests() {
    find ./tests -type f -name 'test_*.py' | sort -t '\0' -n | while read -r FILE
    do
        _echo_info "python3 \"$(_file_link "${FILE}")\"\n"
        python3 "${FILE}"
    done
}

