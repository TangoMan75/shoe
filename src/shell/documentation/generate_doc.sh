#!/bin/sh

## Generate Markdown documentation for current shoe script
##
## @namespace src/shell/documentation
## @depends src/shell/documentation/_generate_doc.sh
## @assumes __script__
generate_doc() {
    _generate_doc "${__script__:-$0}"
}

