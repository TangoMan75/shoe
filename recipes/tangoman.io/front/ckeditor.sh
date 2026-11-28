#!/bin/sh

## Install Ck Editor
##
## @namespace recipes/tangoman.io/front
## @requires install
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @assumes env
ckeditor() {
    __console__="$(_file_link "./bin/console")"

    _echo_info "${__console__} ckeditor:install --no-interaction --env \"${env}\"\n"
    ./bin/console ckeditor:install --no-interaction --env "${env}"
}

