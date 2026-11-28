Describe 'test__pick_branch_case.sh'
  Include ./test__pick_branch_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_pick_branch_display_help_when_help_flag_is_used'
    When call __case_run__ test_pick_branch_display_help_when_help_flag_is_used
    The status should be success
  End

  It 'test_pick_branch_fails_with_invalid_option'
    When call __case_run__ test_pick_branch_fails_with_invalid_option
    The status should be success
  End

  It 'test_pick_branch_fails_with_too_many_arguments'
    When call __case_run__ test_pick_branch_fails_with_too_many_arguments
    The status should be success
  End

  It 'test_pick_branch_fails_outside_git_repository'
    When call __case_run__ test_pick_branch_fails_outside_git_repository
    The status should be success
  End

End
