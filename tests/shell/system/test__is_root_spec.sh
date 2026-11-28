Describe 'test__is_root_case.sh'
  Include ./test__is_root_case.sh
  It 'test_is_root_returns_true_for_root_user'
    When call __case_run__ test_is_root_returns_true_for_root_user
    The status should be success
  End

  It 'test_is_root_returns_false_for_regular_user'
    When call __case_run__ test_is_root_returns_false_for_regular_user
    The status should be success
  End

End
