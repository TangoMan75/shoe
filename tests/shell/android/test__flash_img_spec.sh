Describe 'test__flash_img_case.sh'
  Include ./test__flash_img_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_flash_img_should_flash_image_to_partition'
    When call __case_run__ test_flash_img_should_flash_image_to_partition
    The status should be success
  End

  It 'test_flash_img_should_disable_verity_when_forced'
    When call __case_run__ test_flash_img_should_disable_verity_when_forced
    The status should be success
  End

  It 'test_flash_img_fails_when_device_is_missing'
    When call __case_run__ test_flash_img_fails_when_device_is_missing
    The status should be success
  End

  It 'test_flash_img_fails_with_missing_arguments'
    When call __case_run__ test_flash_img_fails_with_missing_arguments
    The status should be success
  End

  It 'test_flash_img_fails_with_nonexistent_image'
    When call __case_run__ test_flash_img_fails_with_nonexistent_image
    The status should be success
  End

  It 'test_flash_img_fails_with_too_many_arguments'
    When call __case_run__ test_flash_img_fails_with_too_many_arguments
    The status should be success
  End

End
