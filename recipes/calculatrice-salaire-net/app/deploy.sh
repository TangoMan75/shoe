#!/bin/sh

## Deploy "dist" folder to "gh-pages"
##
## @namespace recipes/calculatrice-salaire-net/app
## @requires date git init
## @depends recipes/calculatrice-salaire-net/app/build.sh
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
deploy() {
    build

    (
        _echo_info "cd $(_file_link "dist") || return 1\n"
        cd dist || return 1

        _echo_info 'git init\n'
        git init

        _echo_info 'git add -A\n'
        git add -A

        _echo_info "git commit -m \"$(date '+%Y-%m-%d %H:%M:%S')\"\n"
        git commit -m "$(date '+%Y-%m-%d %H:%M:%S')"

        _echo_info 'git push --force git@github.com:TangoMan75/calculatrice-salaire-net.git main:gh-pages\n'
        git push --force git@github.com:TangoMan75/calculatrice-salaire-net.git main:gh-pages
    )
}

