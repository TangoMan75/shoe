Describe 'test__user_exists_case.sh'
  Include ./test__user_exists_case.sh
  It 'test_user_exists_returns_true_for_current_user'
    When call __case_run__ test_user_exists_returns_true_for_current_user
    The status should be success
  End

  It 'test_user_exists_returns_false_for_unknown_user'
    When call __case_run__ test_user_exists_returns_false_for_unknown_user
    The status should be success
  End

  It 'test_user_exists_fails_with_missing_argument'
    When call __case_run__ test_user_exists_fails_with_missing_argument
    The status should be success
  End

  It 'test_user_exists_fails_with_too_many_arguments'
    When call __case_run__ test_user_exists_fails_with_too_many_arguments
    The status should be success
  End

End
