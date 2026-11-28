Describe 'test__check_commit_is_valid_case.sh'
  Include ./test__check_commit_is_valid_case.sh
  It 'test_check_commit_is_valid_returns_true_for_valid_commit'
    When call __case_run__ test_check_commit_is_valid_returns_true_for_valid_commit
    The status should be success
  End

  It 'test_check_commit_is_valid_returns_false_for_invalid_commit'
    When call __case_run__ test_check_commit_is_valid_returns_false_for_invalid_commit
    The status should be success
  End

End
