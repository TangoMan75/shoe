#!/bin/sh

## Connect adb via wifi (not recommended when flashing images)
##
## @namespace recipes/android/start
## @depends src/shell/android/_adb_connect.sh
## @option {str} <ip> /^([0-9]{1,3}\.){3}[0-9]{1,3}$/ (default:"192.168.0.1") Device local IP address.
## @option {str} <port> /^[0-9]{1,5}$/ (default:55555) Device connection port.
connect() {
    _adb_connect "${ip}" "${port}"
}

