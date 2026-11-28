#!/bin/sh

## Compile scss
##
## @namespace recipes/tangoman.io/front
## @requires sass
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/system/_check_installed.sh
sass_build() {
    _check_installed sass

    __source__="$(_file_link "assets/scss/styles.scss")"
    __destination__="$(_file_link "public/css/styles.css")"

    _echo_info "sass ${__source__} ${__destination__}\n"
    sass assets/scss/styles.scss public/css/styles.css
}

