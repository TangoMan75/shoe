Describe 'test__wait_for_rabbit_case.sh'
  Include ./test__wait_for_rabbit_case.sh
  It 'test_wait_for_rabbit_should_wait_until_rabbit_is_ready'
    When call __case_run__ test_wait_for_rabbit_should_wait_until_rabbit_is_ready
    The status should be success
  End

  It 'test_wait_for_rabbit_fails_with_missing_argument'
    When call __case_run__ test_wait_for_rabbit_fails_with_missing_argument
    The status should be success
  End

  It 'test_wait_for_rabbit_fails_with_too_many_arguments'
    When call __case_run__ test_wait_for_rabbit_fails_with_too_many_arguments
    The status should be success
  End

End
