#!/bin/sh

## Animate a spinner in the terminal for a given amout of time
##
## @namespace src/shell/system
## @requires awk printf sleep
## @param {int} <DURATION> (default:0) Animation duration in miliseconds.
_spin() {
    # The frames are passed as data, not as a printf format: a format ending
    # in a lone backslash is an invalid escape, which BSD printf rejects
    # ("null escape sequence") instead of printing it.
    # $1: frames left, $2: printed frames, $3: frame index, $4: frames.
    set -- "$((${1:-0}/10))" 0 0 "|/-\\"

    while [ "$1" -gt "$2" ]; do
        printf '\r%s' \
            "$(printf '%s' "$4" | awk -v I="$3" '{print substr($0, I, 1)}')"
        set -- "$1" "$(( $2+1 ))" "$(( $3%4+1 ))" "$4"
        sleep 0.1
    done
}

