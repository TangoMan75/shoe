#!/bin/sh

## Import data
##
## @namespace recipes/rick_and_morty/app
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/symfony/_console.sh
import_data() {
    for file in \
        data/characters.json \
        data/locations.json \
        data/episodes.json \
    ; do
        _echo_info "$(_console) app:import \"$(_file_link "${file}")\"\n"
        $(_console) app:import "${file}"
    done
}

