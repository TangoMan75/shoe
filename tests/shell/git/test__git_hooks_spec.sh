Describe 'test__git_hooks_case.sh'
  Include ./test__git_hooks_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_git_hooks_should_copy_hooks_and_make_them_executable'
    When call __case_run__ test_git_hooks_should_copy_hooks_and_make_them_executable
    The status should be success
  End

  It 'test_git_hooks_fails_with_missing_argument'
    When call __case_run__ test_git_hooks_fails_with_missing_argument
    The status should be success
  End

  It 'test_git_hooks_fails_with_nonexistent_folder'
    When call __case_run__ test_git_hooks_fails_with_nonexistent_folder
    The status should be success
  End

  It 'test_git_hooks_fails_with_too_many_arguments'
    When call __case_run__ test_git_hooks_fails_with_too_many_arguments
    The status should be success
  End

  It 'test_git_hooks_fails_outside_git_repository'
    When call __case_run__ test_git_hooks_fails_outside_git_repository
    The status should be success
  End

End
