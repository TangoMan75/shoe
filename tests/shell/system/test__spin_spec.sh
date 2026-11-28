Describe 'test__spin_case.sh'
  Include ./test__spin_case.sh
  It 'test_spin_should_output_nothing_for_default_duration'
    When call __case_run__ test_spin_should_output_nothing_for_default_duration
    The status should be success
  End

  It 'test_spin_should_output_nothing_for_duration_shorter_than_ten'
    When call __case_run__ test_spin_should_output_nothing_for_duration_shorter_than_ten
    The status should be success
  End

  It 'test_spin_should_output_one_frame_for_one_iteration'
    When call __case_run__ test_spin_should_output_one_frame_for_one_iteration
    The status should be success
  End

  It 'test_spin_should_cycle_through_frames'
    When call __case_run__ test_spin_should_cycle_through_frames
    The status should be success
  End

End
