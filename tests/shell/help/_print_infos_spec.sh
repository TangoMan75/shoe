# shellcheck shell=sh

Describe '_print_infos'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_script_shoedoc.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_tag.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/help/_print_infos.sh"

    fixture="${FIXTURES_DIR}/fixture1.sh"

    It 'prints the author, version and link of the script'
        expected="$(printf 'Infos:\n  author  %s\n  version %s\n  link    %s\n\n' \
            '"Matthias Morin" <mat@tangoman.io>' \
            '0.1.0' \
            'https://github.com/TangoMan75/shoe')"

        When call _print_infos "${fixture}"
        The output should equal "${expected}"
        The status should be success
    End

    It 'leaves the fields that are not documented empty'
        __tmp__="${SHELLSPEC_TMPBASE}/partial_infos.sh"
        {
            printf '%s\n' '## Partial infos' '##' '## @author Jane Doe' ''
            printf '%s\n' '## Some command' 'some_command() { :; }'
        } > "${__tmp__}"

        When call _print_infos "${__tmp__}"
        The output should equal "$(printf 'Infos:\n  author  Jane Doe\n  version \n  link    \n\n')"
    End

    It 'fails when the script path is missing'
        When run _print_infos
        The status should be failure
        The error should equal 'error: _print_infos: some mandatory parameter is missing'
    End

    It 'fails when the script does not exist'
        When run _print_infos 'nonexistent.sh'
        The status should be failure
        The error should equal 'error: _print_infos: "nonexistent.sh" file not found'
    End

    It 'fails with too many arguments'
        When run _print_infos "${fixture}" 'extra'
        The status should be failure
        The error should equal 'error: _print_infos: too many arguments (2)'
    End
End
