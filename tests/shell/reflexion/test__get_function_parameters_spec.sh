Describe 'test__get_function_parameters_case.sh'
  Include ./test__get_function_parameters_case.sh
  It 'test_get_function_parameters_returns_expected_records'
    When call __case_run__ test_get_function_parameters_returns_expected_records
    The status should be success
  End

  It 'test_get_function_parameters_returns_positional_parameter_records'
    When call __case_run__ test_get_function_parameters_returns_positional_parameter_records
    The status should be success
  End

  It 'test_get_function_parameters_should_keep_a_regex_containing_spaces'
    When call __case_run__ test_get_function_parameters_should_keep_a_regex_containing_spaces
    The status should be success
  End

  It 'test_get_function_parameters_returns_empty_for_function_without_parameters'
    When call __case_run__ test_get_function_parameters_returns_empty_for_function_without_parameters
    The status should be success
  End

  It 'test_get_function_parameters_fails_with_missing_arguments'
    When call __case_run__ test_get_function_parameters_fails_with_missing_arguments
    The status should be success
  End

  It 'test_get_function_parameters_fails_with_missing_function_name'
    When call __case_run__ test_get_function_parameters_fails_with_missing_function_name
    The status should be success
  End

  It 'test_get_function_parameters_fails_with_nonexistent_file'
    When call __case_run__ test_get_function_parameters_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_get_function_parameters_fails_with_too_many_arguments'
    When call __case_run__ test_get_function_parameters_fails_with_too_many_arguments
    The status should be success
  End

End
