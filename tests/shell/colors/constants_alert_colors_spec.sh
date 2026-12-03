# shellcheck shell=sh

Describe 'constants_alert_colors'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_alert_colors.sh"

    # Print the names of the constants that are not defined.
    _undefined() {
        for __name__ in "$@"; do
            eval "[ \"\${${__name__}+x}\" = 'x' ]" || printf '%s ' "${__name__}"
        done
    }

    # Concatenate the values of the alert colour constants.
    _values() {
        printf '%s' \
            "${_ALERT_PRIMARY}${_ALERT_SECONDARY}${_ALERT_SUCCESS}" \
            "${_ALERT_DANGER}${_ALERT_WARNING}${_ALERT_INFO}" \
            "${_ALERT_MUTED}${_ALERT_LIGHT}${_ALERT_DARK}"
    }

    It 'defines every alert colour constant'
        When call _undefined \
            _ALERT_PRIMARY _ALERT_SECONDARY _ALERT_SUCCESS \
            _ALERT_DANGER _ALERT_WARNING _ALERT_INFO \
            _ALERT_MUTED _ALERT_LIGHT _ALERT_DARK
        The output should equal ''
    End

    It 'disables colours when stdout is not a terminal'
        When call _values
        The output should equal ''
    End

    It 'disables colours when NO_COLOR is set'
        When run env NO_COLOR=1 sh -c \
            '. "$1"; printf "%s" "${_ALERT_PRIMARY}"' sh \
            "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_alert_colors.sh"
        The output should equal ''
    End

    It 'disables colours when TERM is dumb'
        When run env TERM=dumb sh -c \
            '. "$1"; printf "%s" "${_ALERT_PRIMARY}"' sh \
            "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_alert_colors.sh"
        The output should equal ''
    End
End
