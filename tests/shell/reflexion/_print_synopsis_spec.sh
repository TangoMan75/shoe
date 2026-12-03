# shellcheck shell=sh

Describe '_print_synopsis'
    _DANGER=''
    _DEFAULT=''
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/reflexion/_print_synopsis.sh"

    classic_fixture='## A function to test _print_synopsis.
##
## @namespace reflexion
## @requires baz foobar
## @depends src/shell/colors/_echo_danger.sh src/shell/colors/_echo_info.sh
## @param {str} <FOO> (required) The input string containing foo.
## @param {bool} <BAR> (default:false) If set to "true", returns bar.'

    Context 'classic @-tag annotations'
        It 'renders parameters, requirements and dependencies'
            When call _print_synopsis _foobar "${classic_fixture}"
            The output should equal 'Synopsis: _foobar (private) <FOO> [BAR]
    FOO: (str) The input string containing foo.
    BAR: (bool) (optional) If set to "true", returns bar. Defaults to "false".
    Requires: baz, foobar
    Depends: src/shell/colors/_echo_danger.sh, src/shell/colors/_echo_info.sh'
            The status should be success
        End

        It 'renders parameters, requirements and dependencies as markdown'
            When call _print_synopsis _foobar "${classic_fixture}" 'true'
            The output should equal '> Synopsis:
> `_foobar <FOO> [BAR]`
- `FOO`: _(type: "str")_ The input string containing foo.
- `BAR`: _(type: "bool")_ (optional) If set to "true", returns bar. _Defaults to "false"._

- ⚠️ Requires: `baz`, `foobar`
- 🔗 Depends: `src/shell/colors/_echo_danger.sh`, `src/shell/colors/_echo_info.sh`'
            The status should be success
        End
    End

    Context 'options and flags'
        entries_fixture='## @option {int} <count> [-c|--count] (default:1) Repetition count - How many times the greeting is printed.
## @flag <prefix> [-p|--prefix] Prefix output - Prefix each line with its line number.'

        It 'renders options and flags'
            When call _print_synopsis _hello "${entries_fixture}"
            The output should equal 'Synopsis: _hello (private) [-c|--count VALUE] [-p|--prefix]
    -c|--count: (int) Repetition count - How many times the greeting is printed. Defaults to "1".
    -p|--prefix: Prefix output - Prefix each line with its line number.'
            The status should be success
        End

        It 'renders options and flags as markdown'
            When call _print_synopsis _hello "${entries_fixture}" 'true'
            The output should equal '> Synopsis:
> `_hello [-c|--count VALUE] [-p|--prefix]`
- `-c`, `--count`: _(type: "int")_ Repetition count - How many times the greeting is printed. _Defaults to "1"._
- `-p`, `--prefix`: Prefix output - Prefix each line with its line number.'
            The status should be success
        End
    End

    Context 'constraints'
        constraint_fixture='## @param {str} <who> /^[a-zA-Z-]+$/ (required) The recipient name.'

        It 'renders the constraint of a required parameter'
            When call _print_synopsis hello "${constraint_fixture}"
            The output should equal 'Synopsis: hello (public) <who>
    who: (str) The recipient name. Constraint: /^[a-zA-Z-]+$/.'
            The status should be success
        End

        It 'renders the constraint as markdown'
            When call _print_synopsis hello "${constraint_fixture}" 'true'
            The output should equal '> Synopsis:
> `hello <who>`
- `who`: _(type: "str")_ The recipient name. _Constraint: `/^[a-zA-Z-]+$/`._'
            The status should be success
        End
    End

    Context 'scope and empty annotations'
        It 'marks a function tagged @private as private'
            When call _print_synopsis pub '## @private
## @flag <verbose> [-v|--verbose] Verbose.'
            The output should equal 'Synopsis: pub (private) [-v|--verbose]
    -v|--verbose: Verbose.'
            The status should be success
        End

        It 'marks a private name as private even when tagged @public'
            When call _print_synopsis _x '## @public
## @param {str} <a> A thing.'
            The output should equal 'Synopsis: _x (private) [a]
    a: (str) (optional) A thing.'
            The status should be success
        End

        It 'renders a synopsis without entries'
            When call _print_synopsis foo '## Some description.'
            The output should equal 'Synopsis: foo (public)'
            The status should be success
        End
    End

    Context 'argument validation'
        It 'fails when both arguments are missing'
            When call _print_synopsis
            The status should be failure
            The error should equal 'error: _print_synopsis: some mandatory parameter is missing'
        End

        It 'fails when the annotations are missing'
            When call _print_synopsis '_foobar'
            The status should be failure
            The error should equal 'error: _print_synopsis: some mandatory parameter is missing'
        End

        It 'fails when too many arguments are given'
            When call _print_synopsis '_foobar' '## hi' 'true' 'extra'
            The status should be failure
            The error should equal 'error: _print_synopsis: too many arguments (4)'
        End
    End
End
