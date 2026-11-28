Describe 'test__set_host_case.sh'
  Include ./test__set_host_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_set_host_should_remove_existing_entry_then_add_new_one'
    When call __case_run__ test_set_host_should_remove_existing_entry_then_add_new_one
    The status should be success
  End

  It 'test_set_host_should_reject_a_hostile_hostname'
    When call __case_run__ test_set_host_should_reject_a_hostile_hostname
    The status should be success
  End

  It 'test_set_host_fails_with_missing_argument'
    When call __case_run__ test_set_host_fails_with_missing_argument
    The status should be success
  End

End
