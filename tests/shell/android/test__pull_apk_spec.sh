Describe 'test__pull_apk_case.sh'
  Include ./test__pull_apk_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_pull_apk_should_pull_apk_to_destination'
    When call __case_run__ test_pull_apk_should_pull_apk_to_destination
    The status should be success
  End

  It 'test_pull_apk_fails_when_device_is_missing'
    When call __case_run__ test_pull_apk_fails_when_device_is_missing
    The status should be success
  End

  It 'test_pull_apk_fails_with_missing_arguments'
    When call __case_run__ test_pull_apk_fails_with_missing_arguments
    The status should be success
  End

  It 'test_pull_apk_fails_with_nonexistent_destination'
    When call __case_run__ test_pull_apk_fails_with_nonexistent_destination
    The status should be success
  End

  It 'test_pull_apk_fails_with_an_invalid_package_name'
    When call __case_run__ test_pull_apk_fails_with_an_invalid_package_name
    The status should be success
  End

  It 'test_pull_apk_fails_when_the_apk_cannot_be_located'
    When call __case_run__ test_pull_apk_fails_when_the_apk_cannot_be_located
    The status should be success
  End

End
