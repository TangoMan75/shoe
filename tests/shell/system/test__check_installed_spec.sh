Describe 'test__check_installed_case.sh'
  Include ./test__check_installed_case.sh
  It 'test_check_installed_returns_success_when_command_is_installed'
    When call __case_run__ test_check_installed_returns_success_when_command_is_installed
    The status should be success
  End

  It 'test_check_installed_exits_with_error_when_command_is_missing'
    When call __case_run__ test_check_installed_exits_with_error_when_command_is_missing
    The status should be success
  End

  It 'test_check_installed_fails_with_missing_argument'
    When call __case_run__ test_check_installed_fails_with_missing_argument
    The status should be success
  End

  It 'test_check_installed_fails_with_too_many_arguments'
    When call __case_run__ test_check_installed_fails_with_too_many_arguments
    The status should be success
  End

End
