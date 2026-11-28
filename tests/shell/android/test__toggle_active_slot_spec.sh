Describe 'test__toggle_active_slot_case.sh'
  Include ./test__toggle_active_slot_case.sh
  It 'test_toggle_active_slot_should_set_other_slot_active'
    When call __case_run__ test_toggle_active_slot_should_set_other_slot_active
    The status should be success
  End

  It 'test_toggle_active_slot_fails_when_device_is_missing'
    When call __case_run__ test_toggle_active_slot_fails_when_device_is_missing
    The status should be success
  End

End
