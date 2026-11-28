#!/bin/sh

## Import logs
##
## @namespace recipes/datadome/app
## @depends src/shell/colors/_echo_info.sh
## @depends src/shell/strings/_file_link.sh
## @depends src/shell/symfony/_console.sh
import() {
    _echo_info "$(_console) app:import $(_file_link "./imports/access.log")\n"
    $(_console) app:import ./imports/access.log
}

