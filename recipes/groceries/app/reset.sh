#!/bin/sh

## Delete "gh-pages" and rebuild branch from "build" folder
##
## @namespace recipes/groceries/app
## @requires git true
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
reset() {
    _echo_info "git push origin --delete gh-pages || true\n"
    git push origin --delete gh-pages || true

    __dist__="$(_file_link "dist")"
    _echo_info "git subtree push --prefix ${__dist__} origin gh-pages\n"
    git subtree push --prefix dist origin gh-pages
}

