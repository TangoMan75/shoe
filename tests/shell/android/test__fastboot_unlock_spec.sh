Describe 'test__fastboot_unlock_case.sh'
  Include ./test__fastboot_unlock_case.sh
  It 'test_fastboot_unlock_should_unlock_bootloader'
    When call __case_run__ test_fastboot_unlock_should_unlock_bootloader
    The status should be success
  End

  It 'test_fastboot_unlock_fails_when_device_is_missing'
    When call __case_run__ test_fastboot_unlock_fails_when_device_is_missing
    The status should be success
  End

End
