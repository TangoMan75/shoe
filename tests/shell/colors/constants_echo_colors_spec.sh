# shellcheck shell=sh

Describe 'constants_echo_colors'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"

    # Print the names of the constants that are not defined.
    _undefined() {
        for __name__ in "$@"; do
            eval "[ \"\${${__name__}+x}\" = 'x' ]" || printf '%s ' "${__name__}"
        done
    }

    # Print the end-of-line marker.
    _eol() { printf '%s' "${_EOL}"; }

    # Concatenate the values of the hyperlink constants.
    _links() { printf '%s' "${_LINK_START}${_LINK_END}"; }

    # Concatenate the values of the colour constants.
    _values() {
        printf '%s' \
            "${_PRIMARY}${_SECONDARY}${_SUCCESS}${_DANGER}${_WARNING}" \
            "${_INFO}${_MUTED}${_LIGHT}${_DARK}${_DEFAULT}"
    }

    It 'defines every colour and hyperlink constant'
        When call _undefined \
            _PRIMARY _SECONDARY _SUCCESS _DANGER _WARNING \
            _INFO _MUTED _LIGHT _DARK _DEFAULT _EOL \
            _LINK_START _LINK_END
        The output should equal ''
    End

    It 'disables colours when stdout is not a terminal'
        When call _values
        The output should equal ''
    End

    It 'disables hyperlinks when stdout is not a terminal'
        When call _links
        The output should equal ''
    End

    It 'keeps a newline as end-of-line marker when colours are disabled'
        When call _eol
        The output should equal '\n'
    End

    It 'disables colours when NO_COLOR is set'
        When run env NO_COLOR=1 sh -c \
            '. "$1"; printf "%s" "${_PRIMARY}"' sh \
            "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
        The output should equal ''
    End

    It 'disables colours when TERM is dumb'
        When run env TERM=dumb sh -c \
            '. "$1"; printf "%s" "${_PRIMARY}"' sh \
            "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
        The output should equal ''
    End

    It 'disables hyperlinks when NO_COLOR is set'
        When run env NO_COLOR=1 sh -c \
            '. "$1"; printf "%s" "${_LINK_START}"' sh \
            "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
        The output should equal ''
    End

    It 'disables hyperlinks when TERM is dumb'
        When run env TERM=dumb sh -c \
            '. "$1"; printf "%s" "${_LINK_START}"' sh \
            "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
        The output should equal ''
    End
End
