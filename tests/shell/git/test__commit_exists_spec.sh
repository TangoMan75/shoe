Describe 'test__commit_exists_case.sh'
  Include ./test__commit_exists_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_commit_exists_returns_true_for_existing_commit'
    When call __case_run__ test_commit_exists_returns_true_for_existing_commit
    The status should be success
  End

  It 'test_commit_exists_returns_false_for_missing_commit'
    When call __case_run__ test_commit_exists_returns_false_for_missing_commit
    The status should be success
  End

  It 'test_commit_exists_prints_command_when_verbose'
    When call __case_run__ test_commit_exists_prints_command_when_verbose
    The status should be success
  End

  It 'test_commit_exists_fails_with_missing_argument'
    When call __case_run__ test_commit_exists_fails_with_missing_argument
    The status should be success
  End

  It 'test_commit_exists_fails_with_too_many_arguments'
    When call __case_run__ test_commit_exists_fails_with_too_many_arguments
    The status should be success
  End

  It 'test_commit_exists_fails_outside_git_repository'
    When call __case_run__ test_commit_exists_fails_outside_git_repository
    The status should be success
  End

End
