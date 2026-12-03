# shellcheck shell=sh

Describe '_print_command_details'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_primary.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_description.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_tag.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/shoedoc/_get_shoedoc_title.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/help/_print_command_details.sh"

    # The sections that list flags and options are covered by their own specs.
    _get_padding() { printf '10'; }
    _print_description() { printf 'Description:\n  %s\n\n' "$1"; }
    _print_flags() {
        if [ -z "${__omit__:-}" ]; then
            printf 'Flags:\n  --verbose Print additional details\n\n'
        fi
    }
    _print_options() {
        if [ -z "${__omit__:-}" ]; then
            printf 'Options:\n  --store Bookmark store file (default: store.tsv)\n\n'
        fi
    }
    _print_usage() { printf 'Usage:\n  sh script.sh <command>\n\n'; }

    Before '__omit__=""'

    fixture="${FIXTURES_DIR}/fixture1.sh"

    annotation='## Greet someone
##
## Prints a greeting.
##
## @namespace src/shell/hello
## @requires echo
## @param {str} <WHO> (default:"World") The recipient name.
## @example hello
## @example hello World
## @assumes who
## @stdin the recipient name
## @stdout the greeting lines
## @stderr the error messages'

    It 'prints every documented section of the command'
        expected='Greet someone

Description:
  Prints a greeting.

Usage:
  sh script.sh <command>

Examples:
  hello
hello World

Assumes:
  who

Stdin:
  the recipient name

Stdout:
  the greeting lines

Stderr:
  the error messages

Flags:
  --verbose Print additional details

Options:
  --store Bookmark store file (default: store.tsv)'

        When call _print_command_details "${fixture}" hello "${annotation}"
        The output should equal "${expected}"
        The status should be success
    End

    It 'omits the description when the shoedoc has none'
        When call _print_command_details \
            "${fixture}" hello '## Greet someone'
        The output should not include 'Description:'
        The output should include 'Usage:'
    End

    Context 'when the command has no flag nor option'
        Before '__omit__=1'

        It 'stops after the usage section'
            expected='Greet someone

Description:
  Prints a greeting.

Usage:
  sh script.sh <command>'

            When call _print_command_details \
                "${fixture}" hello '## Greet someone
##
## Prints a greeting.'
            The output should equal "${expected}"
        End
    End

    It 'fails when all the mandatory parameters are missing'
        When run _print_command_details
        The status should be failure
        The error should equal 'error: _print_command_details: some mandatory parameter is missing'
    End

    It 'fails when the command name is missing'
        When run _print_command_details "${fixture}"
        The status should be failure
        The error should equal 'error: _print_command_details: some mandatory parameter is missing'
    End

    It 'fails when the annotation block is missing'
        When run _print_command_details "${fixture}" hello
        The status should be failure
        The error should equal 'error: _print_command_details: some mandatory parameter is missing'
    End

    It 'fails when the script does not exist'
        When run _print_command_details 'nonexistent.sh' hello "${annotation}"
        The status should be failure
        The error should equal 'error: _print_command_details: "nonexistent.sh" file not found'
    End

    It 'fails with too many arguments'
        When run _print_command_details "${fixture}" hello "${annotation}" 'extra'
        The status should be failure
        The error should equal 'error: _print_command_details: too many arguments (4)'
    End
End
