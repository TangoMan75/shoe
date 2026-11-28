Describe 'test__set_web_permissions_case.sh'
  Include ./test__set_web_permissions_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_set_web_permissions_fails_with_missing_directory'
    When call __case_run__ test_set_web_permissions_fails_with_missing_directory
    The status should be success
  End

  It 'test_set_web_permissions_fails_with_invalid_directory'
    When call __case_run__ test_set_web_permissions_fails_with_invalid_directory
    The status should be success
  End

End
