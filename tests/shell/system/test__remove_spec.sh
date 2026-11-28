Describe 'test__remove_case.sh'
  Include ./test__remove_case.sh
  It 'test_remove_does_nothing_when_command_is_not_installed'
    When call __case_run__ test_remove_does_nothing_when_command_is_not_installed
    The status should be success
  End

  It 'test_remove_uses_default_package_manager'
    When call __case_run__ test_remove_uses_default_package_manager
    The status should be success
  End

  It 'test_remove_uses_provided_package_manager'
    When call __case_run__ test_remove_uses_provided_package_manager
    The status should be success
  End

  It 'test_remove_exits_with_error_when_package_manager_is_missing'
    When call __case_run__ test_remove_exits_with_error_when_package_manager_is_missing
    The status should be success
  End

  It 'test_remove_fails_with_missing_argument'
    When call __case_run__ test_remove_fails_with_missing_argument
    The status should be success
  End

  It 'test_remove_fails_with_too_many_arguments'
    When call __case_run__ test_remove_fails_with_too_many_arguments
    The status should be success
  End

End
