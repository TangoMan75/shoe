Describe 'test__adb_start_server_case.sh'
  Include ./test__adb_start_server_case.sh
  It 'test_adb_start_server_should_start_server'
    When call __case_run__ test_adb_start_server_should_start_server
    The status should be success
  End

End
