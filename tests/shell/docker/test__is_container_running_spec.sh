Describe 'test__is_container_running_case.sh'
  Include ./test__is_container_running_case.sh
  It 'test_is_container_running_returns_true_when_running'
    When call __case_run__ test_is_container_running_returns_true_when_running
    The status should be success
  End

  It 'test_is_container_running_returns_false_when_not_running'
    When call __case_run__ test_is_container_running_returns_false_when_not_running
    The status should be success
  End

  It 'test_is_container_running_fails_with_missing_argument'
    When call __case_run__ test_is_container_running_fails_with_missing_argument
    The status should be success
  End

End
