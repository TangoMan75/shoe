Describe 'test__blob_exists_case.sh'
  Include ./test__blob_exists_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_blob_exists_should_return_true_for_existing_blob'
    When call __case_run__ test_blob_exists_should_return_true_for_existing_blob
    The status should be success
  End

  It 'test_blob_exists_should_return_false_for_missing_blob'
    When call __case_run__ test_blob_exists_should_return_false_for_missing_blob
    The status should be success
  End

  It 'test_blob_exists_should_print_command_when_verbose'
    When call __case_run__ test_blob_exists_should_print_command_when_verbose
    The status should be success
  End

  It 'test_blob_exists_fails_with_missing_argument'
    When call __case_run__ test_blob_exists_fails_with_missing_argument
    The status should be success
  End

End
