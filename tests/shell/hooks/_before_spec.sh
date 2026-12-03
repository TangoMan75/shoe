# shellcheck shell=sh

Describe '_before'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_is_installed.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_get_package_name.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_check_installed.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/hooks/_before.sh"

    Context 'with the real _check_installed'
        It 'succeeds when awk and sed are installed'
            When call _before
            The status should be success
            The output should equal ''
        End
    End

    Context 'with a stubbed _check_installed'
        Before '_check_installed() { printf "%s " "$1"; }'

        It 'checks awk and sed in order'
            When call _before
            The status should be success
            The output should equal 'awk sed '
        End
    End
End
