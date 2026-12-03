#!/bin/sh

## List parameters, options and flags declared in a function shoedoc annotation
##
## Outputs one record per entry with fields separated by the ASCII unit
## separator: kind, name, short alias, long alias, constraint, default
## value, required marker and description. Parameters are emitted in
## declaration order, so their position is implied by the order of their
## records.
##
## @namespace src/shell/reflexion
## @requires awk printf realpath
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/shoedoc/_get_function_shoedoc.sh
## @stdout one record per option or flag, fields separated by ASCII 31.
## @param {file} <SCRIPT_PATH> (required) The path to the input script.
## @param {str} <FUNCTION_NAME> (required) The name of the function to inspect.
_get_function_parameters() {
    if [ -z "$1" ] || [ -z "$2" ]; then _echo_error '_get_function_parameters: some mandatory parameter is missing\n'; return 1; fi
    if [ $# -gt 2 ]; then _echo_error "_get_function_parameters: too many arguments ($#)\n"; return 1; fi

    if [ ! -f "$1" ]; then _echo_error "_get_function_parameters: \"$1\" file not found\n"; return 1; fi

    if ! __resolved_path__=$(realpath "$1"); then
        _echo_error "_get_function_parameters: could not resolve \"$1\"\n"

        return 1
    fi

    set -- "${__resolved_path__}" "$2"

    printf '%s\n' "$(_get_function_shoedoc "$1" "$2")" | awk '
        BEGIN {
            separator = sprintf("%c", 31)
        }

        function trim(value) {
            sub(/^[ \t]+/, "", value)
            sub(/[ \t]+$/, "", value)
            return value
        }

        # The value starts with a "/": return the index of its closing
        # slash, or 0 when the expression is never closed. The closing
        # slash may be followed by flags only, and then by a space or the
        # end of the line: that rule lets a character class contain a
        # space ("/^[a-z ]+$/") without letting a path quoted in the
        # description be read as one.
        function closing_slash(value,    i, tail) {
            for (i = 2; i <= length(value); i++) {
                if (substr(value, i, 1) != "/") continue
                tail = substr(value, i + 1)
                if (tail ~ /^[a-z]*([ \t]|$)/) return i
            }
            return 0
        }

        function emit(kind, value,    type, name, short, long_name,
                      constraint, default_value, required_value, stop,
                      position, aliases, parts, count, i, token) {
            value = trim(value)
            type = ""
            name = ""
            short = ""
            long_name = ""
            constraint = ""
            default_value = ""
            required_value = ""

            if (substr(value, 1, 1) == "{") {
                stop = index(value, "}")
                if (stop > 0) {
                    type = substr(value, 2, stop - 2)
                    value = trim(substr(value, stop + 1))
                }
            }

            if (substr(value, 1, 1) == "<") {
                stop = index(value, ">")
                if (stop > 0) {
                    name = substr(value, 2, stop - 2)
                    value = trim(substr(value, stop + 1))
                }
            }
            if (name == "")
                return

            if (substr(value, 1, 1) == "[") {
                stop = index(value, "]")
                if (stop > 0) {
                    aliases = substr(value, 2, stop - 2)
                    value = trim(substr(value, stop + 1))
                    count = split(aliases, parts, "|")
                    for (i = 1; i <= count; i++) {
                        token = trim(parts[i])
                        if (substr(token, 1, 2) == "--")
                            long_name = substr(token, 3)
                        else if (substr(token, 1, 1) == "-")
                            short = substr(token, 2)
                        else if (long_name == "")
                            long_name = token
                    }
                }
            }

            if ((kind == "option" || kind == "param") \
                && substr(value, 1, 1) == "/") {
                stop = closing_slash(value)
                if (stop == 0) {
                    constraint = value
                    value = ""
                } else {
                    constraint = substr(value, 1, stop)
                    value = trim(substr(value, stop + 1))
                }
            }

            if ((kind == "option" || kind == "param") \
                && substr(value, 1, 1) == "(") {
                stop = index(value, ")")
                if (stop > 0) {
                    token = trim(substr(value, 2, stop - 2))
                    value = trim(substr(value, stop + 1))
                    if (substr(token, 1, 8) == "default:")
                        default_value = substr(token, 9)
                    else if (token == "required")
                        required_value = "true"
                }
            }

            printf "%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s\n", kind, separator,
                name, separator, short, separator, long_name, separator,
                constraint, separator, default_value, separator,
                required_value, separator, value
        }

        {
            line = $0
            sub(/^##[ \t]?/, "", line)
            line = trim(line)
            if (line ~ /^@param[ \t]/) {
                sub(/^@param[ \t]+/, "", line)
                emit("param", line)
            } else if (line ~ /^@option[ \t]/) {
                sub(/^@option[ \t]+/, "", line)
                emit("option", line)
            } else if (line ~ /^@flag[ \t]/) {
                sub(/^@flag[ \t]+/, "", line)
                emit("flag", line)
            }
        }
    '
}

