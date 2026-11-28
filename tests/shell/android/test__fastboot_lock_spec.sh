Describe 'test__fastboot_lock_case.sh'
  Include ./test__fastboot_lock_case.sh
  It 'test_fastboot_lock_should_lock_bootloader'
    When call __case_run__ test_fastboot_lock_should_lock_bootloader
    The status should be success
  End

  It 'test_fastboot_lock_fails_when_device_is_missing'
    When call __case_run__ test_fastboot_lock_fails_when_device_is_missing
    The status should be success
  End

End
