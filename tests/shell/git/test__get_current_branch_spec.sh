Describe 'test__get_current_branch_case.sh'
  Include ./test__get_current_branch_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_current_branch_should_return_branch_name'
    When call __case_run__ test_get_current_branch_should_return_branch_name
    The status should be success
  End

  It 'test_get_current_branch_fails_when_head_is_detached'
    When call __case_run__ test_get_current_branch_fails_when_head_is_detached
    The status should be success
  End

  It 'test_get_current_branch_should_print_command_when_verbose'
    When call __case_run__ test_get_current_branch_should_print_command_when_verbose
    The status should be success
  End

  It 'test_get_current_branch_display_help_when_help_flag_is_used'
    When call __case_run__ test_get_current_branch_display_help_when_help_flag_is_used
    The status should be success
  End

  It 'test_get_current_branch_fails_with_invalid_option'
    When call __case_run__ test_get_current_branch_fails_with_invalid_option
    The status should be success
  End

  It 'test_get_current_branch_fails_outside_git_repository'
    When call __case_run__ test_get_current_branch_fails_outside_git_repository
    The status should be success
  End

End
