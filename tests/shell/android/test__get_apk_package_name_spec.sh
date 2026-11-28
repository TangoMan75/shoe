Describe 'test__get_apk_package_name_case.sh'
  Include ./test__get_apk_package_name_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_apk_package_name_should_return_package_name'
    When call __case_run__ test_get_apk_package_name_should_return_package_name
    The status should be success
  End

  It 'test_get_apk_package_name_fails_with_missing_argument'
    When call __case_run__ test_get_apk_package_name_fails_with_missing_argument
    The status should be success
  End

End
