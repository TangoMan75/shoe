Describe 'test__remove_apk_case.sh'
  Include ./test__remove_apk_case.sh
  It 'test_remove_apk_should_uninstall_package'
    When call __case_run__ test_remove_apk_should_uninstall_package
    The status should be success
  End

  It 'test_remove_apk_should_uninstall_package_for_user_when_forced'
    When call __case_run__ test_remove_apk_should_uninstall_package_for_user_when_forced
    The status should be success
  End

  It 'test_remove_apk_fails_when_device_is_missing'
    When call __case_run__ test_remove_apk_fails_when_device_is_missing
    The status should be success
  End

  It 'test_remove_apk_fails_with_missing_argument'
    When call __case_run__ test_remove_apk_fails_with_missing_argument
    The status should be success
  End

End
