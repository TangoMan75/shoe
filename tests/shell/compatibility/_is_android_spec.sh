# shellcheck shell=sh

Describe '_is_android'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/compatibility/_is_android.sh"

    It 'returns true when ANDROID_DATA is set'
        unset ANDROID_ROOT
        ANDROID_DATA='/data'
        uname() { printf 'GNU/Linux\n'; }

        When call _is_android
        The status should be success
    End

    It 'returns true when ANDROID_ROOT is set'
        unset ANDROID_DATA
        ANDROID_ROOT='/system'
        uname() { printf 'GNU/Linux\n'; }

        When call _is_android
        The status should be success
    End

    It 'returns true when uname reports Android'
        unset ANDROID_DATA ANDROID_ROOT
        uname() {
            case "$1" in
                -o) printf 'Android\n' ;;
                *) printf 'Linux\n' ;;
            esac
        }

        When call _is_android
        The status should be success
    End

    It 'returns false on a desktop Linux'
        unset ANDROID_DATA ANDROID_ROOT
        uname() {
            case "$1" in
                -o) printf 'GNU/Linux\n' ;;
                *) printf 'Linux\n' ;;
            esac
        }

        When call _is_android
        The status should be failure
    End
End
