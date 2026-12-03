# shellcheck shell=sh

Describe '_is_termux'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_is_termux.sh"

    # The Termux installation folder only exists on an Android device:
    # the positive branch cannot be exercised without touching /data.
    It 'returns false when the Termux folder is missing'
        When call _is_termux
        The status should be failure
    End
End
