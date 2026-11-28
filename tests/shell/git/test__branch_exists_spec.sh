Describe 'test__branch_exists_case.sh'
  Include ./test__branch_exists_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_branch_exists_returns_true_for_existing_local_branch'
    When call __case_run__ test_branch_exists_returns_true_for_existing_local_branch
    The status should be success
  End

  It 'test_branch_exists_returns_false_for_missing_local_branch'
    When call __case_run__ test_branch_exists_returns_false_for_missing_local_branch
    The status should be success
  End

  It 'test_branch_exists_checks_remote_branch_with_remotes_flag'
    When call __case_run__ test_branch_exists_checks_remote_branch_with_remotes_flag
    The status should be success
  End

  It 'test_branch_exists_checks_all_references_with_list_all_flag'
    When call __case_run__ test_branch_exists_checks_all_references_with_list_all_flag
    The status should be success
  End

  It 'test_branch_exists_prints_command_when_verbose'
    When call __case_run__ test_branch_exists_prints_command_when_verbose
    The status should be success
  End

  It 'test_branch_exists_fails_with_missing_argument'
    When call __case_run__ test_branch_exists_fails_with_missing_argument
    The status should be success
  End

  It 'test_branch_exists_fails_with_too_many_arguments'
    When call __case_run__ test_branch_exists_fails_with_too_many_arguments
    The status should be success
  End

  It 'test_branch_exists_fails_with_invalid_option'
    When call __case_run__ test_branch_exists_fails_with_invalid_option
    The status should be success
  End

  It 'test_branch_exists_fails_outside_git_repository'
    When call __case_run__ test_branch_exists_fails_outside_git_repository
    The status should be success
  End

End
