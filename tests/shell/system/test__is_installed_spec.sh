Describe 'test__is_installed_case.sh'
  Include ./test__is_installed_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_is_installed_returns_true_for_executable_command'
    Skip if 'case skip' __case_is_skipped__ 'test_is_installed_returns_true_for_executable_command'
    When call __case_run__ test_is_installed_returns_true_for_executable_command
    The status should be success
  End

  It 'test_is_installed_returns_false_for_missing_command'
    Skip if 'case skip' __case_is_skipped__ 'test_is_installed_returns_false_for_missing_command'
    When call __case_run__ test_is_installed_returns_false_for_missing_command
    The status should be success
  End

  It 'test_is_installed_returns_false_for_non_executable_file'
    Skip if 'case skip' __case_is_skipped__ 'test_is_installed_returns_false_for_non_executable_file'
    When call __case_run__ test_is_installed_returns_false_for_non_executable_file
    The status should be success
  End

  It 'test_is_installed_fails_with_missing_argument'
    Skip if 'case skip' __case_is_skipped__ 'test_is_installed_fails_with_missing_argument'
    When call __case_run__ test_is_installed_fails_with_missing_argument
    The status should be success
  End

  It 'test_is_installed_fails_with_too_many_arguments'
    Skip if 'case skip' __case_is_skipped__ 'test_is_installed_fails_with_too_many_arguments'
    When call __case_run__ test_is_installed_fails_with_too_many_arguments
    The status should be success
  End

End
