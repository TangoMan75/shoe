# shellcheck shell=sh

Describe '_validate_alias'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/validation/_validate_alias.sh"

    It 'accepts a plain name'
        When call _validate_alias 'myscript' '_copy_install'
        The status should be success
    End

    It 'accepts dots and dashes after the first character'
        When call _validate_alias 'my.script-1' '_copy_install'
        The status should be success
    End

    It 'rejects a name containing a slash'
        When run _validate_alias '../../etc/cron.d/tool' '_copy_install'
        The status should be failure
        The error should equal 'error: _copy_install: invalid alias "../../etc/cron.d/tool"'
    End

    It 'rejects a hidden name'
        When run _validate_alias '.profile' '_copy_install'
        The status should be failure
        The error should equal 'error: _copy_install: invalid alias ".profile"'
    End

    It 'rejects a parent directory reference'
        When run _validate_alias '..' '_copy_install'
        The status should be failure
        The error should equal 'error: _copy_install: invalid alias ".."'
    End

    It 'fails with a missing argument'
        When run _validate_alias
        The status should be failure
        The error should equal 'error: _validate_alias: some mandatory parameter is missing'
    End

    It 'fails with a missing function name'
        When run _validate_alias 'myscript'
        The status should be failure
        The error should equal 'error: _validate_alias: some mandatory parameter is missing'
    End

    It 'fails with too many arguments'
        When run _validate_alias 'a' 'b' 'c'
        The status should be failure
        The error should equal 'error: _validate_alias: too many arguments (3)'
    End
End
