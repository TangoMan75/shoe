Describe 'test__remove_completion_autoload_case.sh'
  Include ./test__remove_completion_autoload_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_remove_completion_autoload_should_remove_autoload_block'
    When call __case_run__ test_remove_completion_autoload_should_remove_autoload_block
    The status should be success
  End

  It 'test_remove_completion_autoload_should_leave_unrelated_content_unchanged'
    When call __case_run__ test_remove_completion_autoload_should_leave_unrelated_content_unchanged
    The status should be success
  End

  It 'test_remove_completion_autoload_fails_with_missing_argument'
    When call __case_run__ test_remove_completion_autoload_fails_with_missing_argument
    The status should be success
  End

  It 'test_remove_completion_autoload_fails_with_nonexistent_file'
    When call __case_run__ test_remove_completion_autoload_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_remove_completion_autoload_fails_with_too_many_arguments'
    When call __case_run__ test_remove_completion_autoload_fails_with_too_many_arguments
    The status should be success
  End

End
