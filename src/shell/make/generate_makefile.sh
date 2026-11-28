#!/bin/sh

## Generate Makefile for current shoe script
##
## @namespace src/shell/make
## @depends src/shell/make/_generate_makefile.sh
## @assumes __script__
generate_makefile() {
    _generate_makefile "${__script__:-$0}"
}

