#!/bin/sh

## Bind positional parameters to the variables named in a function shoedoc
##
## Each positional value is matched with the `@param` declaration at the
## same position. The value is validated against the declared constraint,
## then assigned to the variable named by the declaration. A value that
## does not match its constraint aborts the binding: the command never runs
## with an unvalidated value. Parameters without a value receive their
## declared default value, or an empty value when they declare none.
## Defaults are literal text, not shell syntax. A parameter annotated
## `(required)` aborts the command when no value is supplied, and surplus
## positional values are rejected instead of being silently discarded.
##
## A declared name must be a shell identifier and cannot start with "__",
## which is reserved for the kernel's own state.
##
## Commands therefore read their parameters from named variables, and the
## positional parameters of the command itself remain empty.
##
## @namespace src/shell/validation
## @requires printf
## @depends src/shell/colors/_echo_error.sh
## @depends src/shell/reflexion/_get_function_parameters.sh
## @depends src/shell/validation/_validate.sh
## @param {file} <SCRIPT_PATH> (required) The path to the input script.
## @param {str} <FUNCTION_NAME> (required) The command being executed.
## @param {str} <POSITIONAL> The positional values to bind.
_validate_positionals() {
    if [ -z "$1" ] || [ -z "$2" ]; then
        _echo_error '_validate_positionals: some mandatory parameter is missing\n'

        return 1
    fi

    # Read the declarations before dropping the leading arguments: the shoedoc
    # parser takes the script path and the function name.
    __records__="$(_get_function_parameters "$1" "$2")" || return 1
    shift 2

    # Number of positional values supplied, reported when some are left
    # over after every declared parameter has been bound.
    __positional_count__=$#

    if [ -z "${__records__}" ]; then return 0; fi

    __separator__="$(printf '\037')"
    while IFS="${__separator__}" read -r __kind__ __name__ __short__ \
          __long__ __constraint__ __default__ __required__ \
          __description__; do
        # Only positional parameters are bound here: options and flags
        # are handled by the kernel that owns the command line.
        if [ "${__kind__}" != 'param' ]; then continue; fi

        # A name is a shell identifier. The "__" prefix is reserved for
        # the kernel's own state, so an annotation can never bind it.
        case "${__name__}" in
            ''|[!A-Za-z_]*|*[!A-Za-z0-9_]*|__*)
                _echo_error "_validate_positionals: invalid parameter name: ${__name__}\n"

                return 1
                ;;
        esac

        if [ $# -gt 0 ]; then
            # Consume the next positional value and validate it against
            # the shoedoc constraint, if any. A value that does not match
            # aborts the command instead of being assigned.
            __value__="$1"
            shift
            __assign__="${__value__}"
            if [ -n "${__constraint__}" ]; then
                _validate "${__name__}=${__value__}" "${__constraint__}" \
                    || return 1
            fi
        elif [ -n "${__default__}" ]; then
            # The default is literal text. One layer of matching quotes is
            # a shoedoc string marker, not shell syntax: it is removed and
            # the value is assigned without being evaluated.
            case "${__default__}" in
                \"*\")
                    __assign__="${__default__#\"}"
                    __assign__="${__assign__%\"}"
                    ;;
                \'*\')
                    __assign__="${__default__#\'}"
                    __assign__="${__assign__%\'}"
                    ;;
                *) __assign__="${__default__}" ;;
            esac
        elif [ "${__required__}" = 'true' ]; then
            _echo_error "_validate_positionals: \"${__name__}\" is required\n"

            return 1
        else
            # Reset the variable so a previous command cannot leak its
            # own value into this one.
            __assign__=''
        fi

        # The name is validated above and the value is expanded inside
        # double quotes at eval time: it is never parsed as shell code.
        eval "${__name__}=\"\${__assign__}\""
    done <<EOF
${__records__}
EOF

    if [ "$#" -gt 0 ]; then
        _echo_error "_validate_positionals: too many arguments (${__positional_count__})\n"

        return 1
    fi

    return 0
}

