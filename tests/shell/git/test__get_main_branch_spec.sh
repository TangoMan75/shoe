Describe 'test__get_main_branch_case.sh'
  Include ./test__get_main_branch_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_main_branch_should_return_main_when_it_exists'
    When call __case_run__ test_get_main_branch_should_return_main_when_it_exists
    The status should be success
  End

  It 'test_get_main_branch_should_return_master_when_main_is_missing'
    When call __case_run__ test_get_main_branch_should_return_master_when_main_is_missing
    The status should be success
  End

  It 'test_get_main_branch_should_return_empty_when_no_main_branch_exists'
    When call __case_run__ test_get_main_branch_should_return_empty_when_no_main_branch_exists
    The status should be success
  End

  It 'test_get_main_branch_display_help_when_help_flag_is_used'
    When call __case_run__ test_get_main_branch_display_help_when_help_flag_is_used
    The status should be success
  End

End
