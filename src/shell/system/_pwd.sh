#!/bin/sh

## Return current project directory realpath, or "pwd" when installed globally
##
## @namespace src/shell/system
## @requires dirname pwd realpath
## @assumes HOME __script__
_pwd() {
    if [ "$(dirname "$(realpath "${__script__:-$0}")")" = '/usr/bin' ] || [ "$(dirname "$(realpath "${__script__:-$0}")")" = '/usr/local/bin' ] || [ "$(dirname "$(realpath "${__script__:-$0}")")" = "${HOME}/.local/bin" ]; then
        pwd

        return 0
    fi

    dirname "$(realpath "${__script__:-$0}")"
}

