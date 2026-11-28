Describe 'test__has_parameter_case.sh'
  Include ./test__has_parameter_case.sh
  It 'test_has_parameter_returns_true_for_existing_key'
    When call __case_run__ test_has_parameter_returns_true_for_existing_key
    The status should be success
  End

  It 'test_has_parameter_fails_for_nonexistent_key'
    When call __case_run__ test_has_parameter_fails_for_nonexistent_key
    The status should be success
  End

  It 'test_has_parameter_fails_with_missing_arguments'
    When call __case_run__ test_has_parameter_fails_with_missing_arguments
    The status should be success
  End

  It 'test_has_parameter_fails_with_missing_key'
    When call __case_run__ test_has_parameter_fails_with_missing_key
    The status should be success
  End

  It 'test_has_parameter_fails_with_nonexistent_file'
    When call __case_run__ test_has_parameter_fails_with_nonexistent_file
    The status should be success
  End

End
