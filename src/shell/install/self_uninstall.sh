#!/bin/sh

## Uninstall script from system
##
## @namespace src/shell/install
## @requires basename
## @depends src/shell/install/_uninstall.sh
## @assumes ALIAS __script__
self_uninstall() {
    _uninstall "${__script__:-$0}" "${ALIAS:-$(basename "${__script__:-$0}" .sh)}"
}

