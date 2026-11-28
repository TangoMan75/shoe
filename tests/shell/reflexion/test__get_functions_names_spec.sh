Describe 'test__get_functions_names_case.sh'
  Include ./test__get_functions_names_case.sh
  It 'test_get_functions_names_returns_public_functions'
    When call __case_run__ test_get_functions_names_returns_public_functions
    The status should be success
  End

  It 'test_get_functions_names_returns_all_functions_when_private_true'
    When call __case_run__ test_get_functions_names_returns_all_functions_when_private_true
    The status should be success
  End

  It 'test_get_functions_names_returns_empty_for_no_functions'
    When call __case_run__ test_get_functions_names_returns_empty_for_no_functions
    The status should be success
  End

  It 'test_get_functions_names_fails_with_missing_argument'
    When call __case_run__ test_get_functions_names_fails_with_missing_argument
    The status should be success
  End

  It 'test_get_functions_names_fails_with_nonexistent_file'
    When call __case_run__ test_get_functions_names_fails_with_nonexistent_file
    The status should be success
  End

End
