Describe 'test__get_apk_path_case.sh'
  Include ./test__get_apk_path_case.sh
  It 'test_get_apk_path_should_return_package_path'
    When call __case_run__ test_get_apk_path_should_return_package_path
    The status should be success
  End

  It 'test_get_apk_path_fails_when_device_is_missing'
    When call __case_run__ test_get_apk_path_fails_when_device_is_missing
    The status should be success
  End

  It 'test_get_apk_path_fails_with_missing_argument'
    When call __case_run__ test_get_apk_path_fails_with_missing_argument
    The status should be success
  End

End
