Describe 'test__get_parameter_case.sh'
  Include ./test__get_parameter_case.sh
  It 'test_get_parameter_returns_value_for_existing_key'
    When call __case_run__ test_get_parameter_returns_value_for_existing_key
    The status should be success
  End

  It 'test_get_parameter_returns_empty_for_nonexistent_key'
    When call __case_run__ test_get_parameter_returns_empty_for_nonexistent_key
    The status should be success
  End

  It 'test_get_parameter_returns_expected_value_without_quotes'
    When call __case_run__ test_get_parameter_returns_expected_value_without_quotes
    The status should be success
  End

  It 'test_get_parameter_fails_with_missing_arguments'
    When call __case_run__ test_get_parameter_fails_with_missing_arguments
    The status should be success
  End

  It 'test_get_parameter_fails_with_missing_key'
    When call __case_run__ test_get_parameter_fails_with_missing_key
    The status should be success
  End

  It 'test_get_parameter_rejects_an_invalid_key'
    When call __case_run__ test_get_parameter_rejects_an_invalid_key
    The status should be success
  End

  It 'test_get_parameter_fails_with_nonexistent_file'
    When call __case_run__ test_get_parameter_fails_with_nonexistent_file
    The status should be success
  End

End
