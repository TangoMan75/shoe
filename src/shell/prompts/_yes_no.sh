#!/bin/sh

## Promt user for yes or no
##
## @namespace src/shell/prompts
## @depends src/shell/colors/_echo_success.sh
## @depends src/shell/colors/_echo_warning.sh
## @param {str} <QUESTION> (default:"Confirm ?") A string containing the question.
_yes_no() {
    set -- "${1:-Confirm ?} (yes/no): "

    _echo_success "$1"; _echo_warning "[no] "
    read -r __select__

    # A case pattern matches "y" and "yes" in any case without relying on
    # the GNU "\?" basic regular expression extension, which BSD grep
    # reads as a literal question mark.
    case "${__select__}" in
        [yY] | [yY][eE][sS])

            return 0
            ;;
    esac

    return 1
}

