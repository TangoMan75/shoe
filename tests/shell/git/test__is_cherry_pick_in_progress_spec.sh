Describe 'test__is_cherry_pick_in_progress_case.sh'
  Include ./test__is_cherry_pick_in_progress_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_is_cherry_pick_in_progress_returns_false_without_cherry_pick_file'
    When call __case_run__ test_is_cherry_pick_in_progress_returns_false_without_cherry_pick_file
    The status should be success
  End

  It 'test_is_cherry_pick_in_progress_returns_true_with_cherry_pick_file'
    When call __case_run__ test_is_cherry_pick_in_progress_returns_true_with_cherry_pick_file
    The status should be success
  End

  It 'test_is_cherry_pick_in_progress_display_help_when_help_flag_is_used'
    When call __case_run__ test_is_cherry_pick_in_progress_display_help_when_help_flag_is_used
    The status should be success
  End

End
