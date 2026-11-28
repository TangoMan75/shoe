Describe 'test__adb_connect_case.sh'
  Include ./test__adb_connect_case.sh
  It 'test_adb_connect_should_connect_with_default_port'
    When call __case_run__ test_adb_connect_should_connect_with_default_port
    The status should be success
  End

  It 'test_adb_connect_should_connect_with_given_port'
    When call __case_run__ test_adb_connect_should_connect_with_given_port
    The status should be success
  End

  It 'test_adb_connect_fails_with_missing_argument'
    When call __case_run__ test_adb_connect_fails_with_missing_argument
    The status should be success
  End

  It 'test_adb_connect_fails_with_too_many_arguments'
    When call __case_run__ test_adb_connect_fails_with_too_many_arguments
    The status should be success
  End

End
