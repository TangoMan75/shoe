Describe 'test__reboot_bootloader_case.sh'
  Include ./test__reboot_bootloader_case.sh
  It 'test_reboot_bootloader_should_use_adb_when_connected'
    When call __case_run__ test_reboot_bootloader_should_use_adb_when_connected
    The status should be success
  End

  It 'test_reboot_bootloader_should_use_fastboot_as_fallback'
    When call __case_run__ test_reboot_bootloader_should_use_fastboot_as_fallback
    The status should be success
  End

  It 'test_reboot_bootloader_fails_when_no_device_is_connected'
    When call __case_run__ test_reboot_bootloader_fails_when_no_device_is_connected
    The status should be success
  End

End
