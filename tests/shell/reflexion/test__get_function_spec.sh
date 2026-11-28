Describe 'test__get_function_case.sh'
  Include ./test__get_function_case.sh
  It 'test_get_function_returns_function_with_annotations'
    When call __case_run__ test_get_function_returns_function_with_annotations
    The status should be success
  End

  It 'test_get_function_returns_empty_for_nonexistent_function'
    When call __case_run__ test_get_function_returns_empty_for_nonexistent_function
    The status should be success
  End

  It 'test_get_function_fails_with_missing_arguments'
    When call __case_run__ test_get_function_fails_with_missing_arguments
    The status should be success
  End

  It 'test_get_function_fails_with_missing_function_name'
    When call __case_run__ test_get_function_fails_with_missing_function_name
    The status should be success
  End

  It 'test_get_function_fails_with_nonexistent_file'
    When call __case_run__ test_get_function_fails_with_nonexistent_file
    The status should be success
  End

End
