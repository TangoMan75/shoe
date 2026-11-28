Describe 'test__adb_sideload_case.sh'
  Include ./test__adb_sideload_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_adb_sideload_should_sideload_file'
    When call __case_run__ test_adb_sideload_should_sideload_file
    The status should be success
  End

  It 'test_adb_sideload_fails_when_device_is_missing'
    When call __case_run__ test_adb_sideload_fails_when_device_is_missing
    The status should be success
  End

  It 'test_adb_sideload_fails_with_missing_argument'
    When call __case_run__ test_adb_sideload_fails_with_missing_argument
    The status should be success
  End

  It 'test_adb_sideload_fails_with_nonexistent_file'
    When call __case_run__ test_adb_sideload_fails_with_nonexistent_file
    The status should be success
  End

End
