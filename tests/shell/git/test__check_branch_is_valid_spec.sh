Describe 'test__check_branch_is_valid_case.sh'
  Include ./test__check_branch_is_valid_case.sh
  It 'test_check_branch_is_valid_returns_true_for_valid_branch'
    When call __case_run__ test_check_branch_is_valid_returns_true_for_valid_branch
    The status should be success
  End

  It 'test_check_branch_is_valid_returns_false_for_invalid_branch'
    When call __case_run__ test_check_branch_is_valid_returns_false_for_invalid_branch
    The status should be success
  End

End
