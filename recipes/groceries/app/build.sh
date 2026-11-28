#!/bin/sh

## Build app to "dist" folder
##
## @namespace recipes/groceries/app
## @requires mkdir rm yarn
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
build() {
    _echo_info "rm -rf $(_file_link "./dist")\n"
    rm -rf ./dist

    _echo_info "mkdir $(_file_link "./dist")\n"
    mkdir ./dist

    _echo_info 'yarn build\n'
    yarn build
}

