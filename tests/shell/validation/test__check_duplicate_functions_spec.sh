Describe 'test__check_duplicate_functions_case.sh'
  Include ./test__check_duplicate_functions_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_check_duplicate_functions_passes_with_unique_names'
    When call __case_run__ test_check_duplicate_functions_passes_with_unique_names
    The status should be success
  End

  It 'test_check_duplicate_functions_fails_with_duplicated_name'
    When call __case_run__ test_check_duplicate_functions_fails_with_duplicated_name
    The status should be success
  End

  It 'test_check_duplicate_functions_reads_private_functions'
    When call __case_run__ test_check_duplicate_functions_reads_private_functions
    The status should be success
  End

  It 'test_check_duplicate_functions_fails_with_missing_argument'
    When call __case_run__ test_check_duplicate_functions_fails_with_missing_argument
    The status should be success
  End

  It 'test_check_duplicate_functions_fails_with_too_many_arguments'
    When call __case_run__ test_check_duplicate_functions_fails_with_too_many_arguments
    The status should be success
  End

End
