Describe 'test__uninstall_case.sh'
  Include ./test__uninstall_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_uninstall_should_remove_autoloads_and_completion'
    When call __case_run__ test_uninstall_should_remove_autoloads_and_completion
    The status should be success
  End

  It 'test_uninstall_should_not_remove_an_unrelated_binary'
    When call __case_run__ test_uninstall_should_not_remove_an_unrelated_binary
    The status should be success
  End

  It 'test_uninstall_should_remove_a_symlink_to_the_script'
    When call __case_run__ test_uninstall_should_remove_a_symlink_to_the_script
    The status should be success
  End

  It 'test_uninstall_should_remove_an_identical_copy'
    When call __case_run__ test_uninstall_should_remove_an_identical_copy
    The status should be success
  End

  It 'test_uninstall_should_remove_completion_file'
    When call __case_run__ test_uninstall_should_remove_completion_file
    The status should be success
  End

  It 'test_uninstall_fails_with_missing_argument'
    When call __case_run__ test_uninstall_fails_with_missing_argument
    The status should be success
  End

  It 'test_uninstall_fails_with_nonexistent_file'
    When call __case_run__ test_uninstall_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_uninstall_fails_with_too_many_arguments'
    When call __case_run__ test_uninstall_fails_with_too_many_arguments
    The status should be success
  End

End
