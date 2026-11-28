Describe 'test_help_case.sh'
  Include ./test_help_case.sh
  It 'test_help_should_delegate_to_help_function_without_command'
    When call __case_run__ test_help_should_delegate_to_help_function_without_command
    The status should be success
  End

  It 'test_help_should_delegate_to_help_function_with_command'
    When call __case_run__ test_help_should_delegate_to_help_function_with_command
    The status should be success
  End

  It 'test_help_fails_with_too_many_arguments'
    When call __case_run__ test_help_fails_with_too_many_arguments
    The status should be success
  End

End
