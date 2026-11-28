Describe 'test__is_apk_installed_case.sh'
  Include ./test__is_apk_installed_case.sh
  It 'test_is_apk_installed_returns_true_when_package_exists'
    When call __case_run__ test_is_apk_installed_returns_true_when_package_exists
    The status should be success
  End

  It 'test_is_apk_installed_returns_false_when_package_is_missing'
    When call __case_run__ test_is_apk_installed_returns_false_when_package_is_missing
    The status should be success
  End

  It 'test_is_apk_installed_fails_when_device_is_missing'
    When call __case_run__ test_is_apk_installed_fails_when_device_is_missing
    The status should be success
  End

  It 'test_is_apk_installed_fails_with_missing_argument'
    When call __case_run__ test_is_apk_installed_fails_with_missing_argument
    The status should be success
  End

End
