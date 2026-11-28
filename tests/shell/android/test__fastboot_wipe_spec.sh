Describe 'test__fastboot_wipe_case.sh'
  Include ./test__fastboot_wipe_case.sh
  It 'test_fastboot_wipe_should_wipe_userdata'
    When call __case_run__ test_fastboot_wipe_should_wipe_userdata
    The status should be success
  End

  It 'test_fastboot_wipe_fails_when_device_is_missing'
    When call __case_run__ test_fastboot_wipe_fails_when_device_is_missing
    The status should be success
  End

End
