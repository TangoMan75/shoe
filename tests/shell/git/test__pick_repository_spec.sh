Describe 'test__pick_repository_case.sh'
  Include ./test__pick_repository_case.sh
  It 'test_pick_repository_display_help_when_help_flag_is_used'
    When call __case_run__ test_pick_repository_display_help_when_help_flag_is_used
    The status should be success
  End

  It 'test_pick_repository_fails_without_owner'
    When call __case_run__ test_pick_repository_fails_without_owner
    The status should be success
  End

  It 'test_pick_repository_fails_with_too_many_arguments'
    When call __case_run__ test_pick_repository_fails_with_too_many_arguments
    The status should be success
  End

End
