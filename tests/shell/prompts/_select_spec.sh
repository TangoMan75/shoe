# shellcheck shell=sh

Describe '_select'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_success.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_warning.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/prompts/_select.sh"

    It 'prints the choices and returns the selection'
        Data '2'
        When call _select one two three
        The status should be success
        The output should equal '1) one
2) two
3) three
Please select your choice : 
two'
    End

    It 'returns the first choice'
        Data '1'
        When call _select one two three
        The status should be success
        The output should include 'one'
    End

    It 'returns a choice containing spaces'
        Data '2'
        When call _select 'Deploy staging' 'Deploy prod'
        The status should be success
        The output should include 'Deploy prod'
    End

    It 'asks again after a non numeric input'
        Data
            #|abc
            #|2
        End
        When call _select one two
        The status should be success
        The output should include 'two'
    End

    It 'asks again after an out of range selection'
        Data
            #|0
            #|4
            #|2
        End
        When call _select one two three
        The status should be success
        The output should include 'two'
    End

    It 'normalises a selection with leading zeros'
        Data '02'
        When call _select one two three
        The status should be success
        The output should include 'two'
    End

    It 'fails when stdin is closed'
        Data ''
        When call _select one two
        The status should be failure
        The error should equal 'error: _select: could not read a selection'
        The output should include 'Please select your choice'
    End

    It 'fails without choices'
        When call _select
        The status should be failure
        The error should equal 'error: _select: some mandatory parameter is missing'
    End
End
