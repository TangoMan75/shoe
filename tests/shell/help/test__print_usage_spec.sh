Describe 'test__print_usage_case.sh'
  Include ./test__print_usage_case.sh
  It 'test_print_usage_should_print_usage_and_options'
    When call __case_run__ test_print_usage_should_print_usage_and_options
    The status should be success
  End

  It 'test_print_usage_should_print_command_name_instead_of_placeholder'
    When call __case_run__ test_print_usage_should_print_command_name_instead_of_placeholder
    The status should be success
  End

  It 'test_print_usage_should_print_positional_parameters'
    When call __case_run__ test_print_usage_should_print_positional_parameters
    The status should be success
  End

  It 'test_print_usage_should_print_command_options'
    When call __case_run__ test_print_usage_should_print_command_options
    The status should be success
  End

  It 'test_print_usage_should_fall_back_to_implicit_and_long_aliases'
    When call __case_run__ test_print_usage_should_fall_back_to_implicit_and_long_aliases
    The status should be success
  End

  It 'test_print_usage_fails_with_missing_argument'
    When call __case_run__ test_print_usage_fails_with_missing_argument
    The status should be success
  End

  It 'test_print_usage_fails_with_nonexistent_file'
    When call __case_run__ test_print_usage_fails_with_nonexistent_file
    The status should be success
  End

End
