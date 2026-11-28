Describe 'test__get_size_case.sh'
  Include ./test__get_size_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_size_should_print_file_size'
    When call __case_run__ test_get_size_should_print_file_size
    The status should be success
  End

  It 'test_get_size_fails_with_invalid_path'
    When call __case_run__ test_get_size_fails_with_invalid_path
    The status should be success
  End

End
