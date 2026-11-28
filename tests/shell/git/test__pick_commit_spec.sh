Describe 'test__pick_commit_case.sh'
  Include ./test__pick_commit_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_pick_commit_display_help_when_help_flag_is_used'
    When call __case_run__ test_pick_commit_display_help_when_help_flag_is_used
    The status should be success
  End

  It 'test_pick_commit_fails_with_invalid_option'
    When call __case_run__ test_pick_commit_fails_with_invalid_option
    The status should be success
  End

  It 'test_pick_commit_fails_with_too_many_arguments'
    When call __case_run__ test_pick_commit_fails_with_too_many_arguments
    The status should be success
  End

End
