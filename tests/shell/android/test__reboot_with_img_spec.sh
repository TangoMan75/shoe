Describe 'test__reboot_with_img_case.sh'
  Include ./test__reboot_with_img_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_reboot_with_img_should_boot_image_temporarily'
    When call __case_run__ test_reboot_with_img_should_boot_image_temporarily
    The status should be success
  End

  It 'test_reboot_with_img_fails_when_device_is_missing'
    When call __case_run__ test_reboot_with_img_fails_when_device_is_missing
    The status should be success
  End

  It 'test_reboot_with_img_fails_with_missing_argument'
    When call __case_run__ test_reboot_with_img_fails_with_missing_argument
    The status should be success
  End

  It 'test_reboot_with_img_fails_with_nonexistent_file'
    When call __case_run__ test_reboot_with_img_fails_with_nonexistent_file
    The status should be success
  End

End
