# shellcheck shell=sh

Describe '_is_gnome'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_is_gnome.sh"

    It 'returns true for the GNOME desktop'
        XDG_CURRENT_DESKTOP='ubuntu:GNOME'

        When call _is_gnome
        The status should be success
    End

    It 'returns false for another desktop'
        XDG_CURRENT_DESKTOP='KDE'

        When call _is_gnome
        The status should be failure
    End

    It 'returns false when the desktop is unset'
        unset XDG_CURRENT_DESKTOP

        When call _is_gnome
        The status should be failure
    End
End
