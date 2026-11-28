#!/bin/sh

## Install script and enable autocompletion
##
## @namespace src/shell/install
## @requires basename
## @depends src/shell/install/_install.sh
## @assumes ALIAS __script__ global
self_install() {
    _install "${__script__:-$0}" "${ALIAS:-$(basename "${__script__:-$0}" .sh)}" "${global:-false}"
}

