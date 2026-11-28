Describe 'test__remove_host_case.sh'
  Include ./test__remove_host_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_remove_host_should_remove_entry_and_every_alias'
    When call __case_run__ test_remove_host_should_remove_entry_and_every_alias
    The status should be success
  End

  It 'test_remove_host_should_remove_host_from_alias_list'
    When call __case_run__ test_remove_host_should_remove_host_from_alias_list
    The status should be success
  End

  It 'test_remove_host_should_keep_untouched_lines'
    When call __case_run__ test_remove_host_should_keep_untouched_lines
    The status should be success
  End

  It 'test_remove_host_should_reject_a_hostile_hostname'
    When call __case_run__ test_remove_host_should_reject_a_hostile_hostname
    The status should be success
  End

  It 'test_remove_host_fails_with_missing_argument'
    When call __case_run__ test_remove_host_fails_with_missing_argument
    The status should be success
  End

End
